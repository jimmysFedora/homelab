echo Starting cloning process...
git clone https://code.mistyfumes.dev/sly/homelab --mirror
echo Finished cloning homelab!

echo Traversing into homelab.git
cd homelab.git

echo Adding remote source to GitHub
git remote add github https://github.com/jimmysFedora/homelab.git
echo Remote source added!

git remote -v

echo Pushing all changes from Gitea to GitHub
git push github main --force
echo Sucessfully pushed to github.com/jimmysFedora/homelab

echo Traversing out of homelab.git folder
cd ..

echo Removing homelab.git folder
rm -rf homelab.git
echo Sucessfully removed homelab.git folder!
ls
