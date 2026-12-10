# Mahaa Digital IT: Cloudflare Pages Deploy Guide
# মাহা ডিজিটাল আইটি: ক্লাউডফ্লেয়ার ডেপ্লয় গাইড

এই প্রজেক্ট একটি সম্পূর্ণ স্ট্যাটিক ওয়েবসাইট (সার্ভার বা ডেটাবেস লাগে না)। GitHub এ আপলোড করে Cloudflare Pages এ ডেপ্লয় করা যায়।
This is a fully static website (no server or database). Push it to GitHub and deploy with Cloudflare Pages.

## ভেতরে কী আছে / What is inside

| পথ / Path | কাজ / Purpose |
|---|---|
| `site/` | ওয়েবসাইটের সব পেজ (১০৯টি আলাদা URL), `assets/` (CSS, JS, ছবি), `sitemap.xml`, `robots.txt`, `llms.txt`, `404.html`, `_headers`, `_redirects` |
| `scripts/build.js` | `site/` কে `dist/` এ কপি করে আর ডোমেইন বসায় |
| `package.json` | `npm run build` কমান্ড |

পেজ লিস্ট: হোম, সার্ভিস (এবং ২২টি সার্ভিস পেজ), পোর্টফোলিও, রেজাল্ট, রিয়েল এস্টেট (৯টি পেজ: `/real-estate/...`), ক্লায়েন্ট (৪৯টি পেজ: `/clients/...`), প্রতিটি রেজাল্টের পেজ (১০টি: `/results/...`), আমাদের সংখ্যা (৫টি ডিটেইল পেজ: `/numbers/...`), আমাদের সম্পর্কে, ৪ জনের টিম প্রোফাইল, প্রসেস, ব্লগ, যোগাযোগ, শর্তাবলী।

## ধাপ ১: আপনার `Mahaa` GitHub রিপোতে আপলোড / Step 1: Push to your `Mahaa` repo

**এক কমান্ডে (সবচেয়ে সহজ):** ZIP আনজিপ করে সেই ফোল্ডারে টার্মিনাল (Windows এ Git Bash) খুলুন, তারপর:
```bash
bash push-to-github.sh https://github.com/YOUR-USERNAME/Mahaa.git
```
স্ক্রিপ্ট রিপো ক্লোন করে, পুরোনো ফাইল সরিয়ে নতুন ভার্সন বসায়, commit করে এবং push করে। GitHub লগইন চাইলে আপনার নিজের অ্যাকাউন্টে লগইন করুন।

**অথবা হাতে হাতে:**
```bash
git clone https://github.com/YOUR-USERNAME/Mahaa.git
cd Mahaa
# ZIP আনজিপ করে ভেতরের সব ফাইল ও ফোল্ডার (site, scripts, package.json, README.md ...) এই ফোল্ডারে কপি করুন
git add -A
git commit -m "Mahaa Digital IT: full website"
git push origin main
```
ব্রাঞ্চের নাম `main` না হলে `git branch --show-current` দিয়ে নাম দেখে সেটা লিখুন (যেমন `master`)। রিপো আগে থেকে ফাঁকা না হলে পুরোনো ফাইলের উপর নতুন ফাইল বসিয়ে দিন।

**ওয়েব থেকে:** github.com/YOUR-USERNAME/Mahaa, "Add file", "Upload files" এ আনজিপ করা সব ফাইল ও ফোল্ডার টেনে এনে "Commit changes" চাপুন।

> নিরাপত্তা: GitHub পাসওয়ার্ড বা টোকেন কারও সাথে (চ্যাটেও) শেয়ার করবেন না। push সবসময় নিজের অ্যাকাউন্ট থেকে করুন।

## ধাপ ২: Cloudflare Pages এ ডেপ্লয় / Step 2: Deploy on Cloudflare Pages

1. dash.cloudflare.com, "Workers & Pages", "Create", "Pages", "Connect to Git"।
2. GitHub অ্যাকাউন্ট কানেক্ট করে `Mahaa` Repository সিলেক্ট করুন।
3. Build settings এ এভাবে দিন:
   - **Framework preset:** None
   - **Build command:** `npm run build`
   - **Build output directory:** `dist`
4. "Environment variables" এ যোগ করুন (গুরুত্বপূর্ণ, SEO ও সাইটম্যাপের জন্য):
   - `SITE_URL` = `https://আপনার-ডোমেইন.com` (ডোমেইন না থাকলে প্রথমে `https://প্রজেক্টের-নাম.pages.dev`)
   - `NODE_VERSION` = `20`
5. "Save and Deploy" চাপুন। ১-২ মিনিটে সাইট লাইভ হবে।

## ধাপ ৩: নিজের ডোমেইন / Step 3: Custom domain

Pages প্রজেক্টে "Custom domains", "Set up a custom domain" এ ডোমেইন দিন। ডোমেইন Cloudflare এ থাকলে স্বয়ংক্রিয় সেটআপ হয়। এরপর `SITE_URL` পরিবর্তন করে আসল ডোমেইন দিন এবং "Retry deployment" দিন, তাহলে canonical, Open Graph ও সাইটম্যাপের সব লিংক আপডেট হবে।

## ধাপ ৪: Google Search Console / Step 4

1. search.google.com/search-console এ ডোমেইন যোগ করে ভেরিফাই করুন।
2. "Sitemaps" এ `sitemap.xml` লিখে সাবমিট করুন (পুরো লিংক: `https://আপনার-ডোমেইন.com/sitemap.xml`)।
3. Bing Webmaster Tools এও একই সাইটম্যাপ দিন।

## পরিবর্তন করতে চাইলে / Updating the site

`site/` ফোল্ডারের ফাইল বদলে GitHub এ push করলেই Cloudflare নিজে থেকে নতুন ভার্সন ডেপ্লয় করে। বড় পরিবর্তনের (ডিজাইন, কনটেন্ট) জন্য নতুন ZIP বানিয়ে নিন।

## ভেতরের ব্যবস্থা / How it works

- প্রতিটি পেজের নিজস্ব URL আছে (যেমন `/services/fb-ads/`, `/numbers/roas/`), এবং HTML এর ভেতরে আগে থেকে লেখা কনটেন্ট আছে, তাই গুগল ও এআই বট JavaScript ছাড়াই পড়তে পারে।
- CSS, JS ও ছবি `assets/` এ আলাদা, নামের সাথে হ্যাশ আছে। `_headers` ফাইল এগুলো ১ বছরের জন্য ক্যাশ করে, তাই দ্বিতীয়বার সাইট প্রায় তাৎক্ষণিক লোড হয়।
- `robots.txt` এ Google, Bing ও ChatGPT, Claude, Perplexity সহ এআই ক্রলারদের অনুমতি দেওয়া আছে। `llms.txt` এ এআই এর জন্য এজেন্সির সারাংশ আছে।
- `404.html` ভুল লিংকের জন্য, `_redirects` এ `/privacy` কে `/terms/` এ পাঠানো আছে।

## সমস্যা হলে / Troubleshooting

- **Build ব্যর্থ হলে:** Environment variable এ `NODE_VERSION=20` আছে কিনা দেখুন।
- **সাইটম্যাপে `YOUR-DOMAIN.com` দেখালে:** `SITE_URL` সেট করে আবার ডেপ্লয় করুন।
- **পুরোনো ভার্সন দেখালে:** ব্রাউজারে Ctrl+Shift+R চাপুন, নতুন ফাইলের নাম বদলায় তাই সমস্যা হওয়ার কথা নয়।

## সিকিউরিটি ও রিস্ক ম্যানেজমেন্ট চেকলিস্ট / Security checklist

**সাইটে আগে থেকেই আছে:** কড়া `Content-Security-Policy`, HSTS, `X-Frame-Options: DENY`, `nosniff`, `Referrer-Policy`, `Permissions-Policy`, নিজস্ব হোস্ট করা ফন্ট (তৃতীয় পক্ষের কোনো রিকোয়েস্ট নেই), `/.well-known/security.txt`।

**Cloudflare এ চালু করুন (ড্যাশবোর্ড):**
1. SSL/TLS, "Full (strict)", "Always Use HTTPS", "Automatic HTTPS Rewrites", HSTS চালু।
2. Security, "Bot Fight Mode" চালু; "Security Level" Medium বা High।
3. Security, WAF, "Managed rules" চালু রাখুন।
4. Notifications, "Add": DDoS attack, Pages deployment failure, Certificate expiry, Security Events, Origin/Health alerts, ইমেইল সতর্কবার্তা চালু।
5. Domains, DNSSEC চালু করুন।
6. Analytics, "Web Analytics" চালু করে ট্রাফিকের অস্বাভাবিক বৃদ্ধি নজরে রাখুন।
7. Cloudflare অ্যাকাউন্টে 2FA (দ্বিস্তর যাচাইকরণ) চালু করুন।

**GitHub এ চালু করুন (Repository, Settings):**
1. নিজের অ্যাকাউন্টে 2FA চালু করুন।
2. "Code security", Dependabot alerts, Secret scanning ও Push protection চালু করুন।
3. Branches, `main` ব্রাঞ্চে "Require a pull request before merging" বা অন্তত Force push বন্ধ রাখুন।
4. API টোকেন বা পাসওয়ার্ড কখনো ফাইলে লিখবেন না।

**AI ও বটের জন্য:** `robots.txt`, `sitemap.xml`, `llms.txt` (সংক্ষিপ্ত) ও `llms-full.txt` (সম্পূর্ণ লেখা) প্রতিটি পেজ ও তথ্যসহ তৈরি আছে। প্রতিটি পেজের HTML এ আগে থেকে কনটেন্ট, JSON-LD (সার্ভিস, দাম, টিম, FAQ) ও `<noscript>` টেক্সট আছে।
