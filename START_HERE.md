# 🚀 START HERE - The Powder Toy WASM Deployment

Welcome! Your Powder Toy project is now ready for WebAssembly deployment.

## 📦 What You Got

A complete, production-ready WebAssembly setup with:

```
✅ Modern web interface (index.html)
✅ Automated build script (build-wasm.sh)
✅ Netlify deployment config
✅ Vercel deployment config
✅ GitHub Actions CI/CD
✅ Docker containerization
✅ Comprehensive documentation
```

## ⚡ 5-Minute Quick Start

### Step 1: Install (One-time)

```bash
# Install Emscripten
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk
./emsdk install 3.1.72
./emsdk activate 3.1.72
source ./emsdk_env.sh
cd ..

# Install build tools
pip install meson ninja
```

### Step 2: Build

```bash
bash build-wasm.sh
```

### Step 3: Deploy

Choose one:

**Netlify:**
```bash
npm install -g netlify-cli
netlify deploy --prod --dir web-dist
```

**Vercel:**
```bash
npm install -g vercel
vercel --prod
```

**Docker:**
```bash
docker-compose up --build
```

**GitHub Pages:**
Just push to GitHub!

Done! 🎉

## 📚 Documentation Files

Read these in order:

1. **QUICKSTART.md** ← Start here for quick deployment
2. **DEPLOY.md** ← Detailed deployment options
3. **DEPLOYMENT_CHECKLIST.md** ← Step-by-step checklist
4. **README_WASM.md** ← Overview of everything
5. **WASM_SETUP_COMPLETE.md** ← Technical details

## 🎯 Choose Your Path

### Path 1: Deploy to Netlify (Easiest)
1. Read: QUICKSTART.md
2. Run: `netlify deploy --prod --dir web-dist`
3. Done!

### Path 2: Deploy to Vercel
1. Read: QUICKSTART.md
2. Run: `vercel --prod`
3. Done!

### Path 3: Deploy to GitHub Pages (Most Automated)
1. Push to GitHub
2. GitHub Actions auto-builds
3. Auto-deploys to GitHub Pages
4. Done!

### Path 4: Deploy with Docker
1. Read: DEPLOY.md (Docker section)
2. Run: `docker-compose up --build`
3. Done!

### Path 5: Deploy Anywhere Else
1. Read: DEPLOY.md
2. Upload `web-dist/` contents
3. Done!

## 🔍 File Reference

| File | Purpose |
|------|---------|
| `index.html` | Web interface (modern, responsive) |
| `build-wasm.sh` | Build script (automated compilation) |
| `netlify.toml` | Netlify config (auto-deploy) |
| `vercel.json` | Vercel config (auto-deploy) |
| `.github/workflows/deploy-wasm.yml` | GitHub Actions (auto-build & deploy) |
| `Dockerfile` | Docker image definition |
| `docker-compose.yml` | Docker Compose config |
| `package.json` | Node.js dependencies |
| `QUICKSTART.md` | 5-minute guide |
| `DEPLOY.md` | Full deployment guide |
| `DEPLOYMENT_CHECKLIST.md` | Step-by-step checklist |
| `README_WASM.md` | Complete overview |
| `WASM_SETUP_COMPLETE.md` | Setup details |

## 🌐 Live Deployment URLs

After deploying, you'll get a URL like:

- **Netlify:** `https://your-site.netlify.app`
- **Vercel:** `https://your-site.vercel.app`
- **GitHub Pages:** `https://username.github.io/repo-name`
- **Docker:** `http://localhost` (or your server IP)

## ✨ Features

- 🎨 Beautiful, modern web interface
- ⚡ Near-native performance
- 📱 Mobile-friendly
- 🔄 Auto-deploy on push (with GitHub Actions)
- 🐳 Docker-ready
- 🌍 Works on all modern browsers
- 📊 Error handling & diagnostics
- 🎯 Fullscreen support
- 💾 Optimized caching

## 🔧 Troubleshooting

### "emcc not found"
```bash
source emsdk/emsdk_env.sh
```

### "meson not found"
```bash
pip install meson ninja
```

### Out of memory
```bash
export NODE_OPTIONS="--max-old-space-size=4096"
bash build-wasm.sh
```

### Blank screen
1. Press F12 to open DevTools
2. Check Console tab for errors
3. Check Network tab to verify .wasm/.js load
4. See DEPLOY.md for more troubleshooting

## 📞 Support

- Official: https://powdertoy.co.uk/
- Wiki: https://powdertoy.co.uk/Wiki/W/Main_Page.html
- GitHub: https://github.com/The-Powder-Toy/The-Powder-Toy

## 🎓 What Happens

1. **Build:** C++ code → WebAssembly
2. **Output:** `powder.js` + `powder.wasm`
3. **Deploy:** Upload to web server
4. **Run:** Browser downloads & executes WASM
5. **Result:** Full Powder Toy in browser! 🎉

## 📊 Performance

- **First load:** 5-15 seconds
- **Cached load:** <1 second
- **Runtime:** Near-native speed
- **File size:** ~25-35 MB (5-10 MB compressed)

## 🚀 Next Steps

1. **Read QUICKSTART.md** (5 minutes)
2. **Choose deployment platform** (1 minute)
3. **Deploy** (1-5 minutes)
4. **Share your URL!** 🎉

---

## Quick Command Reference

```bash
# Install (one-time)
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk && ./emsdk install 3.1.72 && ./emsdk activate 3.1.72
source ./emsdk_env.sh && cd ..
pip install meson ninja

# Build
bash build-wasm.sh

# Test locally
cd web-dist && python -m http.server 8000

# Deploy to Netlify
npm install -g netlify-cli && netlify deploy --prod --dir web-dist

# Deploy to Vercel
npm install -g vercel && vercel --prod

# Deploy with Docker
docker-compose up --build
```

---

**Ready? Read QUICKSTART.md next!** ⚡

Questions? Check DEPLOY.md or visit https://powdertoy.co.uk/
