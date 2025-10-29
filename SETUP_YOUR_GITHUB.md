# How to Publish This to Your GitHub

## Prerequisites
- GitHub account
- Git installed on your computer
- Your GitHub username

## Step-by-Step Instructions

### 1. Update Package Information

**Edit `package.json`** and replace these placeholders:
- Replace `YOUR_GITHUB_USERNAME` with your actual GitHub username (4 occurrences)
- Replace `YOUR_NAME` with your name

Example using find and replace:
```bash
# In the plugin-master directory:
sed -i '' 's/YOUR_GITHUB_USERNAME/kats1123/g' package.json
sed -i '' 's/YOUR_NAME/Jonathan Kats/g' package.json
```

Or manually edit the file and change:
- Line 9: `url: "git://github.com/YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530.git"`
- Line 18: `url: "https://github.com/YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530/issues"`
- Line 106: `homepage: "https://github.com/YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530"`
- Line 107: `author: "YOUR_NAME (based on homebridge-eufy-security)"`

### 2. Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `homebridge-eufy-security-t8530`
3. Description: `Homebridge Eufy Security plugin with T8530 camera support`
4. Choose Public or Private
5. **DO NOT** check "Initialize with README"
6. Click **Create repository**

### 3. Initialize Git and Push

Open Terminal and run these commands:

```bash
# Navigate to the plugin directory
cd /Users/jonathankats/Downloads/plugin-master

# Check if git is already initialized
git status

# If you see "not a git repository", initialize it:
git init

# If git is already initialized, remove the old remote:
git remote remove origin

# Add your new GitHub repository as the remote
# Replace YOUR_GITHUB_USERNAME with your actual username
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530.git

# Stage all your changes
git add .

# Commit the changes
git commit -m "Add T8530 camera support

- Fixed T8530 (device type 55) not being recognized as camera
- Updated device image mapping for T8530
- Modified platform to register T8530 as camera accessory
- Updated config UI to show camera options for T8530
- Added documentation for T8530 fix"

# Push to GitHub (first time)
git branch -M main
git push -u origin main
```

### 4. Verify on GitHub

1. Go to `https://github.com/YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530`
2. You should see all your files
3. The README and documentation should be visible

### 5. Optional: Create a Release

On GitHub:
1. Go to your repository
2. Click **Releases** → **Create a new release**
3. Tag: `v4.3.8`
4. Title: `T8530 Camera Support`
5. Description:
   ```
   ## What's New
   - Added camera support for Eufy T8530 (Smart Lock with Video Doorbell)
   - T8530 devices now properly recognized as cameras
   - Camera configuration options now available in plugin settings
   - Video streaming enabled for T8530
   
   ## Fixed Issues
   - T8530 not showing camera feed
   - Camera settings not appearing in config UI
   
   ## Based On
   Fork of homebridge-eufy-security v4.3.7
   ```
6. Click **Publish release**

## Installing Your Version

### For Your Own Use:
```bash
npm install -g github:YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530
```

### For Others:
Share this command:
```bash
npm install -g github:YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530
```

Or if you publish to npm:
```bash
npm install -g homebridge-eufy-security-t8530
```

## Keeping Attribution

This fork maintains the Apache-2.0 license from the original project. The `package.json` includes attribution to the original `homebridge-eufy-security` project and maintainers. Please keep this attribution as required by the license.

## Sharing Your Work

Once published, you can:
1. Share the GitHub link with other T8530 users
2. Comment on the original issue thread with a link to your fork
3. Consider submitting a pull request to the original project

## Troubleshooting

### If you get "permission denied"
Make sure you're authenticated with GitHub:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### If push is rejected
You may need to use a Personal Access Token:
1. Go to GitHub Settings → Developer settings → Personal access tokens
2. Generate new token with `repo` scope
3. Use the token as your password when pushing

Or use SSH:
```bash
git remote set-url origin git@github.com:YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530.git
```

