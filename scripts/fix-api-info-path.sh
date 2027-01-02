#!/usr/bin/env bash
# The OpenAPI plugin does not know the version routes. Point each API page to its own
# overview page: v5 under /docs/next, v4 under /docs.
set -euo pipefail
cd "$(dirname "$0")/.."
find docs/reference -name '*.api.mdx' -exec perl -pi -e 's|^info_path: docs/reference/|info_path: docs/next/reference/|' {} +
find versioned_docs/version-v4/reference -name '*.api.mdx' -exec perl -pi -e 's|^info_path: versioned_docs/version-v4/|info_path: docs/|' {} +
