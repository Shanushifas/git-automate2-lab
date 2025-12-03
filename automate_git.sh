#!/bin/bash
echo "enter a commit message"
read message
if [ ! -d ".git" ]; then 
	git init
	echo "git initialise"
fi
git add .
git commit -m "$message"
if ! git remote | grep origin > /dev/null; then
	echo "enter git repositary url"
	read repo
	git remote add origin "$repo"
fi
git branch -m main
git push -u origin main
echo "automation completed succesfully"

