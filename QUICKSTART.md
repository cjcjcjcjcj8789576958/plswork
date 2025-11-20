# Quick Start - Deploy The Powder Toy WASM

## 1. Install Emscripten (One-time)

```bash
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk
./emsdk install 3.1.72
./emsdk activate 3.1.72
source ./emsdk_env.sh  # or emsdk_env.bat on Windows
cd ..
```

## 2. Install Build Tools (One-time)

```bash
pip install meson ninja
```

## 3. Build

```bash
bash build-wasm.sh
```

Output goes to `web-dist/` directory.

## 4. Test Locally

```bash
cd web-dist
python -m http.server 8000
# Open http://localhost:8000
```

## 5. Deploy

### To Netlify (Recommended)

```bash
npm install -g netlify-cli
netlify deploy --prod --dir web-dist
```

### To Vercel

```bash
npm install -g vercel
vercel --prod
```

### To GitHub Pages

Push to GitHub and set up Actions (see DEPLOY.md).

## Files Created

- **index.html** - Modern web interface with loading screen
- **build-wasm.sh** - Build script
- **netlify.toml** - Netlify configuration
- **vercel.json** - Vercel configuration
- **.github/workflows/deploy-wasm.yml** - GitHub Actions workflow

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `emcc not found` | Run `source emsdk/emsdk_env.sh` |
| `meson not found` | Run `pip install meson ninja` |
| Out of memory | Run `export NODE_OPTIONS="--max-old-space-size=4096"` |
| Blank screen | Check browser console (F12) for errors |

## Next Steps

1. Read `DEPLOY.md` for detailed deployment options
2. Customize `index.html` if desired
3. Push to GitHub for automatic CI/CD
4. Deploy to Netlify/Vercel/GitHub Pages

That's it! 🚀
