GLOBAL_SKILLS_DIR := $(HOME)/.gemini/config/skills

.PHONY: install update hooks run test lint

install:
	@mkdir -p "$(GLOBAL_SKILLS_DIR)"
	@for dir in skills/*/; do \
		name=$$(basename "$$dir"); \
		mkdir -p "$(GLOBAL_SKILLS_DIR)/$$name"; \
		rsync -a --delete "$$dir" "$(GLOBAL_SKILLS_DIR)/$$name/"; \
		echo "Installed skill: $$name -> $(GLOBAL_SKILLS_DIR)/$$name"; \
	done

update: install hooks

hooks:
	@chmod +x .githooks/pre-push
	@git config core.hooksPath .githooks
	@echo "Configured git hooks path -> .githooks"

run:
	@echo "Skills in repository:"
	@for dir in skills/*/; do \
		name=$$(basename "$$dir"); \
		echo "  - $$name ($$dir""SKILL.md)"; \
	done

lint:
	@status=0; \
	for dir in skills/*/; do \
		name=$$(basename "$$dir"); \
		file="$${dir}SKILL.md"; \
		if [ ! -f "$$file" ]; then \
			echo "ERROR: Missing $$file"; status=1; continue; \
		fi; \
		if [ "$$(head -n 1 "$$file")" != "---" ]; then \
			echo "ERROR: $$file must start with YAML frontmatter (---)"; status=1; \
		fi; \
		if ! grep -Eq "^name:[[:space:]]*$$name$$" "$$file"; then \
			echo "ERROR: $$file frontmatter name does not match directory '$$name'"; status=1; \
		fi; \
		if ! grep -Eq "^description:" "$$file"; then \
			echo "ERROR: $$file missing frontmatter description"; status=1; \
		fi; \
	done; \
	exit $$status

test: lint
	@if [ ! -x .githooks/pre-push ]; then \
		echo "ERROR: .githooks/pre-push is missing or not executable"; exit 1; \
	fi
	@echo "All skill definitions and git hooks validated successfully."
