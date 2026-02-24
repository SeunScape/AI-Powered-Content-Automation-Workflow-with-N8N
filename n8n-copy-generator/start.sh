#!/bin/bash

set -e

# ── MkDocs ────────────────────────────────────────────────────────────────────

if ! command -v mkdocs &>/dev/null; then
  echo "mkdocs not found. Installing..."
  pip install mkdocs mkdocs-material
else
  echo "mkdocs is already installed ($(mkdocs --version))."
fi

# ── N8N Setup Instructions ────────────────────────────────────────────────────

cat <<'EOF'

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  N8N Copy Generator — Setup Instructions
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Import the workflow into N8N:
   - Open your N8N instance
   - Go to Workflows → Import from file
   - Select: n8n-workflows/copy-generator.workflow.json

2. Configure credentials:
   - Open the "Generate Copy" node
   - Attach your OpenAI API credentials

3. Activate the workflow using the toggle in the top-right corner.

4. Note your webhook URL. It will look like:
   http://<your-n8n-host>:5678/webhook/generate-copy

5. Test the webhook with curl:

   curl -X POST http://localhost:5678/webhook/generate-copy \
     -H "Content-Type: application/json" \
     -d '{"product_name": "My Product"}'

6. On success, the response will look like:
   {"success": true, "product": "My Product", "file": "docs/my-product.md"}

7. Refresh this MkDocs site to see the generated page appear in the docs.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

EOF

# ── MkDocs Serve ──────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Starting MkDocs at http://127.0.0.1:8000 ..."
echo ""

mkdocs serve --config-file "$SCRIPT_DIR/mkdocs.yml"
