# N8N Workflow

The **Copy Generator** workflow lives at `n8n-workflows/copy-generator.workflow.json`. Import it into your N8N instance to get started.

## Nodes

| # | Node | Type | Purpose |
|---|------|------|---------|
| 1 | **Webhook** | `n8n-nodes-base.webhook` | Receives a POST request to `/generate-copy` with a `product_name` in the body |
| 2 | **Generate Copy** | `n8n-nodes-base.openAi` | Calls GPT-4o to produce formal, casual, and punchy copy versions as a JSON object |
| 3 | **Parse Response** | `n8n-nodes-base.code` | Extracts and validates the three copy fields from the OpenAI response |
| 4 | **Write Copy File** | `n8n-nodes-base.executeCommand` | Runs `scripts/write_copy.py` to save the copy as a Markdown page in `docs/` |
| 5 | **Respond to Webhook** | `n8n-nodes-base.respondToWebhook` | Returns a JSON response confirming success and the path of the generated file |

## Importing

1. In N8N, go to **Workflows → Import from file**
2. Select `n8n-workflows/copy-generator.workflow.json`
3. Open the **Generate Copy** node and attach your OpenAI API credentials
4. Activate the workflow with the toggle in the top-right corner

## Trigger

```bash
curl -X POST http://localhost:5678/webhook/generate-copy \
  -H "Content-Type: application/json" \
  -d '{"product_name": "My Product"}'
```

## Response

```json
{
  "success": true,
  "product": "My Product",
  "file": "docs/my-product.md"
}
```
