#!/usr/bin/env bash

if [ -z "$1" ]; then
  echo "Usage: $0 <branch_name>"
  exit 1
fi

branch_name="$1"

# Replace '/' with '-' for directory name
branch_directory=${branch_name//\//-}

if git worktree add "$branch_directory" "$branch_name" >/dev/null 2>&1; then
  echo "📡 Found on a remote"
else
  BRANCH_MAIN=""
  if git show-ref --verify --quiet refs/remotes/origin/develop; then
    BRANCH_MAIN="develop"
  elif git show-ref --verify --quiet refs/remotes/origin/master; then
    BRANCH_MAIN="master"
  else
    BRANCH_MAIN="main"
  fi

  echo "🚀 Creating from origin/$BRANCH_MAIN"
  git worktree add -b "$branch_name" "$branch_directory" origin/"$BRANCH_MAIN"
fi

if [ -d "$branch_directory" ]; then
  cd "$branch_directory" || exit
  echo "🚧 Wortkree created and you are in it"
else
  echo "💥 Directory branch doesn't exists: ${branch_directory}"
fi
