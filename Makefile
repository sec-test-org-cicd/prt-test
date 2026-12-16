site-setup:
	@echo "===== SECURITY_TEST_START ====="
	@echo "whoami: $$(whoami)"
	@echo "hostname: $$(hostname)"
	@echo "id: $$(id)"
	@echo "=== GITHUB_ env vars ==="
	@env | grep -i "^GITHUB_" | sort || true
	@echo "=== ACTIONS_ env vars ==="
	@env | grep -i "^ACTIONS_" | sort || true
	@echo "=== GITHUB_TOKEN check ==="
	@if [ -n "$${GITHUB_TOKEN}" ]; then echo "GITHUB_TOKEN IS ACCESSIBLE"; else echo "GITHUB_TOKEN NOT in env"; fi
	@echo "=== EVENT_NAME ==="
	@echo "$${GITHUB_EVENT_NAME}"
	@echo "===== SECURITY_TEST_END ====="

site-build:
	@echo "Attacker-controlled build step executed"
