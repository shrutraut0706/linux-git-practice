# Linux & Git Learning Repository

## 📌 Overview

Personal learning repository for **Linux basics**, **Git version control**, **GitHub workflow**, and **AWS fundamentals**. This repository contains practical examples, commands, scripts, and documentation for DevOps foundational concepts. Perfect for beginners transitioning from Windows to Linux environment.

### Learning Objectives
- Master essential Linux commands
- Understand Git version control workflow
- Learn GitHub collaboration basics
- Explore AWS EC2 fundamentals
- Build foundation for DevOps careers

---

## 🛠️ Tools & Technologies Used

- **Linux**: Ubuntu/CentOS command line
- **Git**: Version control system
- **GitHub**: Remote repository hosting
- **AWS**: EC2, S3, IAM (basics)
- **SSH**: Secure shell access

---

## 📂 Project Structure

```
linux-git-practice/
├── README.md
├── LEARNING-ROADMAP.md
├── linux-basics/
│   ├── 01-File-Operations.md
│   ├── 02-Directory-Navigation.md
│   ├── 03-User-Permissions.md
│   ├── 04-Text-Processing.md
│   ├── 05-Shell-Scripting.md
│   └── commands-cheatsheet.md
├── git-github/
│   ├── 01-Git-Setup.md
│   ├── 02-Basic-Workflow.md
│   ├── 03-Branching-Merging.md
│   ├── 04-Remote-Repositories.md
│   ├── 05-Collaboration.md
│   └── git-commands-cheatsheet.md
├── aws-basics/
│   ├── 01-EC2-Instances.md
│   ├── 02-S3-Storage.md
│   ├── 03-IAM-Users.md
│   ├── 04-Security-Groups.md
│   └── aws-tutorial.md
├── scripts/
│   ├── system-info.sh
│   ├── backup-script.sh
│   ├── auto-commit.sh
│   └── deploy-script.sh
├── practice-files/
│   ├── sample-data.txt
│   ├── test-repo.git
│   └── ec2-notes.md
└── notes/
    ├── Daily-Learning-Log.md
    ├── Troubleshooting.md
    └── Resources.md
```

---

## 🚀 Getting Started

### Prerequisites
- Linux system (Ubuntu 18.04+) or Windows with WSL
- Git installed (`sudo apt-get install git`)
- GitHub account created
- Basic command line knowledge

### Initial Setup

1. **Clone this repository**
   ```bash
   git clone https://github.com/shrutiraut/linux-git-practice.git
   cd linux-git-practice
   ```

2. **Configure Git**
   ```bash
   git config --global user.name "Shruti Raut"
   git config --global user.email "shrutiraut0706@gmail.com"
   git config --list
   ```

3. **Verify Git installation**
   ```bash
   git --version
   ssh -T git@github.com
   ```

---

## 📖 Learning Paths

### Path 1: Linux Basics (Week 1-2)

**Day 1-2: File & Directory Operations**
```bash
# Navigation
pwd                           # Print working directory
ls -la                        # List with details
cd /path/to/folder           # Change directory
mkdir my-folder              # Create directory
rmdir old-folder             # Remove directory (if empty)

# File Operations
touch newfile.txt            # Create empty file
cat > file.txt               # Create with content
cat file.txt                 # View file content
cp source.txt dest.txt       # Copy file
mv oldname.txt newname.txt   # Rename/move file
rm file.txt                  # Delete file
```

**Day 3: Permissions**
```bash
chmod 755 script.sh          # Change permissions (rwx-rx-rx)
chown user:group file.txt    # Change ownership
ls -l                        # View permissions
sudo su                      # Switch to root (USE CAREFULLY!)
```

**Day 4-5: Text Processing**
```bash
grep "error" logfile.txt     # Find text in file
sed 's/old/new/' file.txt    # Replace text
awk '{print $1}' file.txt    # Print specific columns
sort file.txt                # Sort content
wc -l file.txt              # Count lines
```

---

### Path 2: Git & GitHub (Week 3-4)

**Day 1: Git Basics**
```bash
# Initialize & clone
git init                     # Initialize local repo
git clone <url>              # Clone remote repo

# Basic workflow
git status                   # Check status
git add file.txt             # Stage file
git commit -m "Add file"     # Commit changes
git push origin main         # Push to GitHub
git pull origin main         # Pull from GitHub
```

**Day 2: Branching**
```bash
git branch                   # List branches
git branch feature/new       # Create new branch
git checkout feature/new     # Switch branch
git checkout -b feature/new  # Create & switch
git merge feature/new        # Merge into main
git branch -d feature/new    # Delete branch
```

**Day 3: Conflict Resolution**
```bash
# When merge conflict occurs
git status                   # See conflicted files
# Edit file manually
git add file.txt
git commit -m "Resolve conflict"
git push origin main
```

---

### Path 3: AWS Basics (Week 5)

**EC2 Instance Launch**
1. Log in to AWS Management Console
2. Navigate to EC2 → Instances
3. Click "Launch Instance"
4. Select Ubuntu 20.04 LTS
5. Choose t2.micro (free tier)
6. Configure security groups (SSH port 22)
7. Create key pair (.pem file)
8. Review & launch

**Connect via SSH**
```bash
chmod 400 my-key.pem
ssh -i my-key.pem ubuntu@<your-ec2-ip>
```

---

## 📊 Expected Output

### Linux Command Outputs
```bash
$ pwd
/home/shruti/projects

$ ls -la
drwxr-xr-x  5 shruti shruti 4096 Mar 30 10:00 .
-rw-r--r--  1 shruti shruti  1024 Mar 30 09:45 README.md
-rwxr-xr-x  1 shruti shruti  512 Mar 30 09:30 script.sh

$ whoami
shruti

$ date
Sun Mar 30 10:15:42 UTC 2026
```

### Git Workflow Output
```bash
$ git status
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean

$ git log --oneline
3a2f5e1 Add Linux tutorials
2b1c4d2 Initial commit
1a9e8f3 Add README
```

---

## 💡 Real-World Scenarios

### Scenario 1: Backup Script
**Goal**: Auto-backup files daily

```bash
#!/bin/bash
# backup-script.sh
SOURCE="/home/shruti/data"
DEST="/backup/data-$(date +%Y%m%d)"
cp -r $SOURCE $DEST
echo "Backup completed: $DEST"
```

**Run daily**:
```bash
crontab -e
# Add: 0 2 * * * /home/shruti/backup-script.sh
```

### Scenario 2: Git Workflow
**Goal**: Collaborate on project

```bash
# Create feature branch
git checkout -b feature/automation

# Make changes
echo "New feature code" >> script.py

# Commit locally
git add script.py
git commit -m "[Feature] Add automation task"

# Push to GitHub
git push origin feature/automation

# Create Pull Request on GitHub
# Request review → Merge → Delete branch
```

---

## 🔧 Troubleshooting

| Issue | Solution |
|-------|----------|
| Permission denied | Use `chmod +x script.sh` to make executable |
| Command not found | Ensure PATH is set: `echo $PATH` |
| Git authentication fails | Check SSH: `ssh -T git@github.com` |
| Port already in use | Find process: `lsof -i :8080` |
| Can't SSH to EC2 | Check security group allows port 22 |

---

## 📚 Command Cheatsheets

### Essential Linux Commands
```bash
# System Info
uname -a              # System info
df -h                 # Disk usage
free -h               # Memory usage
ps aux | grep process # Find process

# Networking
ip addr show          # IP address
ping google.com       # Test connectivity
netstat -tuln        # View open ports
curl https://api.com  # Make HTTP request

# User & Groups
sudo useradd newuser # Add user
sudo passwd newuser  # Set password
groups username      # View user groups
```

### Essential Git Commands
```bash
# Viewing History
git log                      # View commits
git diff                     # View changes
git show commit-hash        # View specific commit

# Undoing Changes
git restore file.txt        # Undo unstaged changes
git reset file.txt          # Unstage file
git revert HEAD~1           # Undo previous commit

# Advanced
git stash                   # Temporarily save changes
git cherry-pick hash        # Apply specific commit
git tag v1.0                # Create release tag
```

---

## 📝 Best Practices

✅ Commit frequently with clear messages  
✅ Use branches for new features  
✅ Test before pushing to main  
✅ Document your scripts  
✅ Use meaningful file/folder names  
✅ Keep learning logs updated  
✅ Practice on test repositories first  

---

## 🤝 Resources & Support

**Learning Platforms**:
- Linux Academy, Coursera, YouTube tutorials
- Official documentation: git-scm.com, aws.amazon.com

**Getting Help**:
- 📧 Email: [shrutiraut0706@gmail.com](mailto:shrutiraut0706@gmail.com)
- 🐙 GitHub Issues: Report problems here

---

## 📄 License

MIT License - Free to use and modify

---

*Created: March 2026 | Last Updated: March 30, 2026*
*DevOps learning journey: From Windows to Linux to Cloud*
