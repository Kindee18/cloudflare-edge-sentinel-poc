.PHONY: audit test help

help:
	@echo "Cloudflare Edge Sentinel: High-Performance Linux Audit"
	@echo ""
	@echo "Usage:"
	@echo "  make audit    Run the full edge node performance & health audit"
	@echo "  make test     Run syntax verification on the audit script"

audit:
	@echo "[START] Starting Edge Node Audit..."
	@bash scripts/audit_edge.sh

test:
	@echo "[SETUP] Verifying script syntax..."
	@bash -n scripts/audit_edge.sh
	@echo "[SUCCESS] Syntax verified."
