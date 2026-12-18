git:
	git add .
	git diff --cached --quiet || git commit
	git pull
	git push 
	git status