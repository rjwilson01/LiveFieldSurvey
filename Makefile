.DEFAULT_GOAL := menu
.PHONY: menu
menu:
ifeq ($(OS),Windows_NT)
	pwsh -NoProfile -File "$(USERPROFILE)/bin/make-menu.ps1"
else
	make-menu
endif

git: edit
	git add .
	git diff --cached --quiet || git commit
	git pull
	git push 
	git status
	
edit:
	notepad++ Makefile
	
		