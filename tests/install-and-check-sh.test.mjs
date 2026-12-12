import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';
import { chmodSync, cpSync, mkdirSync, mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import test from 'node:test';

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const SCRIPT = join(ROOT, 'install-and-check.sh');
const isPosix = process.platform !== 'win32';

function stub(dir, name, body) {
    const file = join(dir, name);
    writeFileSync(file, body, { mode: 0o755 });
    chmodSync(file, 0o755);
    return file;
}

function makeFixture(t, { installed = null } = {}) {
    const root = mkdtempSync(join(tmpdir(), 'one-sh-test-'));
    t.after(() => rmSync(root, { recursive: true, force: true }));
    const bin = join(root, 'bin');
    mkdirSync(bin, { recursive: true });
    const copilotHome = join(root, 'copilot-home');
    mkdirSync(copilotHome, { recursive: true });
    const npmPrefix = join(root, 'npm-global');
    mkdirSync(join(npmPrefix, 'lib', 'node_modules'), { recursive: true });
    const runtimeRoot = join(root, 'runtime');

    const catalog = {
        plugins: [{
            name: 'alex-act-one', version: '0.12.0',
            source: { source: 'github', repo: 'fabioc-aloha/Alex_ACT_ONE', ref: 'v0.12.0', path: 'package/alex-act-one' }
        }]
    };
    writeFileSync(join(root, 'catalog.json'), JSON.stringify(catalog));
    writeFileSync(join(root, 'marketplaces.json'), JSON.stringify([
        { name: 'alex-mall', source: 'GitHub: fabioc-aloha/Alex_Skill_Mall' }
    ]));
    writeFileSync(join(root, 'plugins.json'), JSON.stringify(installed ? [installed] : []));

    if (installed) {
        const installedRoot = join(copilotHome, 'installed-plugins', 'alex-mall', 'alex-act-one');
        mkdirSync(join(installedRoot, 'scripts', 'shared'), { recursive: true });
        writeFileSync(join(installedRoot, 'plugin.json'),
            JSON.stringify({ name: 'alex-act-one', version: installed.version }));
        cpSync(join(ROOT, 'scripts', 'shared', 'dependencies.cjs'),
            join(installedRoot, 'scripts', 'shared', 'dependencies.cjs'));
    }

    const copilot = stub(bin, 'copilot-stub', `#!/usr/bin/env bash
case "$*" in
  "plugin list --json") cat "$STUB_PLUGINS" ;;
  "plugin marketplace list --json") cat "$STUB_MARKETPLACES" ;;
  "plugin marketplace add"*) exit 0 ;;
  "plugin marketplace update"*) exit 0 ;;
  "plugin install"*) exit 0 ;;
  "plugin update"*) exit 0 ;;
  *) echo "unexpected copilot args: $*" >&2; exit 3 ;;
esac
`);
    const curl = stub(bin, 'curl-stub', `#!/usr/bin/env bash
cat "$STUB_CATALOG"
`);
    const npm = stub(bin, 'npm-stub', `#!/usr/bin/env bash
case "$*" in
  "config get registry") echo "https://registry.npmjs.org/" ;;
  "prefix --global") echo "$STUB_NPM_PREFIX" ;;
  "--version") echo "11.0.0" ;;
  *) echo "unexpected npm args: $*" >&2; exit 3 ;;
esac
`);
    const pandoc = stub(bin, 'pandoc-stub', `#!/usr/bin/env bash
echo "pandoc 3.5.0"
`);
    const python = stub(bin, 'python-stub', `#!/usr/bin/env bash
echo '{"present": false, "version": null, "executable": "/usr/bin/python3"}'
`);

    const env = {
        ...process.env,
        STUB_PLUGINS: join(root, 'plugins.json'),
        STUB_MARKETPLACES: join(root, 'marketplaces.json'),
        STUB_CATALOG: join(root, 'catalog.json'),
        STUB_NPM_PREFIX: npmPrefix,
        COPILOT_HOME: join(root, 'caller-home-must-be-restored')
    };
    const baseArgs = [
        '--copilot-home', copilotHome,
        '--runtime-root', runtimeRoot,
        '--copilot-command', copilot,
        '--curl-command', curl,
        '--npm-command', npm,
        '--pandoc-command', pandoc,
        '--python-command', python
    ];
    const run = (args) => spawnSync('bash', [SCRIPT, ...baseArgs, ...args], {
        encoding: 'utf8', env, timeout: 60000
    });
    return { root, run, copilotHome };
}

test('sh: report mode reports installed and latest without applying', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t, {
        installed: { name: 'alex-act-one', version: '0.12.0', enabled: true, source: 'installed', marketplace: 'alex-mall' }
    });
    const result = run([]);
    assert.equal(result.status, 0, result.stderr);
    assert.match(result.stdout, /Installed alex-act-one: 0\.12\.0/);
    assert.match(result.stdout, /Latest alex-act-one@alex-mall: 0\.12\.0/);
    assert.match(result.stdout, /Report only: the selected marketplace catalog was refreshed/);
    assert.match(result.stdout, /Pandoc: 3\.5\.0/);
    assert.match(result.stdout, /Pillow: missing/);
    assert.match(result.stdout, /Report only; nothing installed or changed/);
});

test('sh: report mode with no installation reports absence and latest', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t);
    const result = run([]);
    assert.equal(result.status, 0, result.stderr);
    assert.match(result.stdout, /alex-act-one is not installed\./);
    assert.match(result.stdout, /Latest alex-act-one@alex-mall: 0\.12\.0/);
    assert.match(result.stdout, /uses checkout pins for planning only/);
});

test('sh: verify-only requires an installed package', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t);
    const result = run(['--verify-only']);
    assert.notEqual(result.status, 0);
    assert.match(result.stderr, /not installed; strict verification requires an installed package/);
});

test('sh: apply and verify-only are separate operations', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t);
    const result = run(['--apply', '--verify-only']);
    assert.notEqual(result.status, 0);
    assert.match(result.stderr, /separate operations/);
});

test('sh: unknown and removed options are rejected before any operation', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t);
    const result = run(['--refresh']);
    assert.notEqual(result.status, 0);
    assert.match(result.stderr, /Unknown option: --refresh/);
});

test('sh: a relative browser path is rejected before installs start', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t);
    const result = run(['--browser-executable-path', 'relative/chrome']);
    assert.notEqual(result.status, 0);
    assert.match(result.stderr, /must name an existing absolute file path\. No installs started\./);
});

test('sh: verify-only fails when a required dependency is missing', { skip: !isPosix }, (t) => {
    const { run } = makeFixture(t, {
        installed: { name: 'alex-act-one', version: '0.12.0', enabled: true, source: 'installed', marketplace: 'alex-mall' }
    });
    const result = run(['--verify-only']);
    assert.notEqual(result.status, 0);
    assert.match(result.stderr, /Pandoc or Pillow is missing|Installed package verification failed|MCP launcher/);
});

test('sh: dependencies-only reports pins from its own package without a catalog refresh', { skip: !isPosix }, (t) => {
    const root = mkdtempSync(join(tmpdir(), 'one-sh-deps-'));
    t.after(() => rmSync(root, { recursive: true, force: true }));
    const bin = join(root, 'bin');
    mkdirSync(bin, { recursive: true });
    const npmPrefix = join(root, 'npm-global');
    mkdirSync(join(npmPrefix, 'lib', 'node_modules'), { recursive: true });
    const npm = stub(bin, 'npm-stub', `#!/usr/bin/env bash
case "$*" in
  "config get registry") echo "https://registry.npmjs.org/" ;;
  "prefix --global") echo "${npmPrefix}" ;;
  "--version") echo "11.0.0" ;;
  *) echo "unexpected npm args: $*" >&2; exit 3 ;;
esac
`);
    const pandoc = stub(bin, 'pandoc-stub', '#!/usr/bin/env bash\necho "pandoc 3.5.0"\n');
    const python = stub(bin, 'python-stub', `#!/usr/bin/env bash
echo '{"present": true, "version": "11.0.0", "executable": "/usr/bin/python3"}'
`);
    const result = spawnSync('bash', [SCRIPT,
        '--dependencies-only',
        '--runtime-root', join(root, 'runtime'),
        '--npm-command', npm, '--pandoc-command', pandoc, '--python-command', python
    ], { encoding: 'utf8', env: { ...process.env }, timeout: 60000 });
    assert.equal(result.status, 0, result.stderr);
    assert.match(result.stdout, new RegExp(`Dependency owner: ${ROOT.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}`));
    assert.match(result.stdout, /Pandoc: 3\.5\.0/);
    assert.match(result.stdout, /Pillow: 11\.0\.0/);
    assert.match(result.stdout, /Report only; nothing installed or changed/);
});
