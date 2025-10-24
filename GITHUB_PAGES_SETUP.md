# GitHub Pages Setup Guide for VibeMe Legal Pages

This guide will help you host your Privacy Policy and Terms of Use pages using GitHub Pages (free hosting from GitHub).

## What You'll Get

Your legal pages will be hosted at a URL like:
- `https://[your-username].github.io/vibeme/`

Or optionally with a custom domain:
- `https://vibeme.app/` or `https://legal.vibeme.app/`

## Step 1: Create a GitHub Repository

1. Go to [GitHub](https://github.com) and sign in (or create an account)
2. Click the "+" icon in the top right → "New repository"
3. Repository settings:
   - **Name**: `vibeme` (or any name you prefer)
   - **Description**: "VibeMe iOS App - Legal Pages"
   - **Visibility**: Public (required for free GitHub Pages)
   - **Initialize**: You can leave unchecked since we have files already
4. Click "Create repository"

## Step 2: Initialize Git and Push Your Code

Open Terminal and run these commands:

```bash
# Navigate to your project
cd /Users/nathandouziech/Desktop/vibeme

# Initialize git repository
git init

# Add all files
git add .

# Create first commit
git commit -m "Initial commit: Add VibeMe legal pages"

# Add your GitHub repository as remote (replace YOUR-USERNAME and REPO-NAME)
git remote add origin https://github.com/YOUR-USERNAME/vibeme.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 3: Enable GitHub Pages

1. Go to your repository on GitHub: `https://github.com/YOUR-USERNAME/vibeme`
2. Click on "Settings" (top menu)
3. Click on "Pages" in the left sidebar
4. Under "Source":
   - Select "Deploy from a branch"
   - Branch: Select "main"
   - Folder: Select "/docs"
   - Click "Save"
5. Wait 1-2 minutes for deployment

## Step 4: Access Your Pages

After deployment, your pages will be available at:
- **Main page**: `https://YOUR-USERNAME.github.io/vibeme/`
- **Privacy Policy**: `https://YOUR-USERNAME.github.io/vibeme/privacy.html`
- **Terms of Use**: `https://YOUR-USERNAME.github.io/vibeme/terms.html`

## Step 5 (Optional): Set Up Custom Domain

If you own a domain (e.g., `vibeme.app`):

### A. Configure DNS Settings

In your domain registrar (GoDaddy, Namecheap, etc.), add these DNS records:

**For apex domain (vibeme.app):**
```
Type: A
Name: @
Value: 185.199.108.153

Type: A
Name: @
Value: 185.199.109.153

Type: A
Name: @
Value: 185.199.110.153

Type: A
Name: @
Value: 185.199.111.153
```

**For subdomain (www.vibeme.app or legal.vibeme.app):**
```
Type: CNAME
Name: www (or legal)
Value: YOUR-USERNAME.github.io
```

### B. Add Custom Domain in GitHub

1. In your repository settings → Pages
2. Under "Custom domain", enter your domain: `vibeme.app`
3. Click "Save"
4. Wait for DNS check to complete (can take a few minutes to 24 hours)
5. Enable "Enforce HTTPS" once DNS check passes

### C. Create CNAME File

Create a file named `CNAME` in the `/docs` folder:

```bash
echo "vibeme.app" > /Users/nathandouziech/Desktop/vibeme/docs/CNAME
git add docs/CNAME
git commit -m "Add custom domain"
git push
```

## Alternative: Netlify (Even Easier!)

If you prefer an alternative to GitHub Pages, [Netlify](https://netlify.com) is excellent:

1. Sign up at netlify.com (free)
2. Drag and drop your `/docs` folder onto Netlify
3. Get instant URL: `https://[random-name].netlify.app`
4. Easy custom domain setup with automatic HTTPS

## URLs to Use in Your App

Once hosted, update your iOS app to reference these URLs:

**Privacy Policy URL:**
```
https://YOUR-USERNAME.github.io/vibeme/privacy.html
```

**Terms of Use URL:**
```
https://YOUR-USERNAME.github.io/vibeme/terms.html
```

These URLs go into:
1. App Store Connect → App Information → Privacy Policy URL
2. Your app's Settings screen (if you add a link)
3. App Store description (optional)

## Updating the Pages

To update the legal pages in the future:

```bash
# Make your changes to files in /docs folder
# Then commit and push:

git add .
git commit -m "Update privacy policy"
git push
```

Changes will be live within 1-2 minutes.

## Need Help?

If you run into issues:
1. GitHub Pages Documentation: https://docs.github.com/pages
2. Check GitHub Pages status: Your repo → Settings → Pages
3. View deployment logs: Your repo → Actions tab

## Summary

Your legal pages are ready to go! They feature:
- Beautiful, responsive design matching VibeMe's brand
- Emphasis on **zero data collection** (major selling point!)
- Mobile-friendly
- Professional and compliant with App Store requirements

Just follow the steps above to get them online!
