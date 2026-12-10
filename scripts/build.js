// Copies /site to /dist and replaces the placeholder domain with your real site URL.
const fs=require('fs'),path=require('path');
const SRC=path.join(__dirname,'..','site'),OUT=path.join(__dirname,'..','dist');
const PH='https://YOUR-DOMAIN.com';
const url=(process.env.SITE_URL||process.env.CF_PAGES_URL||'').replace(/\/+$/,'');
fs.rmSync(OUT,{recursive:true,force:true});
(function copy(a,b){fs.mkdirSync(b,{recursive:true});for(const f of fs.readdirSync(a)){const s=path.join(a,f),d=path.join(b,f);if(fs.statSync(s).isDirectory())copy(s,d);else if(url&&/\.(html|xml|txt)$/.test(f))fs.writeFileSync(d,fs.readFileSync(s,'utf8').split(PH).join(url));else fs.copyFileSync(s,d)}})(SRC,OUT);
console.log('Built dist/ '+(url?'with site URL '+url:'(SITE_URL not set: placeholder domain kept)'));
