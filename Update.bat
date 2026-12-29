@echo off
echo Creating fresh history...
git checkout --orphan latest
git add -A
git commit -m "Automated push on %date%"
git branch -D master
git branch -m master
git push -f origin master
echo Cleaning up...
git gc --aggressive --prune=all
echo Done.
