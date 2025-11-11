# mike's resume

[MikeKutzmaResume.pdf](https://r2-public.kutz.dev/MikeKutzmaResume.pdf)

This is my resume, written in [typst](https://github.com/typst/typst).  
[just](https://github.com/casey/just) is used as the build runner.  
The compiled resume is hosted in a [Cloudflare R2](https://www.cloudflare.com/developer-platform/products/r2/) bucket

```bash
# Build this resume locally
brew install just
just full-local-build
# On a mac this will install typst, download fonts, build the document and open it
# Check build/ for compiled documents
```
