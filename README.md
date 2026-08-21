# 🌳 Git Worktree Starter

> Battle-tested scripts to simplify Git worktrees and manage multi-branch development without stashing or context switching.

This repository provides a specialized workflow that sets up a bare Git repository alongside sibling worktree directories. This architecture keeps your root project folder clean and isolates branch dependencies.

## 🚀 Setup

Clone this repository or copy the scripts to your local machine, and ensure they are executable:

\`\`\`bash
chmod +x git-worktree-init.sh git-worktree-add.sh
\`\`\`

## 🛠️ Commands

### 1. Initialize a Repository (\`git-worktree-init.sh\`)

Sets up a new project directory using a bare clone architecture. It hides the administrative Git data inside a \`.bare\` folder and links the root \`.git\` file, preparing the root directory to host your worktrees.

**Usage:**
\`\`\`bash
./init.sh <git-repo-url> [optional-directory-name]
\`\`\`

**Example:**
\`\`\`bash
./init.sh git@github.com:thestrongmid/my-project.git
\`\`\`

**Targeted Structure:**
\`\`\`text
my-project/
├── .bare/                 # The actual git repository data
├── .git                   # Pointer to .bare
\`\`\`

### 2. Add a Worktree (\`add.sh\`)

Creates a new worktree directory for a specified branch. 

If the branch exists on the remote, it checks it out automatically. If it's a new branch, it intelligently determines your repository's primary branch (\`develop\`, \`master\`, or \`main\`) and branches off of that. Branch names containing slashes (like \`feature/ticket-123\`) are automatically sanitized into hyphenated directory names (like \`feature-ticket-123\`).

**Usage:**
\`\`\`bash
./git-worktree-add.sh <branch-name>
\`\`\`

**Example:**
\`\`\`bash
./git-worktree-add.sh feature/new-login
\`\`\`

**Resulting Structure:**
\`\`\`text
my-project/
├── .bare/
├── .git
├── main/                  
└── feature-new-login/     # New isolated worktree ready for development
\`\`\`

