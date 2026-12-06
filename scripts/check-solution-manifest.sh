#!/usr/bin/env bash
# Smoke check for solution/ manifests.
# Pre-activation (placeholder-only): exit 0 with a note that pack must fail.
# After unpack: require XML Other/Solution.xml and/or YAML solutions/*/solution.yml.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOLUTION_DIR="${ROOT}/solution"

if [[ ! -d "${SOLUTION_DIR}" ]]; then
  echo "error: solution/ directory missing" >&2
  exit 1
fi

# Count non-README tracked content under solution/
mapfile -t EXTRA < <(
  find "${SOLUTION_DIR}" -type f \
    ! -name 'README.md' \
    ! -name '.gitkeep' \
    | sort
)

XML_MANIFEST="${SOLUTION_DIR}/Other/Solution.xml"
YAML_GLOB=( "${SOLUTION_DIR}"/solutions/*/solution.yml )
HAS_YAML=0
for f in "${YAML_GLOB[@]}"; do
  if [[ -f "${f}" ]]; then
    HAS_YAML=1
    break
  fi
done

if [[ ${#EXTRA[@]} -eq 0 ]]; then
  echo "OK: solution/ is pre-activation placeholder only (README notes)."
  echo "Do NOT run pac solution pack yet — expected to fail without Other/Solution.xml or solutions/*/solution.yml."
  exit 0
fi

if [[ -f "${XML_MANIFEST}" || "${HAS_YAML}" -eq 1 ]]; then
  echo "OK: found solution manifest(s)."
  [[ -f "${XML_MANIFEST}" ]] && echo "  - ${XML_MANIFEST#"${ROOT}/"}"
  if [[ "${HAS_YAML}" -eq 1 ]]; then
    for f in "${YAML_GLOB[@]}"; do
      [[ -f "${f}" ]] && echo "  - ${f#"${ROOT}/"}"
    done
  fi
  echo "Reminder: for modern Copilot-triggered cloud flows prefer YAML / modernflows unpack (see scripts/pac-notes.md)."
  exit 0
fi

echo "error: solution/ has files but no recognized manifest." >&2
echo "Expected either:" >&2
echo "  - Other/Solution.xml  (legacy XML unpack)" >&2
echo "  - solutions/<UniqueName>/solution.yml  (YAML / Dataverse Git layout)" >&2
echo "Found non-README files:" >&2
printf '  %s\n' "${EXTRA[@]#"${ROOT}/"}" >&2
exit 1
