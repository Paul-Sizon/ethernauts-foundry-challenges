.PHONY: new

# Load environment variables
include .env
export

# Create a new level script from template
# Usage: make new Denial
new:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		read -p "Enter new level name (without .s.sol): " name; \
		cp script/Template.s.sol "script/$${name}.s.sol" && \
		echo "✓ Created script/$${name}.s.sol"; \
	else \
		cp script/Template.s.sol "script/$(filter-out $@,$(MAKECMDGOALS)).s.sol" && \
		echo "✓ Created script/$(filter-out $@,$(MAKECMDGOALS)).s.sol"; \
	fi

# Catch-all target to handle the level name as a target
%:
	@: