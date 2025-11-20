# Deployment Checklist

Follow these steps to deploy The Powder Toy WASM.

## ✅ Pre-Deployment

- [ ] Read `QUICKSTART.md`
- [ ] Install Emscripten SDK (see QUICKSTART.md)
- [ ] Install build tools: `pip install meson ninja`
- [ ] Run build: `bash build-wasm.sh`
- [ ] Test locally: `cd web-dist && python -m http.server 8000`
- [ ] Verify app loads and works in browser

## ✅ Choose Deployment Platform

### Option A: Netlify (Recommended)

- [ ] Create Netlify account (https://app.netlify.com)
- [ ] Install Netlify CLI: `npm install -g netlify-cli`
- [ ] Run: `netlify deploy --prod --dir web-dist`
- [ ] Note your deployment URL
- [ ] Test the live URL

**OR for automatic deploys:**
- [ ] Push code to GitHub
- [ ] Connect repo to Netlify
- [ ] Netlify auto-builds on push

### Option B: Vercel

- [ ] Create Vercel account (https://vercel.com)
- [ ] Install Vercel CLI: `npm install -g vercel`
- [ ] Run: `vercel --prod`
- [ ] Note your deployment URL
- [ ] Test the live URL

**OR for automatic deploys:**
- [ ] Push code to GitHub
- [ ] Connect repo to Vercel
- [ ] Vercel auto-builds on push

### Option C: GitHub Pages

- [ ] Push code to GitHub
- [ ] Go to repo Settings → Pages
- [ ] Select `gh-pages` branch as source
- [ ] GitHub Actions will auto-build and deploy
- [ ] Access at: `https://username.github.io/repo-name`

### Option D: Docker

- [ ] Install Docker (https://www.docker.com/products/docker-desktop)
- [ ] Build: `docker build -t powder-toy .`
- [ ] Run: `docker run -p 80:80 powder-toy`
- [ ] Access at: `http://localhost`

### Option E: Manual Upload

- [ ] Build locally: `bash build-wasm.sh`
- [ ] Upload `web-dist/` contents to your host
- [ ] Configure web server to serve `index.html` for all routes
- [ ] Test the live URL

## ✅ Post-Deployment

- [ ] Access your live URL
- [ ] Verify page loads
- [ ] Test basic functionality
- [ ] Check browser console (F12) for errors
- [ ] Test on mobile device
- [ ] Verify WASM file loads (Network tab in DevTools)

## ✅ Optional: Setup CI/CD

- [ ] Push code to GitHub
- [ ] GitHub Actions workflow is already configured
- [ ] Verify Actions tab shows successful builds
- [ ] Future pushes will auto-deploy

## ✅ Optional: Custom Domain

### Netlify
- [ ] Go to Site Settings → Domain Management
- [ ] Add custom domain
- [ ] Follow DNS instructions

### Vercel
- [ ] Go to Project Settings → Domains
- [ ] Add custom domain
- [ ] Follow DNS instructions

### GitHub Pages
- [ ] Go to repo Settings → Pages
- [ ] Add custom domain
- [ ] Update DNS records

## ✅ Optional: Performance Optimization

- [ ] Enable GZIP compression (most hosts do this automatically)
- [ ] Verify cache headers are set (check Network tab)
- [ ] Test page load speed (https://pagespeed.web.dev)
- [ ] Monitor performance metrics

## ✅ Optional: Analytics

Add to `index.html` before `</body>`:

```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_ID');
</script>
```

Replace `GA_ID` with your Google Analytics ID.

## ✅ Optional: Custom Branding

Edit `index.html`:
- [ ] Change title
- [ ] Update meta description
- [ ] Modify logo/emoji
- [ ] Customize colors
- [ ] Add custom links

## 🎉 Done!

Your Powder Toy WASM app is now live! 

### Share Your Deployment

- [ ] Share URL with friends
- [ ] Post on social media
- [ ] Add to portfolio
- [ ] Submit to Awesome lists

### Keep It Updated

- [ ] Monitor GitHub for updates
- [ ] Pull latest changes
- [ ] Rebuild: `bash build-wasm.sh`
- [ ] Redeploy

## 📞 Support

If you encounter issues:

1. Check browser console (F12)
2. Read DEPLOY.md for troubleshooting
3. Visit https://powdertoy.co.uk/
4. Check GitHub issues

## 📋 Deployment Summary

| Step | Time | Status |
|------|------|--------|
| Install tools | 5-10 min | ⏳ |
| Build WASM | 10-20 min | ⏳ |
| Test locally | 2 min | ⏳ |
| Deploy | 1-5 min | ⏳ |
| **Total** | **20-40 min** | ⏳ |

---

**You're all set! 🚀**
