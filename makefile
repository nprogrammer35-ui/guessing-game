.PHONY: all

all:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash game where you guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Project information" >> README.md
	@echo "" >> README.md
	@echo "- Date and time of make execution: $$(date)" >> README.md
	@echo "- Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## How to run" >> README.md
	@echo "" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md
