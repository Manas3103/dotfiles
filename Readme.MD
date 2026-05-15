# This is a Readme file i will here add how to authenticate the gihub from terminal and create a repo and all. I am also going to add how to configure the vim for best usage.
# Standard Operating Procedure (SOP)

# Setting Up GitHub CLI + Portable Dotfiles Workflow

This guide explains:

1. Installing Git and GitHub CLI
2. Logging into GitHub
3. HTTPS vs SSH authentication
4. Creating repositories directly from terminal
5. Creating a portable dotfiles workflow
6. Syncing Vim configs across multiple machines
7. Best practices for long-term maintenance

Tools involved:

* Git
* GitHub CLI
* [GitHub](https://github.com?utm_source=chatgpt.com)

---

# 1. Why Use a Dotfiles Repository?

A **dotfiles repository** is a Git repository used to store:

* Vim configurations
* Bash/Zsh configurations
* Git settings
* Tmux settings
* SSH configs
* aliases and scripts

Benefits:

* Same environment everywhere
* Easy backups
* Fast machine setup
* Version history
* One update syncs all systems

This is standard practice for:

* developers
* researchers
* Linux users
* HPC users
* CERN lxplus users
* cluster users

---

# 2. Install Git

Check if Git exists:

```bash id="0lr7m8"
git --version
```

If installed:

```txt id="j1e3lt"
git version 2.xx.x
```

---

## Ubuntu / Debian

```bash id="q7x2nk"
sudo apt update
sudo apt install git
```

---

## Fedora

```bash id="7qukho"
sudo dnf install git
```

---

# 3. Install GitHub CLI (`gh`)

GitHub CLI allows:

* creating repos
* cloning repos
* pull requests
* authentication
* repo management

without opening browser repeatedly.

Official site:

[GitHub CLI Official Site](https://cli.github.com?utm_source=chatgpt.com)

---

## Ubuntu / Debian

Try:

```bash id="d3m8xv"
sudo apt install gh
```

If unavailable, follow official installation instructions.

---

## Verify Installation

```bash id="7y3h2r"
gh --version
```

---

# 4. Understanding HTTPS vs SSH

GitHub supports two authentication methods.

---

# Method 1 — HTTPS (Beginner Friendly)

Example remote URL:

```txt id="ovjp6x"
https://github.com/username/repo.git
```

Advantages:

* easier setup
* works almost everywhere
* good for beginners

Disadvantages:

* sometimes asks for authentication
* depends on credential storage

Best for:

* beginners
* temporary systems
* simple workflows

---

# Method 2 — SSH (Professional / Long-Term)

Example remote URL:

```txt id="5w3hz5"
git@github.com:username/repo.git
```

Advantages:

* passwordless pushes
* cleaner workflow
* preferred by advanced users
* excellent for multiple machines

Disadvantages:

* initial setup more complicated

Best for:

* developers
* cluster users
* multiple systems
* long-term Linux workflows

---

# Recommendation For You

Since you use:

* local desktops
* CMS LPC
* lxplus

eventually SSH is ideal.

But HTTPS is perfectly fine initially.

You can switch later.

---

# 5. Login Using GitHub CLI

Run:

```bash id="2ev9ca"
gh auth login
```

It will ask:

## Step A

```txt id="u8y1j2"
What account do you want to log into?
```

Choose:

```txt id="9pdv2l"
GitHub.com
```

---

## Step B

```txt id="k6i0dt"
What is your preferred protocol?
```

Choose:

* HTTPS → easier
* SSH → advanced

---

## Step C

Browser authentication opens.

Login to GitHub.

Done.

---

# 6. Configure Git Identity

VERY IMPORTANT.

Without this, commits may fail.

Set globally:

```bash id="ltqkkv"
git config --global user.name "Your Name"
git config --global user.email "your_email@example.com"
```

Verify:

```bash id="0p6wq3"
git config --global --list
```

---

# 7. Create a Dotfiles Repository Locally

Create directory:

```bash id="j1xq4g"
mkdir ~/dotfiles
cd ~/dotfiles
```

Initialize git:

```bash id="aj4d0m"
git init
```

Create README:

```bash id="khj3ql"
echo "# Dotfiles" > README.md
```

---

# 8. One-Liner GitHub Repo Creation

This command:

* creates GitHub repo
* connects local repo
* pushes code

all at once.

---

## Public Repo

```bash id="71h8bo"
gh repo create dotfiles --public --source=. --push
```

---

## Private Repo

```bash id="4gwb8h"
gh repo create dotfiles --private --source=. --push
```

---

# 9. Recommended Dotfiles Structure

Recommended structure:

```txt id="6r5j3n"
dotfiles/
├── vim/
│   └── vimrc
├── bash/
│   └── bashrc
├── git/
│   └── gitconfig
├── tmux/
│   └── tmux.conf
├── ssh/
│   └── config
├── scripts/
│   └── useful_scripts.sh
└── README.md
```

---

# 10. Recommended Vim Structure

Inside:

```txt id="g62w3o"
dotfiles/vim/
```

create:

```txt id="1mn0tb"
vimrc
```

Then symlink:

```bash id="2b4x0r"
ln -s ~/dotfiles/vim/vimrc ~/.vimrc
```

Now your real vim config is managed by Git.

---

# 11. Updating Your Configuration

After editing configs:

```bash id="mh7gl5"
cd ~/dotfiles
git add .
git commit -m "updated vimrc"
git push
```

---

# 12. Using Dotfiles on Another Machine

Clone repository:

```bash id="sv3twf"
git clone https://github.com/YOURNAME/dotfiles.git ~/dotfiles
```

OR SSH version:

```bash id="9ue7ux"
git clone git@github.com:YOURNAME/dotfiles.git ~/dotfiles
```

---

# 13. Activate Vim Config on New Machine

Create symlink:

```bash id="e4af1z"
ln -s ~/dotfiles/vim/vimrc ~/.vimrc
```

Open Vim:

```bash id="uk1i1z"
vim
```

Your plugins auto-install.

---

# 14. Pulling Updates

On any machine:

```bash id="b5e4bz"
cd ~/dotfiles
git pull
```

Everything updates immediately.

---

# 15. SSH Setup (Advanced but Recommended)

---

## Generate SSH Key

```bash id="48g3bc"
ssh-keygen -t ed25519 -C "your_email@example.com"
```

Press Enter through prompts.

---

## Check Key

```bash id="9r39sv"
cat ~/.ssh/id_ed25519.pub
```

Copy output.

---

## Add SSH Key to GitHub

Open:

[GitHub SSH Keys Settings](https://github.com/settings/keys?utm_source=chatgpt.com)

Add new key.

---

## Test Connection

```bash id="ow6s2n"
ssh -T git@github.com
```

Success message appears.

---

# 16. Important Things To Keep In Mind

---

## NEVER Store Secrets

Do NOT commit:

* passwords
* tokens
* API keys
* SSH private keys
* `.env` files

---

## Use `.gitignore`

Create:

```bash id="8x2fph"
touch .gitignore
```

Example:

```txt id="z1nh0j"
*.swp
*.swo
*.tmp
```

---

## Keep Config Lightweight

Especially for:

* lxplus
* cluster systems
* remote SSH systems

Avoid:

* very heavy plugins
* GPU/UI dependent plugins
* machine-specific paths

---

## Test Before Pushing

Bad configs can break Vim startup everywhere.

Check:

```bash id="0u7v9e"
vim ~/.vimrc
```

before committing.

---

# 17. Recommended Beginner Vim Plugins

Safe portable plugins:

| Plugin       | Purpose          |
| ------------ | ---------------- |
| vim-airline  | status bar       |
| auto-pairs   | auto brackets    |
| vim-markdown | markdown editing |
| undotree     | undo history     |
| spacecamp    | colorscheme      |

These work well on:

* laptops
* servers
* lxplus
* ssh terminals

---

# 18. Long-Term Upgrade Path

Later you can add:

| Tool    | Purpose              |
| ------- | -------------------- |
| tmux    | terminal sessions    |
| Neovim  | modern Vim ecosystem |
| ripgrep | code searching       |
| fzf     | fast file search     |

---

# 19. Typical Daily Workflow

## Edit config

```bash id="m1mh2h"
vim ~/dotfiles/vim/vimrc
```

---

## Save changes

```bash id="g3w1n6"
cd ~/dotfiles
git add .
git commit -m "improved vim config"
git push
```

---

## Update another machine

```bash id="ofllk6"
cd ~/dotfiles
git pull
```

Done.

---

# 20. Final Recommended Workflow For You

Because you work across:

* desktops
* remote clusters
* lxplus
* CMS LPC

the best workflow is:

## Use:

* lightweight Vim setup
* GitHub-hosted dotfiles
* symlink-based configs
* GitHub CLI
* eventually SSH authentication

This becomes:

* portable
* reproducible
* maintainable
* professional

and saves enormous time long term.

