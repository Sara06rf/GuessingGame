.RECIPEPREFIX := >
.PHONY: all FORCE

all: README.md

README.md: guessinggame.sh makefile FORCE
>printf "# Guessing Game\n\n" > README.md
>printf "Project created for the Unix course.\n\n" >> README.md
>printf "Date and time of make execution: %s\n\n" "$$(date)" >> README.md
>printf "Number of lines in guessinggame.sh: %s\n" "$$(wc -l < guessinggame.sh)" >> README.md

FORCE:
