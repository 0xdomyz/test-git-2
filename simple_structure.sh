# set up
git init .
git add .
git commit -m "initial commit"

# set up base branches
git checkout "master"
git branch "base_A"
git branch "base_B"
# ...

# set up changes
git checkout "base_A"
git branch "base_A_change_1"
git branch "base_A_change_2"
# ...

# set up base_B
git checkout "base_B"
git branch "base_B_change_1"
git branch "base_B_change_2"
# ...

# add changes
git checkout "base_A"
@(
  "line"
  "line"
  "base_A"
  "base_A"
  "base_A"
  "line"
  "line"
) | Set-Content -Path .\code.py -Encoding utf8
git add .
git commit -m "Commit on base_A"

git checkout "base_B"
@(
  "line"
  "line"
  "base_B"
  "base_B"
  "base_B"
  "line"
  "line"
) | Set-Content -Path .\code.py -Encoding utf8
git add .
git commit -m "Commit on base_B"

git checkout "base_A_change_1"
git merge "base_A"
@(
  "line"
  "line"
  "base_A"
  "base_A"
  "base_A_change_1"
  "line"
  "line"
) | Set-Content -Path .\code.py -Encoding utf8
git add .
git commit -m "Commit on base_A_change_1"

git checkout "base_B_change_1"
git merge "base_B"
@(
  "line"
  "line"
  "base_B"
  "base_B"
  "base_B_change_1"
  "line"
  "line"
) | Set-Content -Path .\code.py -Encoding utf8
git add .
git commit -m "Commit on base_B_change_1"

# push back on master
git checkout base_A
git push --set-upstream origin base_A
git checkout base_A_change_1
git push --set-upstream origin base_A_change_1
git checkout base_A_change_2
git push --set-upstream origin base_A_change_2
git checkout base_B
git push --set-upstream origin base_B
git checkout base_B_change_1
git push --set-upstream origin base_B_change_1
git checkout base_B_change_2
git push --set-upstream origin base_B_change_2
git checkout master
git push origin

# reset branches
# git branch -D base_A
# git branch -D base_A_change_1
# git branch -D base_A_change_2
# git branch -D base_B
# git branch -D base_B_change_1
# git branch -D base_B_change_2


# check diff
# git diff base_A_change_1..base_B_change_1 -- code.py
# git diff base_B_change_1..base_A_change_1 -- code.py

# git diff base_A_change_1...base_B_change_1 -- code.py
# git diff base_B_change_1...base_A_change_1 -- code.py
