#!/usr/bin/env bash
# install-and-check.sh - Report ONE and its tools, or install the latest
# Mall release and dependencies, on Linux and macOS.
#
# This is the POSIX twin of install-and-check.ps1 and mirrors its contract:
#   * Without --apply, it reports the installed and latest Mall versions.
#     The only change in report mode is the same one the PowerShell helper
#     makes: registering Alex Mall if missing and refreshing only its
#     marketplace catalog. No plugins, instructions, or dependencies change.
#   * --apply installs or updates the latest Mall release, bootstraps its
#     owned instructions, then sets up its reviewed npm tools and missing
#     Pillow. Existing system tools are checked, not upgraded.
#   * --verify-only runs strict readiness checks against the installed
#     package and dependencies; it installs nothing.
#   * --dependencies-only uses this script's own package pins (run it from
#     an installed ONE package) without refreshing a catalog, installing
#     or updating the plugin, or bootstrapping.
#
# Platform rules (ROADMAP: unified installation on macOS/Linux):
#   * No sudo, no privilege escalation, no policy bypass, ever.
#   * Python and Pandoc are never installed by this helper on POSIX:
#     a missing Pandoc is reported with the manual install hint for the
#     platform (an existing Homebrew on macOS, the system package
#     manager on Linux); a missing Python is reported the same way.
#     Pillow is installed only into the explicitly selected, already
#     existing Python, and an externally managed environment's refusal
#     is surfaced, never overridden (--break-system-packages is not used).
#   * Browser selection never assumes Edge: explicit
#     --browser-executable-path, then PUPPETEER_EXECUTABLE_PATH, then a
#     cached Playwright Chromium, then a system Chrome/Chromium (or Edge
#     where it is actually installed). No browser is downloaded.
#   * COPILOT_HOME is scoped to this run's Copilot calls and restored
#     on exit; no global environment is changed.
#
# Usage:
#   ./install-and-check.sh [--apply | --verify-only | --dependencies-only]
#       [--browser-executable-path <absolute path>]
#       [--runtime-root <path>] [--copilot-home <path>]
#       [--registry-tarball-prefix <https://.../>]
#       [--copilot-command <cmd>] [--node-command <cmd>]
#       [--npm-command <cmd>] [--python-command <cmd>]
#       [--pandoc-command <cmd>] [--curl-command <cmd>]
#       [--plugin <name>] [--marketplace <name>]
#       [--marketplace-source <owner/repo>]

set -u
PATH_ORIGINAL="$PATH"

APPLY=0
VERIFY_ONLY=0
DEPENDENCIES_ONLY=0
BROWSER_PATH="${PUPPETEER_EXECUTABLE_PATH:-}"
BROWSER_SOURCE="PUPPETEER_EXECUTABLE_PATH"
if [ -n "$BROWSER_PATH" ]; then BROWSER_GIVEN=1; else BROWSER_GIVEN=0; fi
REGISTRY_TARBALL_PREFIX=""
RUNTIME_ROOT="${ALEX_ACT_ONE_RUNTIME_ROOT:-$HOME/.copilot/plugin-data/alex-act-one/runtime}"
COPILOT_HOME_VALUE="${COPILOT_HOME:-$HOME/.copilot}"
COPILOT_COMMAND="copilot"
NODE_COMMAND="node"
NPM_COMMAND="npm"
PYTHON_COMMAND="python3"
PANDOC_COMMAND="pandoc"
CURL_COMMAND="curl"
PLUGIN="alex-act-one"
MARKETPLACE="alex-mall"
MARKETPLACE_SOURCE="fabioc-aloha/Alex_Skill_Mall"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

die() { echo "Error: $*" >&2; exit 1; }
info() { echo "$*"; }

while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1; shift ;;
        --verify-only) VERIFY_ONLY=1; shift ;;
        --dependencies-only) DEPENDENCIES_ONLY=1; shift ;;
        --browser-executable-path) [ $# -ge 2 ] || die "--browser-executable-path needs a value."; BROWSER_PATH="$2"; BROWSER_SOURCE="--browser-executable-path"; BROWSER_GIVEN=1; shift 2 ;;
        --registry-tarball-prefix) [ $# -ge 2 ] || die "--registry-tarball-prefix needs a value."; REGISTRY_TARBALL_PREFIX="$2"; shift 2 ;;
        --runtime-root) [ $# -ge 2 ] || die "--runtime-root needs a value."; RUNTIME_ROOT="$2"; shift 2 ;;
        --copilot-home) [ $# -ge 2 ] || die "--copilot-home needs a value."; COPILOT_HOME_VALUE="$2"; shift 2 ;;
        --copilot-command) [ $# -ge 2 ] || die "--copilot-command needs a value."; COPILOT_COMMAND="$2"; shift 2 ;;
        --node-command) [ $# -ge 2 ] || die "--node-command needs a value."; NODE_COMMAND="$2"; shift 2 ;;
        --npm-command) [ $# -ge 2 ] || die "--npm-command needs a value."; NPM_COMMAND="$2"; shift 2 ;;
        --python-command) [ $# -ge 2 ] || die "--python-command needs a value."; PYTHON_COMMAND="$2"; shift 2 ;;
        --pandoc-command) [ $# -ge 2 ] || die "--pandoc-command needs a value."; PANDOC_COMMAND="$2"; shift 2 ;;
        --curl-command) [ $# -ge 2 ] || die "--curl-command needs a value."; CURL_COMMAND="$2"; shift 2 ;;
        --plugin) [ $# -ge 2 ] || die "--plugin needs a value."; PLUGIN="$2"; shift 2 ;;
        --marketplace) [ $# -ge 2 ] || die "--marketplace needs a value."; MARKETPLACE="$2"; shift 2 ;;
        --marketplace-source) [ $# -ge 2 ] || die "--marketplace-source needs a value."; MARKETPLACE_SOURCE="$2"; shift 2 ;;
        --help|-h)
            sed -n '2,50p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
            exit 0 ;;
        *) die "Unknown option: $1. Removed or Windows-only options are rejected before any operation; see --help." ;;
    esac
done

assert_configuration() {
    if [ "$APPLY" -eq 1 ] && [ "$VERIFY_ONLY" -eq 1 ]; then
        die "--apply and --verify-only are separate operations."
    fi
    if [ -n "$REGISTRY_TARBALL_PREFIX" ]; then
        case "$REGISTRY_TARBALL_PREFIX" in
            https://*/ ) ;;
            *) die "Registry tarball prefix must be an absolute HTTPS URL ending in /, without credentials, query, or fragment." ;;
        esac
        case "$REGISTRY_TARBALL_PREFIX" in
            *"@"*|*"?"*|*"#"*) die "Registry tarball prefix must be an absolute HTTPS URL ending in /, without credentials, query, or fragment." ;;
        esac
    fi
    if [ "$BROWSER_GIVEN" -eq 1 ] || [ -n "$BROWSER_PATH" ]; then
        case "$BROWSER_PATH" in
            /*) ;;
            *) die "$BROWSER_SOURCE must name an existing absolute file path. No installs started." ;;
        esac
        [ -f "$BROWSER_PATH" ] || die "$BROWSER_SOURCE must name an existing absolute file path. No installs started."
    fi
    case "$MARKETPLACE_SOURCE" in
        */*) ;;
        *) die "Marketplace source must name a GitHub owner/repository." ;;
    esac
    [ -n "$COPILOT_HOME_VALUE" ] || die "Copilot home must not be empty."
}

have() { command -v "$1" >/dev/null 2>&1; }

# Run a command, fail with its output on a non-zero exit.
run_checked() {
    local output status
    output="$("$@" 2>&1)" && status=0 || status=$?
    if [ "$status" -ne 0 ]; then
        die "Command failed ($status): $*
$output"
    fi
    printf '%s' "$output"
}

# Evaluate a Node snippet: node_eval <script> [args...] ; script sees
# process.argv[2..] as its arguments (argv[1] is a placeholder).
node_eval() {
    local script="$1"; shift
    "$NODE_COMMAND" -e "$script" _ "$@"
}

json_get() {
    # json_get <file-or--> <js-expression-on-d>
    local input="$1" expr="$2"
    if [ "$input" = "-" ]; then
        "$NODE_COMMAND" -e 'let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{const d=JSON.parse(s);const v=(function(d){return ('"$expr"');})(d);console.log(v===undefined?"":v);});'
    else
        "$NODE_COMMAND" -e 'const fs=require("node:fs");const d=JSON.parse(fs.readFileSync(process.argv[1],"utf8"));const v=(function(d){return ('"$expr"');})(d);console.log(v===undefined?"":v);' "$input"
    fi
}

# ---------------------------------------------------------------- plugin setup

# Print the installed plugin record as JSON, or nothing when absent.
installed_plugin_json() {
    local raw
    raw="$(run_checked "$COPILOT_COMMAND" plugin list --json)" || exit 1
    if [ -z "$(printf '%s' "$raw" | tr -d '[:space:]')" ] || [ "$(printf '%s' "$raw" | tr -d '[:space:]')" = "null" ]; then
        die "Copilot returned no usable plugin inventory; refusing installation changes."
    fi
    printf '%s' "$raw" | PLUGIN_NAME="$PLUGIN" "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  const list=JSON.parse(s); const arr=Array.isArray(list)?list:[list];
  const matches=arr.filter(p=>p && p.name===process.env.PLUGIN_NAME);
  if (matches.length>1) { console.error("Multiple installed entries match "+process.env.PLUGIN_NAME+". Resolve the duplicates before making changes."); process.exit(2); }
  if (matches.length===1) console.log(JSON.stringify(matches[0]));
});'
    local status=$?
    [ "$status" -eq 0 ] || die "Copilot returned no usable plugin inventory; refusing installation changes."
}

registered_marketplace_json() {
    local raw
    raw="$(run_checked "$COPILOT_COMMAND" plugin marketplace list --json)" || exit 1
    if [ -z "$(printf '%s' "$raw" | tr -d '[:space:]')" ] || [ "$(printf '%s' "$raw" | tr -d '[:space:]')" = "null" ]; then
        die "Copilot returned no usable marketplace inventory; refusing registration changes."
    fi
    printf '%s' "$raw" | MARKETPLACE_NAME="$MARKETPLACE" "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  const list=JSON.parse(s); const arr=Array.isArray(list)?list:[list];
  const matches=arr.filter(m=>m && m.name===process.env.MARKETPLACE_NAME);
  if (matches.length>1) { console.error("Multiple registered marketplaces match "+process.env.MARKETPLACE_NAME+". Resolve the duplicate before reinstalling."); process.exit(2); }
  if (matches.length===1) console.log(JSON.stringify(matches[0]));
});'
    local status=$?
    [ "$status" -eq 0 ] || die "Copilot returned no usable marketplace inventory; refusing registration changes."
}

latest_release_version() {
    local uri="https://raw.githubusercontent.com/$MARKETPLACE_SOURCE/HEAD/.github/plugin/marketplace.json"
    local catalog
    catalog="$(run_checked "$CURL_COMMAND" -fsSL --max-time 30 "$uri")" || exit 1
    printf '%s' "$catalog" | PLUGIN_NAME="$PLUGIN" "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  const catalog=JSON.parse(s);
  if (!catalog || !Array.isArray(catalog.plugins)) { console.error("Marketplace catalog has no plugin inventory."); process.exit(2); }
  const matches=catalog.plugins.filter(p=>p && p.name===process.env.PLUGIN_NAME);
  if (matches.length!==1) { console.error("Marketplace catalog must contain exactly one "+process.env.PLUGIN_NAME+" release; found "+matches.length+"."); process.exit(2); }
  const v=matches[0].version;
  if (typeof v!=="string" || !/^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$/.test(v)) { console.error("Marketplace catalog has no valid stable release version for "+process.env.PLUGIN_NAME+"."); process.exit(2); }
  console.log(v);
});'
    local status=$?
    [ "$status" -eq 0 ] || die "Marketplace catalog has no valid stable release version for $PLUGIN."
}

version_gt() {
    # version_gt <a> <b> : true when a > b (both already semver-validated)
    "$NODE_COMMAND" -e '
const p=v=>v.split(".").map(Number); const a=p(process.argv[1]), b=p(process.argv[2]);
for (let i=0;i<3;i++){ if (a[i]!==b[i]) process.exit(a[i]>b[i]?0:1); } process.exit(1);' "$1" "$2"
}

INSTALLED_ROOT=""
INSTALLED_VERSION=""

plugin_setup() {
    assert_configuration
    have "$COPILOT_COMMAND" || die "Required command is unavailable: $COPILOT_COMMAND"
    if [ "$APPLY" -eq 1 ]; then
        have "$NODE_COMMAND" || die "Required command is unavailable: $NODE_COMMAND"
    fi

    PREV_COPILOT_HOME_SET=0; PREV_COPILOT_HOME_VALUE="${COPILOT_HOME:-}"
    if [ -n "${COPILOT_HOME:-}" ]; then PREV_COPILOT_HOME_SET=1; fi
    export COPILOT_HOME="$COPILOT_HOME_VALUE"

    local initial initial_version initial_enabled initial_source
    initial="$(installed_plugin_json)" || exit 1
    INSTALLED_ROOT="$COPILOT_HOME/installed-plugins/$MARKETPLACE/$PLUGIN"
    if [ -n "$initial" ]; then
        initial_version="$(printf '%s' "$initial" | json_get - 'd.version')"
        initial_enabled="$(printf '%s' "$initial" | json_get - 'd.enabled')"
        initial_source="$(printf '%s' "$initial" | json_get - 'd.source')"
        local initial_marketplace
        initial_marketplace="$(printf '%s' "$initial" | json_get - 'd.marketplace')"
        if [ "$APPLY" -eq 1 ]; then
            if [ "$initial_marketplace" != "$MARKETPLACE" ]; then
                die "$PLUGIN is installed from a different source. Resolve the cross-source installation explicitly; existing state was preserved."
            fi
            if [ "$initial_enabled" != "true" ] || [ "$initial_source" != "installed" ]; then
                die "Existing $PLUGIN installation preserved; --apply requires an enabled installed package. Resolve disabled or unsupported entries explicitly."
            fi
        fi
    else
        if [ "$APPLY" -eq 1 ] && [ -e "$INSTALLED_ROOT" ]; then
            die "Unregistered package files exist at $INSTALLED_ROOT; resolve them explicitly before installation."
        fi
    fi

    local registered registered_source
    registered="$(registered_marketplace_json)" || exit 1
    if [ -n "$registered" ]; then
        registered_source="$(printf '%s' "$registered" | json_get - 'd.source')"
        [ "$registered_source" = "GitHub: $MARKETPLACE_SOURCE" ] || \
            die "Marketplace source does not match the expected source for $MARKETPLACE: $registered_source."
    else
        run_checked "$COPILOT_COMMAND" plugin marketplace add "$MARKETPLACE_SOURCE" >/dev/null || exit 1
        registered="$(registered_marketplace_json)" || exit 1
        [ -n "$registered" ] || die "Marketplace registration completed but $MARKETPLACE is absent from the Copilot marketplace inventory."
        registered_source="$(printf '%s' "$registered" | json_get - 'd.source')"
        [ "$registered_source" = "GitHub: $MARKETPLACE_SOURCE" ] || \
            die "Marketplace source does not match the expected source for $MARKETPLACE: $registered_source."
    fi

    run_checked "$COPILOT_COMMAND" plugin marketplace update "$MARKETPLACE" >/dev/null || exit 1
    local latest
    latest="$(latest_release_version)" || exit 1
    if [ -n "$initial" ]; then
        info "Installed $PLUGIN: $initial_version (enabled=$initial_enabled, source=$initial_source)."
    else
        info "$PLUGIN is not installed."
    fi
    info "Latest $PLUGIN@$MARKETPLACE: $latest."

    if [ "$APPLY" -eq 0 ]; then
        info "Report only: the selected marketplace catalog was refreshed. Use --apply to install/update, bootstrap owned instructions and set up dependencies. No plugins or instructions were changed."
        if [ -n "$initial" ]; then
            local manifest_path="$INSTALLED_ROOT/plugin.json"
            [ -f "$manifest_path" ] || die "Cannot resolve the installed plugin owner for dependency checks; installed manifest is missing."
            local owner_name owner_version
            owner_name="$(json_get "$manifest_path" 'd.name')"
            owner_version="$(json_get "$manifest_path" 'd.version')"
            if [ "$owner_name" != "$PLUGIN" ] || [ "$owner_version" != "$initial_version" ]; then
                die "Installed plugin owner differs from inventory; refusing unrelated dependency pins."
            fi
            INSTALLED_VERSION="$initial_version"
        elif [ "$VERIFY_ONLY" -eq 1 ]; then
            die "$PLUGIN is not installed; strict verification requires an installed package."
        else
            INSTALLED_ROOT=""
        fi
        restore_copilot_home
        return 0
    fi

    # --apply path
    if [ -n "$initial" ]; then
        case "$initial_version" in
            *[!0-9.]*) die "Installed version is not a valid stable release: $initial_version. Existing package was preserved." ;;
        esac
        if version_gt "$initial_version" "$latest"; then
            die "Installed $initial_version is newer than Mall $latest; refusing to downgrade."
        fi
        run_checked "$COPILOT_COMMAND" plugin update "$PLUGIN@$MARKETPLACE" >/dev/null || exit 1
    else
        run_checked "$COPILOT_COMMAND" plugin install "$PLUGIN@$MARKETPLACE" >/dev/null || exit 1
    fi

    local installed installed_version installed_enabled installed_source
    installed="$(installed_plugin_json)" || exit 1
    [ -n "$installed" ] || die "Install completed but $PLUGIN@$MARKETPLACE is absent from the Copilot plugin inventory."
    installed_version="$(printf '%s' "$installed" | json_get - 'd.version')"
    installed_enabled="$(printf '%s' "$installed" | json_get - 'd.enabled')"
    installed_source="$(printf '%s' "$installed" | json_get - 'd.source')"
    if [ "$installed_version" != "$latest" ] || [ "$installed_enabled" != "true" ] || [ "$installed_source" != "installed" ]; then
        die "Installed inventory does not match the latest Mall release: expected $PLUGIN@$MARKETPLACE $latest enabled from installed; got version=$installed_version, enabled=$installed_enabled, source=$installed_source."
    fi

    local installed_manifest="$INSTALLED_ROOT/plugin.json"
    [ -f "$installed_manifest" ] || die "Installed plugin manifest is missing: $installed_manifest"
    local manifest_name manifest_version
    manifest_name="$(json_get "$installed_manifest" 'd.name')"
    manifest_version="$(json_get "$installed_manifest" 'd.version')"
    if [ "$manifest_name" != "$PLUGIN" ] || [ "$manifest_version" != "$latest" ]; then
        die "Installed plugin manifest does not match $PLUGIN $latest."
    fi

    local bootstrap="$INSTALLED_ROOT/skills/bootstrap-core/scripts/bootstrap-core.cjs"
    [ -f "$bootstrap" ] || die "Installed bootstrap script is missing: $bootstrap"
    local bootstrap_raw bootstrap_apply bootstrap_receipt_current bootstrap_expected
    bootstrap_raw="$(run_checked "$NODE_COMMAND" "$bootstrap" --apply)" || exit 1
    bootstrap_apply="$(printf '%s' "$bootstrap_raw" | json_get - 'd.apply')"
    bootstrap_receipt_current="$(printf '%s' "$bootstrap_raw" | json_get - 'd.verification && d.verification.receiptCurrent')"
    bootstrap_expected="$(printf '%s' "$bootstrap_raw" | json_get - 'd.expectedFiles')"
    if [ "$bootstrap_apply" != "true" ] || [ "$bootstrap_receipt_current" != "true" ]; then
        die "Bootstrap apply did not verify a current receipt."
    fi

    local receipt_path="$COPILOT_HOME/instructions/.alex-act-one-bootstrap.json"
    [ -f "$receipt_path" ] || die "Bootstrap receipt is missing: $receipt_path"
    RECEIPT_PATH="$receipt_path" PLUGIN_NAME="$PLUGIN" LATEST_VERSION="$latest" EXPECTED_FILES="$bootstrap_expected" \
    "$NODE_COMMAND" -e '
const fs=require("node:fs");
const r=JSON.parse(fs.readFileSync(process.env.RECEIPT_PATH,"utf8"));
const fail=m=>{console.error(m);process.exit(2);};
if (r.schemaVersion!==2 || r.bootstrappedBy!==process.env.PLUGIN_NAME || r.coreVersion!==process.env.LATEST_VERSION)
  fail("Bootstrap receipt identity or version is invalid after apply.");
const files=Array.isArray(r.files)?r.files:[];
if (files.length < Number(process.env.EXPECTED_FILES)) fail("Bootstrap receipt entries are not fully migrated to the ONE ownership contract.");
for (const f of files) {
  if (!f || f.owner!==process.env.PLUGIN_NAME || typeof f.sourceRelativePath!=="string" || !f.sourceRelativePath.startsWith("instructions/"))
    fail("Bootstrap receipt entries are not fully migrated to the ONE ownership contract.");
}
' || die "Bootstrap receipt identity or version is invalid after apply."

    info "Verified $PLUGIN@$MARKETPLACE $latest and its instruction receipt in $COPILOT_HOME_VALUE. Restart the host to load it."
    INSTALLED_VERSION="$latest"
    restore_copilot_home
    return 0
}

restore_copilot_home() {
    if [ "${PREV_COPILOT_HOME_SET:-0}" = "1" ]; then
        export COPILOT_HOME="$PREV_COPILOT_HOME_VALUE"
    else
        unset COPILOT_HOME || true
    fi
}

# ------------------------------------------------------------ dependency setup

PANDOC_PRESENT=0; PANDOC_VERSION=""; PANDOC_RESOLVED=""
pandoc_state() {
    local resolved=""
    if have "$PANDOC_COMMAND"; then resolved="$(command -v "$PANDOC_COMMAND")"; fi
    if [ -z "$resolved" ]; then PANDOC_PRESENT=0; PANDOC_VERSION=""; PANDOC_RESOLVED=""; return 0; fi
    local text
    text="$("$resolved" --version 2>&1)" || die "Pandoc returned no recognizable version."
    PANDOC_VERSION="$(printf '%s\n' "$text" | sed -n 's/^pandoc \([0-9][^ ]*\).*/\1/p' | head -n 1)"
    [ -n "$PANDOC_VERSION" ] || die "Pandoc returned no recognizable version."
    PANDOC_PRESENT=1; PANDOC_RESOLVED="$resolved"
}

PILLOW_PRESENT=0; PILLOW_VERSION=""; PYTHON_EXECUTABLE=""
pillow_state() {
    if ! have "$PYTHON_COMMAND"; then
        PILLOW_PRESENT=0; PILLOW_VERSION=""; PYTHON_EXECUTABLE=""; return 0
    fi
    local probe state
    probe='import importlib.util, json, sys
from importlib.metadata import version
present = importlib.util.find_spec("PIL") is not None
if present:
    from PIL import Image
print(json.dumps({"present": present, "version": version("Pillow") if present else None, "executable": sys.executable}))'
    state="$("$PYTHON_COMMAND" -B -c "$probe" 2>&1)" || die "Selected Python returned invalid Pillow status."
    PILLOW_PRESENT="$(printf '%s' "$state" | json_get - 'd.present')"
    PILLOW_VERSION="$(printf '%s' "$state" | json_get - 'd.version')"
    PYTHON_EXECUTABLE="$(printf '%s' "$state" | json_get - 'd.executable')"
    if [ "$PILLOW_PRESENT" = "true" ]; then PILLOW_PRESENT=1; else PILLOW_PRESENT=0; PILLOW_VERSION=""; fi
    [ -n "$PYTHON_EXECUTABLE" ] || die "Selected Python returned invalid Pillow status."
    if [ "$PILLOW_PRESENT" -eq 1 ] && [ -z "$PILLOW_VERSION" ]; then die "Selected Python returned invalid Pillow status."; fi
}

pandoc_manual_hint() {
    case "$(uname -s)" in
        Darwin) echo "Install Pandoc manually with an existing Homebrew (brew install pandoc); this helper never installs Homebrew." ;;
        Linux) echo "Install Pandoc manually with your distribution's package manager; this helper never uses sudo." ;;
        *) echo "Install Pandoc manually for this platform." ;;
    esac
}

dependency_setup() {
    local plugin_root="$1"
    assert_configuration
    have "$NPM_COMMAND" || die "Required command is unavailable: $NPM_COMMAND"
    have "$NODE_COMMAND" || die "Required command is unavailable: $NODE_COMMAND"
    [ -d "$plugin_root" ] || die "Dependency owner is missing: $plugin_root"

    local registry global_prefix
    registry="$(run_checked "$NPM_COMMAND" config get registry | tr -d '[:space:]')" || exit 1
    global_prefix="$(run_checked "$NPM_COMMAND" prefix --global | tr -d '[:space:]')" || exit 1
    [ -n "$registry" ] || die "npm must report a registry and an absolute global prefix."
    case "$global_prefix" in /*) ;; *) die "npm must report a registry and an absolute global prefix." ;; esac
    local global_modules="$global_prefix/lib/node_modules"

    # Read the reviewed pins from the owner's dependency registry, and look
    # for a cached Playwright Chromium under the runtime root.
    local dependency_registry="$plugin_root/scripts/shared/dependencies.cjs"
    [ -f "$dependency_registry" ] || die "Dependency registry is missing: $dependency_registry"
    local configuration
    configuration="$(node_eval '
const deps = require(process.argv[2]);
const packages = deps.mcpPackages().map(pkg => ({ name: pkg.name, version: pkg.version, scope: "private", route: pkg.route }));
for (const key of ["jszip", "mmdc", "svgexport"]) {
    const tool = deps.TOOLS[key];
    packages.push({ name: tool.package, version: tool.version, scope: tool.kind === "npm-global" ? "global" : "private", route: null });
}
const routingAvailable = typeof deps.registryTarballPrefix === "function";
let cachedChromium = null;
const runtimeRoot = process.argv[4];
if (runtimeRoot) {
    const fs = require("node:fs"), path = require("node:path");
    const owner = path.join(runtimeRoot, "node_modules", "@playwright", "mcp");
    try {
        const entry = require.resolve("playwright", { paths: [owner] });
        const relative = path.relative(path.join(runtimeRoot, "node_modules"), entry);
        if (!relative.startsWith(".." + path.sep) && !path.isAbsolute(relative)) {
            const executable = require(entry).chromium.executablePath();
            const isFile = f => { try { return fs.statSync(f).isFile(); } catch { return false; } };
            if (path.isAbsolute(executable)) {
                if (isFile(executable)) cachedChromium = executable;
                else {
                    const revision = path.dirname(path.dirname(executable));
                    if (/^chromium-\d+$/.test(path.basename(revision))) {
                        const cache = path.dirname(revision);
                        const suffix = path.relative(revision, executable);
                        const candidates = fs.readdirSync(cache, { withFileTypes: true })
                            .filter(d => d.isDirectory() && /^chromium-\d+$/.test(d.name))
                            .sort((a, b) => Number(b.name.slice(9)) - Number(a.name.slice(9)));
                        cachedChromium = candidates.map(d => path.join(cache, d.name, suffix)).find(isFile) || null;
                    }
                }
            }
        }
    } catch {}
}
console.log(JSON.stringify({ packages, routingAvailable,
    detectedTarballPrefix: routingAvailable ? deps.registryTarballPrefix(process.argv[3]) : null,
    pandocInstall: deps.TOOLS.pandoc.install, pillowPackage: deps.TOOLS.Pillow.package, cachedChromium }));
' "$dependency_registry" "$registry" "$RUNTIME_ROOT")" || die "The dependency registry could not be read."

    # Browser selection: explicit, then env, then cached Chromium, then a
    # system Chrome/Chromium/Edge that is actually installed. Never Edge by
    # assumption, never a download.
    local effective_browser="$BROWSER_PATH" browser_source="$BROWSER_SOURCE"
    if [ -z "$effective_browser" ]; then
        local cached
        cached="$(printf '%s' "$configuration" | json_get - 'd.cachedChromium')"
        if [ -n "$cached" ] && [ "$cached" != "null" ]; then
            effective_browser="$cached"; browser_source="cached Playwright Chromium"
        else
            local candidate=""
            case "$(uname -s)" in
                Darwin)
                    for candidate in \
                        "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
                        "/Applications/Chromium.app/Contents/MacOS/Chromium" \
                        "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"; do
                        [ -f "$candidate" ] && break; candidate=""
                    done ;;
                *)
                    for name in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge; do
                        if have "$name"; then candidate="$(command -v "$name")"; break; fi
                    done ;;
            esac
            if [ -n "$candidate" ]; then effective_browser="$candidate"; browser_source="system browser"; fi
        fi
    fi

    local packages_json routing_available detected_prefix pillow_package
    packages_json="$(printf '%s' "$configuration" | json_get - 'JSON.stringify(d.packages)')"
    routing_available="$(printf '%s' "$configuration" | json_get - 'd.routingAvailable')"
    detected_prefix="$(printf '%s' "$configuration" | json_get - 'd.detectedTarballPrefix')"
    pillow_package="$(printf '%s' "$configuration" | json_get - 'd.pillowPackage')"
    local routing_source="explicit prefix"
    if [ -z "$REGISTRY_TARBALL_PREFIX" ] && [ -n "$detected_prefix" ] && [ "$detected_prefix" != "null" ]; then
        REGISTRY_TARBALL_PREFIX="$detected_prefix"; routing_source="detected Microsoft proxy"
    fi
    if [ "$APPLY" -eq 1 ] && [ -n "$REGISTRY_TARBALL_PREFIX" ]; then
        local npm_version npm_major
        npm_version="$(run_checked "$NPM_COMMAND" --version | tr -d '[:space:]')" || exit 1
        npm_major="${npm_version%%.*}"
        case "$npm_major" in *[!0-9]*|"") die "Tarball routing requires npm 12 or later for full URL-prefix replacement." ;; esac
        [ "$npm_major" -ge 12 ] || die "Tarball routing requires npm 12 or later for full URL-prefix replacement."
    fi

    info "Dependency owner: $plugin_root"
    info "Registry: $registry"
    info "Private runtime: $RUNTIME_ROOT"
    info "Global npm prefix: $global_prefix"
    if [ "$routing_available" != "true" ]; then
        info "Automatic tarball routing is unavailable in this older plugin registry; use a confirmed explicit prefix if needed. No registry policy was changed."
    fi
    if [ -n "$effective_browser" ]; then
        info "Browser executable: $effective_browser ($browser_source; renderer processes only)"
    else
        info "Browser executable: Puppeteer default; no cached Playwright Chromium or system Chrome/Chromium selected. Renderer readiness is checked in --apply/--verify-only; select --browser-executable-path if needed."
    fi
    if [ -n "$REGISTRY_TARBALL_PREFIX" ]; then
        info "Tarball routing: $REGISTRY_TARBALL_PREFIX -> $registry ($routing_source; per-install URL-prefix replacement only)"
        if [ "$VERIFY_ONLY" -eq 1 ]; then info "VerifyOnly does not fetch packages or apply tarball routing."; fi
    fi

    # Installed status per package.
    local installed_json
    installed_json="$(PACKAGES_B64="$(printf '%s' "$packages_json" | base64 | tr -d '\n')" RUNTIME_ROOT_ENV="$RUNTIME_ROOT" GLOBAL_MODULES_ENV="$global_modules" "$NODE_COMMAND" -e '
const fs = require("node:fs"), path = require("node:path");
const packages = JSON.parse(Buffer.from(process.env.PACKAGES_B64, "base64").toString("utf8"));
console.log(JSON.stringify(packages.map(pkg => {
    const file = path.join(pkg.scope === "global" ? process.env.GLOBAL_MODULES_ENV : path.join(process.env.RUNTIME_ROOT_ENV, "node_modules"), pkg.name, "package.json");
    if (!fs.existsSync(file)) return { ...pkg, actual: null, status: "missing" };
    const actual = JSON.parse(fs.readFileSync(file, "utf8"));
    if (actual.name !== pkg.name || typeof actual.version !== "string") throw Error("Invalid installed package metadata: " + file);
    return { ...pkg, actual: actual.version, status: actual.version === pkg.version ? "matched" : "mismatched" };
})));')" || die "Installed package metadata could not be read."
    printf '%s' "$installed_json" | "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  for (const p of JSON.parse(s)) console.log(`${p.scope}: ${p.name}@${p.version}; installed=${p.actual}; status=${p.status}`);
});'

    pandoc_state
    pillow_state
    if [ "$PANDOC_PRESENT" -eq 1 ]; then info "Pandoc: $PANDOC_VERSION"; else info "Pandoc: missing"; fi
    if [ -n "$PYTHON_EXECUTABLE" ]; then info "Python: $PYTHON_EXECUTABLE"; else info "Python: missing; install Python separately"; fi
    if [ "$PILLOW_PRESENT" -eq 1 ]; then info "Pillow: $PILLOW_VERSION"; else info "Pillow: missing"; fi
    info "These tools support particular capabilities; core reasoning does not require the full set. Optional plugins and Python installation are excluded."

    if [ "$APPLY" -eq 0 ] && [ "$VERIFY_ONLY" -eq 0 ]; then
        info "Report only; nothing installed or changed. Use --apply for the reviewed npm pins and missing Pillow, or --verify-only for strict readiness checks."
        if [ "$PANDOC_PRESENT" -eq 0 ]; then pandoc_manual_hint; fi
        return 0
    fi
    [ -n "$PYTHON_EXECUTABLE" ] || die "Python is required for Pillow setup; install Python separately or select an existing interpreter with --python-command. No dependency installs started."

    if [ "$APPLY" -eq 1 ]; then
        if [ "$PANDOC_PRESENT" -eq 0 ]; then
            die "Pandoc is missing. $(pandoc_manual_hint) No dependency installs started."
        fi
        if [ "$PILLOW_PRESENT" -eq 0 ]; then
            run_checked "$PYTHON_COMMAND" -m pip --version >/dev/null || exit 1
        fi
        # Confirm every exact pin exists in the configured registry first.
        local spec_list spec expected available parsed
        spec_list="$(printf '%s' "$packages_json" | "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  for (const p of JSON.parse(s)) console.log(p.name+"@"+p.version+"\t"+p.version);
});')"
        while IFS="$(printf '\t')" read -r spec expected; do
            [ -n "$spec" ] || continue
            available="$("$NPM_COMMAND" view "$spec" version --json --prefer-online 2>&1)" || \
                die "The configured registry did not confirm the exact pinned version: $spec. No installs started."
            parsed="$(printf '%s' "$available" | json_get - 'Array.isArray(d)?d[0]:d')"
            [ "$parsed" = "$expected" ] || die "The configured registry did not confirm the exact pinned version: $spec. No installs started."
        done <<EOF
$spec_list
EOF
        info "All exact pins are listed by the configured registry; downloads may still fail."
        if [ "$PILLOW_PRESENT" -eq 0 ]; then
            run_checked "$PYTHON_COMMAND" -m pip install "$pillow_package" >/dev/null || exit 1
            pillow_state
            [ "$PILLOW_PRESENT" -eq 1 ] || die "Pillow installation verification failed in the selected Python."
        fi
        local scope_list scope
        scope_list="$(printf '%s' "$packages_json" | "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  for (const p of JSON.parse(s)) console.log(p.scope+"\t"+p.name+"@"+p.version);
});')"
        while IFS="$(printf '\t')" read -r scope spec; do
            [ -n "$spec" ] || continue
            local args=(install --save-exact --prefer-online --no-audit --no-fund)
            if [ -n "$REGISTRY_TARBALL_PREFIX" ]; then args+=("--replace-registry-host=$REGISTRY_TARBALL_PREFIX"); fi
            if [ "$scope" = "global" ]; then args+=(--global); else args+=(--prefix "$RUNTIME_ROOT"); fi
            args+=("$spec")
            run_checked "$NPM_COMMAND" "${args[@]}" >/dev/null || exit 1
        done <<EOF
$scope_list
EOF
    fi

    if [ "$PANDOC_PRESENT" -eq 0 ] || [ "$PILLOW_PRESENT" -eq 0 ]; then
        die "Pandoc or Pillow is missing; full dependency readiness is not verified. Use --apply or complete their setup separately."
    fi
    info "Verified Pandoc $PANDOC_VERSION and Pillow $PILLOW_VERSION in the selected Python."

    # Verify installed package metadata matches the pins.
    PACKAGES_B64="$(printf '%s' "$packages_json" | base64 | tr -d '\n')" RUNTIME_ROOT_ENV="$RUNTIME_ROOT" GLOBAL_MODULES_ENV="$global_modules" \
    "$NODE_COMMAND" -e '
const fs = require("node:fs"), path = require("node:path");
const packages = JSON.parse(Buffer.from(process.env.PACKAGES_B64, "base64").toString("utf8"));
for (const pkg of packages) {
    const file = path.join(pkg.scope === "global" ? process.env.GLOBAL_MODULES_ENV : path.join(process.env.RUNTIME_ROOT_ENV, "node_modules"), pkg.name, "package.json");
    const meta = JSON.parse(fs.readFileSync(file, "utf8"));
    if (meta.name !== pkg.name || meta.version !== pkg.version) { console.error("Installed package verification failed: " + pkg.name + "@" + pkg.version + "."); process.exit(2); }
}
' || die "Installed package verification failed."

    # Verify MCP launchers report the pinned versions.
    local previous_runtime_set=0 previous_runtime="${ALEX_ACT_ONE_RUNTIME_ROOT:-}"
    if [ -n "${ALEX_ACT_ONE_RUNTIME_ROOT:-}" ]; then previous_runtime_set=1; fi
    export ALEX_ACT_ONE_RUNTIME_ROOT="$RUNTIME_ROOT"
    local launcher="$plugin_root/skills/setup-dependencies/scripts/runtime-launcher.mjs"
    local mcp_count=0 package_count=0
    while IFS="$(printf '\t')" read -r route version; do
        [ -n "$route" ] || continue
        mcp_count=$((mcp_count+1))
        local reported
        reported="$(run_checked "$NODE_COMMAND" "$launcher" "$route" --version | tr -d '[:space:]')" || exit 1
        if [ "$reported" != "$version" ] && [ "$reported" != "Version $version" ] && [ "$(printf '%s' "$reported" | tr -d ' ')" != "Version$version" ]; then
            die "MCP launcher reported an unexpected version for $route: $reported"
        fi
    done <<EOF
$(printf '%s' "$packages_json" | "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{
  const pkgs=JSON.parse(s); console.log("COUNT\t"+pkgs.length);
  for (const p of pkgs) if (p.route) console.log(p.route+"\t"+p.version);
});' | grep -v '^COUNT' || true)
EOF
    package_count="$(printf '%s' "$packages_json" | "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{ console.log(JSON.parse(s).length); });')"
    mcp_count="$(printf '%s' "$packages_json" | "$NODE_COMMAND" -e '
let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{ console.log(JSON.parse(s).filter(p=>p.route).length); });')"
    if [ "$previous_runtime_set" -eq 1 ]; then export ALEX_ACT_ONE_RUNTIME_ROOT="$previous_runtime"; else unset ALEX_ACT_ONE_RUNTIME_ROOT; fi
    info "All $package_count selected pinned package versions and $mcp_count MCP launchers are verified. Checking renderer readiness."

    # Renderer readiness: real Mermaid and SVG-to-PNG renders in a temp dir.
    local render_script render_args=()
    render_script="$(mktemp "${TMPDIR:-/tmp}/one-render-verify-XXXXXX.mjs")"
    cat > "$render_script" <<'RENDER_EOF'
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
const modules = process.argv[2];
const browserExecutable = process.argv[3] || '';
const rendererEnv = browserExecutable ? { ...process.env, PUPPETEER_EXECUTABLE_PATH: browserExecutable } : process.env;
const root = fs.mkdtempSync(path.join(os.tmpdir(), 'one-render-verify-'));
try {
    const diagram = path.join(root, 'diagram.mmd'), svgInput = path.join(root, 'input.svg');
    fs.writeFileSync(diagram, 'graph TD\nA --> B\n');
    fs.writeFileSync(svgInput, '<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"><rect width="20" height="20" fill="blue"/></svg>');
    for (const [name, bin, output, args] of [
        ['@mermaid-js/mermaid-cli', 'mmdc', path.join(root, 'diagram.svg'), ['-i', diagram, '-o', path.join(root, 'diagram.svg')]],
        ['svgexport', 'svgexport', path.join(root, 'image.png'), [svgInput, path.join(root, 'image.png')]]
    ]) {
        const packageRoot = path.join(modules, name);
        const pkg = JSON.parse(fs.readFileSync(path.join(packageRoot, 'package.json'), 'utf8'));
        const cli = typeof pkg.bin === 'string' ? pkg.bin : pkg.bin?.[bin];
        if (!cli) throw Error(`Renderer entry point missing: ${name}`);
        const result = spawnSync(process.execPath, [path.join(packageRoot, cli), ...args], {
            encoding: 'utf8', timeout: 30000, maxBuffer: 1024 * 1024, env: rendererEnv
        });
        if (result.error || result.status !== 0) {
            const detail = result.error?.message || result.stderr || result.stdout;
            throw Error(`${name} render failed: ${String(detail).trim().slice(0, 2000)}\nPackage versions are installed, but renderer readiness is NOT verified. Browser setup may be incomplete because lifecycle scripts were blocked. To check a compatible existing browser without reinstalling packages, rerun with --verify-only --browser-executable-path <absolute-browser-path>. Review browser delivery separately; verification does not enable scripts or download browsers.`);
        }
        if (!fs.existsSync(output)) throw Error(`${name} exited successfully but did not create render output.`);
        const bytes = fs.readFileSync(output);
        const valid = bin === 'mmdc' ? /<svg[\s>]/.test(bytes.toString('utf8'))
            : bytes.length > 8 && bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]));
        if (!valid) throw Error(`${name} created invalid render output.`);
        console.log(`Render verified: ${name}`);
    }
} finally { fs.rmSync(root, { recursive: true, force: true }); }
RENDER_EOF
    render_args=("$render_script" "$global_modules")
    if [ -n "$effective_browser" ]; then render_args+=("$effective_browser"); fi
    local render_output
    render_output="$(run_checked "$NODE_COMMAND" "${render_args[@]}")" || { rm -f "$render_script"; exit 1; }
    rm -f "$render_script"
    printf '%s\n' "$render_output"
    info "Verified all selected pinned dependencies ($package_count), MCP launchers ($mcp_count), Pandoc/Pillow probes, and Mermaid/SVG-to-PNG rendering. Reload the host before using the MCP servers."
}

# -------------------------------------------------------------------- main

main() {
    assert_configuration
    if [ "$DEPENDENCIES_ONLY" -eq 1 ]; then
        dependency_setup "$SCRIPT_DIR"
        return 0
    fi
    plugin_setup
    local dependency_root="$INSTALLED_ROOT"
    if [ -z "$dependency_root" ]; then
        dependency_root="$SCRIPT_DIR"
        info "Plugin is absent: dependency status below uses checkout pins for planning only; --apply will use the installed release."
    fi
    dependency_setup "$dependency_root"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    main "$@"
fi
