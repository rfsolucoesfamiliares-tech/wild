#!/usr/bin/env bash
set -euo pipefail

readonly GODOT_VERSION="4.6.1"
readonly RELEASE_TAG="${GODOT_VERSION}-stable"
readonly RELEASE_BASE="https://github.com/godotengine/godot-builds/releases/download/${RELEASE_TAG}"
readonly TEMPLATE_ARCHIVE="Godot_v${GODOT_VERSION}-stable_export_templates.tpz"
readonly GODOT_BIN="${GODOT_INSTALL_BIN:-${HOME}/.local/bin/godot}"
readonly TEMPLATE_DIR="${GODOT_TEMPLATE_DIR:-${HOME}/.local/share/godot/export_templates/${GODOT_VERSION}.stable}"

if [[ ! -x "${GODOT_BIN}" ]] || ! "${GODOT_BIN}" --version 2>/dev/null | grep -q "^${GODOT_VERSION}\.stable"; then
	echo "Pinned Godot ${GODOT_VERSION} editor is missing: ${GODOT_BIN}" >&2
	exit 2
fi

if [[ -s "${TEMPLATE_DIR}/android_debug.apk" ]] && [[ -s "${TEMPLATE_DIR}/version.txt" ]] && grep -q "${GODOT_VERSION}" "${TEMPLATE_DIR}/version.txt"; then
	echo "Godot ${GODOT_VERSION} Android debug export template is ready."
	exit 0
fi

temporary_dir="$(mktemp -d)"
trap 'rm -rf "${temporary_dir}"' EXIT
mkdir -p "${TEMPLATE_DIR}"
curl --fail --location --retry 3 --output "${temporary_dir}/${TEMPLATE_ARCHIVE}" "${RELEASE_BASE}/${TEMPLATE_ARCHIVE}"
unzip -p "${temporary_dir}/${TEMPLATE_ARCHIVE}" templates/android_debug.apk > "${temporary_dir}/android_debug.apk"
unzip -p "${temporary_dir}/${TEMPLATE_ARCHIVE}" templates/version.txt > "${temporary_dir}/version.txt"
grep -q "${GODOT_VERSION}" "${temporary_dir}/version.txt"
test -s "${temporary_dir}/android_debug.apk"
install -m 0644 "${temporary_dir}/android_debug.apk" "${TEMPLATE_DIR}/android_debug.apk"
install -m 0644 "${temporary_dir}/version.txt" "${TEMPLATE_DIR}/version.txt"
echo "Godot ${GODOT_VERSION} Android debug export template installed at ${TEMPLATE_DIR}/android_debug.apk."
