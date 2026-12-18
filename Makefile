.DEFAULT_GOAL := menu
.PHONY: menu
menu:
ifeq ($(OS),Windows_NT)
	pwsh -NoProfile -File "$(USERPROFILE)/bin/make-menu.ps1"
else
	make-menu
endif


.PHONY: git 
git:  ## Stage, commit (with editor), rebase-pull, push , status
	git add -A
	git diff-index --quiet HEAD || git commit
	git pull --rebase
	git push origin
	git push github
	git status

