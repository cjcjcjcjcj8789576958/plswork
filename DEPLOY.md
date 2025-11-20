# The Powder Toy - WebAssembly Deployment Guide

This guide explains how to build and deploy The Powder Toy as a WebAssembly application.

## Quick Start

### Prerequisites
- Emscripten SDK 3.1.72+
- Meson build system
- Ninja build tool
- Python 3

### Install Emscripten

```bash
# Clone the Emscripten SDK
git clone https://github.com/emscripten-core/emsdk.git
cd emsdk

# Install and activate
./emsdk install 3.1.72
./emsdk activate 3.1.72

# Activate for current shell
source ./emsdk_env.sh  # On Windows: emsdk_env.bat

cd ..
```

### Install Build Tools

```bash
pip install meson ninja
```

## Building

### Build WASM

```bash
bash build-wasm.sh
```

This creates:
- `web-dist/powder.js` - JavaScript runtime
- `web-dist/powder.wasm` - WebAssembly binary
- `web-dist/index.html` - Web interface

### Local Testing

```bash
# After building, serve locally
cd web-dist
python -m http.server 8000

# Open http://localhost:8000 in your browser
```

## Deployment Options

### Option 1: Netlify (Recommended)

**Easiest option with automatic builds**

1. Push your code to GitHub
2. Connect to Netlify: https://app.netlify.com/start
3. Select your repository
4. Build command is already configured in `netlify.toml`
5. Deploy!

**Manual Deploy:**
```bash
npm install -g netlify-cli
netlify deploy --prod --dir web-dist
```

### Option 2: Vercel

1. Push your code to GitHub
2. Import project: https://vercel.com/new
3. Select your repository
4. Build settings are in `vercel.json`
5. Deploy!

**Manual Deploy:**
```bash
npm install -g vercel
vercel --prod
```

### Option 3: GitHub Pages

1. Enable GitHub Pages in repository settings
2. Set source to `gh-pages` branch
3. Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [ main ]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Emscripten
        run: |
          git clone https://github.com/emscripten-core/emsdk.git --branch 3.1.72
          cd emsdk
          ./emsdk install latest
          ./emsdk activate latest
          source ./emsdk_env.sh
          cd ..
      
      - name: Install dependencies
        run: pip install meson ninja
      
      - name: Build
        run: bash build-wasm.sh && cp index.html web-dist/
      
      - name: Deploy
        uses: peaceiris/actions-gh-pages@v3
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./web-dist
```

### Option 4: Docker + Any Host

Create `Dockerfile`:

```dockerfile
FROM emscripten/emsdk:3.1.72

WORKDIR /app
COPY . .

RUN apt-get update && apt-get install -y python3-pip
RUN pip install meson ninja

RUN bash build-wasm.sh
RUN cp index.html web-dist/

FROM nginx:alpine
COPY --from=0 /app/web-dist /usr/share/nginx/html
EXPOSE 80
```

Build and run:
```bash
docker build -t powder-toy .
docker run -p 80:80 powder-toy
```

### Option 5: Static File Host

Any static file host works (AWS S3, Cloudflare Pages, etc.):

1. Build locally: `bash build-wasm.sh`
2. Upload `web-dist/` contents to your host
3. Configure to serve `index.html` for all routes

## Performance Optimization

### Build for Production

```bash
# Modify build-wasm.sh to use release build
meson setup build \
    --cross-file=.github/emscripten-ghactions.ini \
    -Dbuildtype=release \  # Changed from debugoptimized
    ...
```

### Enable Compression

Most hosts automatically gzip `.js` and `.wasm` files. The WASM binary compresses very well (typically 40-50% of original size).

### Cache Headers

The deployment configs include optimal cache headers:
- `.wasm` - 1 year (immutable)
- `.js` - 1 hour
- `.html` - 1 hour

## Troubleshooting

### Build Fails: "emcc not found"
```bash
# Ensure Emscripten is activated
source emsdk/emsdk_env.sh
```

### Build Fails: "meson not found"
```bash
pip install meson ninja
```

### Build Fails: Out of Memory
```bash
# Increase Node.js memory
export NODE_OPTIONS="--max-old-space-size=4096"
bash build-wasm.sh
```

### WASM File Too Large
- Use release build (smaller than debug)
- Enable LTO in meson: `-Dlto=true`
- The WASM file is typically 20-30 MB (compresses to 5-10 MB)

### Browser Shows "WebAssembly not supported"
- The app requires a modern browser with WASM support
- Chrome 57+, Firefox 52+, Safari 11+, Edge 79+
- Mobile browsers generally support WASM

### Blank Screen After Loading
1. Open browser console (F12)
2. Check for errors
3. Verify `.wasm` and `.js` files are loading (Network tab)
4. Check CORS headers if hosted on different domain

## File Structure

```
.
├── index.html              # Web interface
├── build-wasm.sh          # Build script
├── netlify.toml           # Netlify config
├── vercel.json            # Vercel config
├── DEPLOY.md              # This file
├── src/                   # Source code
├── build/                 # Build output (temporary)
└── web-dist/              # Deployment files
    ├── index.html
    ├── powder.js
    └── powder.wasm
```

## Support

- Official Site: https://powdertoy.co.uk/
- Wiki: https://powdertoy.co.uk/Wiki/W/Main_Page.html
- GitHub: https://github.com/The-Powder-Toy/The-Powder-Toy
- Forum: https://powdertoy.co.uk/Discussions/

## License

The Powder Toy is distributed under the GNU General Public License v3.0
See LICENSE file for details.
