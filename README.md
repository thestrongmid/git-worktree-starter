# 🌳 Git Worktree Starter

> Battle-tested scripts to simplify Git worktrees and manage multi-branch development without stashing or context switching.

This repository provides a specialized workflow that sets up a bare Git repository alongside sibling worktree directories. This architecture keeps your root project folder clean and isolates branch dependencies.

## 🚀 Setup

You can either clone this repository or simply create the `git-worktree-init.sh` and `git-worktree-add.sh` files on your local machine and copy the contents of the scripts directly from GitHub.

Once you have the files, ensure they are executable:

\`\`\`bash
chmod +x init.sh add.sh
\`\`\`

### 💡 Pro Tip: Global Aliases (Recommended)

To use these scripts from anywhere on your system, it is highly recommended to create aliases in your shell profile (e.g., `~/.zshrc` or `~/.bashrc`). 

Add the following lines to your configuration file, making sure to replace the path with the actual location of the scripts:

\`\`\`bash
# Git Worktree Starter Aliases
alias gwti="source ~/path/to/git-worktree-starter/init.sh"
alias gwta="source ~/path/to/git-worktree-starter/add.sh"
\`\`\`

## 🛠️ Commands

### 1. Initialize a Repository (`git-worktree-init.sh`)

Sets up a new project directory using a bare clone architecture. It hides the administrative Git data inside a `.bare` folder and links the root `.git` file, preparing the root directory to host your worktrees.

**Usage:**
```bash
gwti <git-repo-url> [optional-directory-name]
```

**Example:**
```bash
gwti git@github.com:thestrongmid/my-project.git
```

**Targeted Structure:**
```text
my-project/
├── .bare/                 # The actual git repository data
├── .git                   # Pointer to .bare
```

### 2. Add a Worktree (`git-worktree-add.sh`)

Creates a new worktree directory for a specified branch. 

If the branch exists on the remote, it checks it out automatically. If it's a new branch, it intelligently determines your repository's primary branch (`develop`, `master`, or `main`) and branches off of that. Branch names containing slashes (like `feature/ticket-123`) are automatically sanitized into hyphenated directory names (like `feature-ticket-123`).

**Usage:**
```bash
gwta <branch-name>
```

**Example:**
```bash
gwta feature/new-login
```

**Resulting Structure:**
```text
my-project/
├── .bare/
├── .git
├── main/                  
└── feature-new-login/     # New isolated worktree ready for development
```

