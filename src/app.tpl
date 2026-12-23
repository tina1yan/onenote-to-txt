<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; worker-src blob:; connect-src 'none'; base-uri 'none'; form-action 'none'">
<title>OneNote to TXT — Convert .one files locally</title>
<meta name="description" content="Convert desktop OneNote sections to plain text in your browser. Preview pages, export a batch to one TXT file or save a single page. No uploads or sign-in.">
<link rel="canonical" href="https://onenote-to-txt.pages.dev/">
<meta name="theme-color" content="#f8f7fc">
<style>
*{box-sizing:border-box}body{margin:0;background:#f6f6f9;color:#202233;font:15px/1.55 "Segoe UI",system-ui,sans-serif}main{max-width:960px;margin:auto;padding:32px 22px}header,.line,.buttons{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap}header{padding-bottom:22px;border-bottom:1px solid #dcdce6}header b{font-weight:650;letter-spacing:.04em;font-size:13px}header b:before{content:'T';margin-right:12px;display:inline-grid;place-content:center;width:31px;height:31px;color:white;background:#574397;border-radius:7px;font:bold 19px Georgia}header small{color:#226957}header small:before{content:'●';padding-right:6px}h1{margin:28px 0 6px;letter-spacing:-1.35px;line-height:1.2;font-size:clamp(30px,5vw,40px)}p{color:#595b6e;margin:5px 0 16px}h2{margin:0;font-size:19px;letter-spacing:-.3px}button,select{font:inherit;font-weight:600;border-radius:8px;padding:10px 16px;border:1px solid #d4d3df;background:white;color:#343149;cursor:pointer;max-width:100%}button.primary{background:#574397;color:white;border-color:#574397}button:hover{filter:brightness(.93)}button:disabled{opacity:.5;cursor:default}button:focus-visible,select:focus-visible{outline:3px solid #97a7f0}#drop{padding:25px 24px;background:#fff;border:1.5px dashed #b5aed2;border-radius:15px;text-align:center;margin:23px 0}#drop.hover{background:#ece9ff}#drop .buttons{justify-content:center}small,.tiny{font-size:13px;color:#67687c}#drop small{display:block;margin-top:13px}section{margin-top:25px}#status{color:#284953;font-weight:600;overflow-wrap:anywhere}#rows{background:#fff;border-radius:11px;margin:13px 0;overflow:hidden}.row{display:grid;grid-template-columns:minmax(150px,1fr) 110px minmax(160px,1.35fr);align-items:center;gap:14px;padding:11px 16px;border-bottom:1px solid #ebebf0;overflow-wrap:anywhere}.row:last-child{border:none}.note{color:#925611}.ok{color:#16705e}#preview{font:14px/1.65 Consolas,monospace;background:#22243a;color:#f2f3f8;padding:19px;border-radius:11px;max-height:390px;overflow:auto;white-space:pre;tab-size:4;min-height:80px}select{font-size:14px;min-width:0;flex:1;max-width:100%;text-overflow:ellipsis}.secondary{font-size:13px;padding:8px 12px}.lite{border:none;background:none;color:#574397;padding:4px;font-size:13px}footer{margin-top:32px;padding-top:18px;border-top:1px solid #dddde7}details{font-size:13px;color:#565969}summary{cursor:pointer}progress{width:100%;accent-color:#574397}#lictext{white-space:pre-wrap;max-height:230px;overflow:auto}#hint{margin:0 0 12px}.guide{padding:0 2px}.guide b{color:#25273a}.guide p{font-size:14px;margin:6px 0}[hidden]{display:none!important}@media(max-width:590px){main{padding:18px 15px}#drop{padding:20px 12px}.row{grid-template-columns:1fr auto;gap:4px}.row span:last-child{grid-column:1/-1}.line select{flex-basis:100%}button{font-size:14px}}
body{background:#f8f7fc;color:#211b36}
main{max-width:908px;padding-top:24px}
a{color:#51378f;font-weight:600;text-underline-offset:4px}
header b:before{display:none}header b,header a,.foot,.secure{display:flex;align-items:center;gap:9px}
header b{letter-spacing:-.35px;font-size:17px}
header a{font-size:14px;text-decoration:none}a:hover{text-decoration:underline}
h1{font-size:clamp(34px,6vw,54px);letter-spacing:-.055em;margin:38px 0 10px;font-weight:700}
h1 span{color:#6544ba}.intro{font-size:17px;max-width:660px}
#drop{padding:30px 15px 24px;border:1.5px dashed #aba0cf;border-radius:18px;margin:26px 0 15px}
#drop .art{display:block;margin:0 auto 15px}
#drop h2{margin-bottom:18px;font-size:21px;letter-spacing:-.6px}
button{border-radius:10px}button.primary{background:#603fba;border-color:#603fba}
.secure{justify-content:center;color:#246651;font-weight:550;font-size:14px;margin:0 0 23px}
.guide{border-top:1px solid #dfdde9;padding:17px 0 0;margin-top:28px}
.guide p{margin:9px 0}.guide b{color:#302545}
footer{margin-top:24px}.foot{justify-content:space-between;font-size:14px}
details{flex:1;min-width:0;overflow-wrap:anywhere}details[open]{min-width:100%}
.foot{flex-wrap:wrap}.foot a{font-size:13px}.foot summary{font-weight:600}
@media(max-width:590px){main{padding:18px 16px}header b{font-size:15px}header a{font-size:13px}header{gap:6px;padding-bottom:16px}h1{margin:26px 0 10px}.intro{font-size:15px}#drop{padding:22px 12px}#drop .buttons{gap:9px}#drop button{padding:11px 12px}.secure{font-size:13px}.secure svg{flex-shrink:0}.foot{align-items:flex-start}}
@media(max-width:390px){#drop button{width:100%}header a svg{display:none}.foot{flex-direction:column}header b{font-size:14px}}
</style></head><body><main>
<header><b><svg aria-hidden="true" width="30" height="32" viewBox="0 0 30 32"><rect x="3" y="1" width="26" height="30" rx="6" fill="#6241b6"/><path d="M12 10h10M12 15h10M12 20h6M1 9h5M1 16h5M1 23h5" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round"/></svg>OneNote to TXT</b>
<a id="offline" href="./" download="OneNote-to-TXT.html"><svg aria-hidden="true" width="17" height="17" viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="M10 2v11m-4-4 4 4 4-4M3 13v4h14v-4"/></svg>Download offline app</a></header>
<h1>OneNote to <span>plain text</span></h1>
<p class="intro">Combine multiple sections into one TXT file or preview and save a single page.</p>
<div id="drop">
<svg class="art" width="160" height="78" viewBox="0 0 160 78" aria-hidden="true">
<g transform="rotate(-8 33 39)"><rect x="8" y="7" width="48" height="63" rx="7" fill="#e4dafa"/><rect x="13" y="10" width="48" height="63" rx="7" fill="#6c47c7"/><path stroke="#a58ae7" stroke-width="2" d="M21 11v61"/><path stroke="#fff" stroke-linecap="round" stroke-width="2" d="M29 24h22M29 30h16"/><text x="24" y="56" font-size="14" font-weight="700" fill="white">.one</text></g>
<path d="M70 39h21m-6-6 6 6-6 6" fill="none" stroke="#9c8ac7" stroke-width="2.3" stroke-linecap="round"/>
<g transform="rotate(7 126 39)"><path d="M109 7h23l17 17v40q0 6-6 6h-34q-6 0-6-6V13q0-6 6-6Z" stroke="#9a8dbd" fill="#f6f3ff" stroke-width="1.6"/><path d="M132 7v12q0 5 5 5h12" stroke="#9a8dbd" fill="#e4dafb" stroke-width="1.6"/><path d="M113 32h25m-25 6h18" stroke="#9a8dbd" stroke-width="2" stroke-linecap="round"/><text x="111" y="59" font-size="14" font-weight="700" fill="#503983">.txt</text></g></svg>
<h2>Drop .one files here</h2>
<div class="buttons"><button class="primary" id="pick">Choose .one files</button><button id="choose">Choose folder</button></div>
<small>Use desktop OneNote section files. Subfolders and notebook indexes are skipped.</small>
<input type="file" webkitdirectory multiple id="folder" hidden><input type="file" accept=".one" multiple id="files" hidden>
</div>
<p class="secure"><svg aria-hidden="true" width="16" height="18" viewBox="0 0 16 18" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="2" y="7" width="12" height="9" rx="2"/><path d="M4.5 7V5a3.5 3.5 0 1 1 7 0v2M8 10v3"/></svg>Files stay on your device. No uploads or sign-in.</p>
<noscript>Save the HTML file and open it in desktop Edge or Chrome with JavaScript enabled.</noscript>
<div id="status" role="status" aria-live="polite"></div><progress id="progress" hidden></progress>
<section id="result" hidden>
<div class="line"><h2>Sections</h2><div class="buttons"><button id="clear" class="lite">Clear</button><button id="save" class="primary">Save combined TXT</button></div></div>
<div id="rows"></div><p class="tiny" id="hint"></p>
<div id="detail" hidden><div class="line"><select id="pages" aria-label="Preview page"></select><button id="plain" class="secondary">Save page text only</button></div>
<pre id="preview"></pre><p class="tiny" id="info"></p></div></section>
<div class="guide">
<p><b>Combined TXT</b> includes section names, page titles and typed text. Check the report at the end for skipped files and missing content.</p>
<p><b>Single page</b> saves just the body text. Tables use tabs and nested outlines use spaces. Check indentation before running code.</p>
<p><b>Keep your originals.</b> Images, handwriting, attachments and past revisions are omitted. Password-protected sections are skipped.</p>
</div>
<footer class="foot"><details><summary>How it works &amp; source code</summary>
<p>Choose one or more .one files, or select a folder. Your browser may say “Upload” when you choose a folder. That prompt lets this page read the files locally. The converter runs in a browser worker and sends no notes to a server. Clear the results or close the tab when finished.</p>
<p>For offline use, download the app before disconnecting and open the saved HTML in desktop Chrome or Edge. The app needs JavaScript. It cannot open OneDrive links or .onepkg archives.</p>
<p>Local text exporter · GPL-3.0-or-later · 2026. Uses @notesnook-importer/onenote 1.1.1, copyright © 2023 Streetwriters (Private) Limited. This build omits encrypted section support. No warranty.</p>
<button id="source" class="secondary">Save source &amp; license</button><pre id="lictext">@@LICENSE@@</pre></details><a href="https://github.com/tina1yan/onenote-to-txt" target="_blank" rel="noopener noreferrer">View on GitHub ↗</a></footer></main>
<script id="engine" type="text/plain">@@ENGINE@@</script>
<script>
'use strict';
const $=id=>document.getElementById(id), engine=URL.createObjectURL(new Blob([$('engine').textContent],{type:'text/javascript'}));
// Build the offline copy solely from bundled assets, never from the live DOM or notes.
const offlineTemplate='@@TEMPLATE@@';
const sourceZip='@@SOURCE@@';
const bundledReader=$('engine').textContent;
if(location.protocol==='file:' || !offlineTemplate)$('offline').hidden=true;
$('offline').onclick=event=>{
 event.preventDefault()
 const template=new TextDecoder().decode(Uint8Array.from(atob(offlineTemplate),c=>c.charCodeAt(0)))
 const offline=template.replace('@@'+'TEMPLATE@@','').replace('@@'+'SOURCE@@',()=>sourceZip).replace('@@'+'ENGINE@@',()=>bundledReader)
 download(new Blob([offline],{type:'text/html;charset=utf-8'}),'OneNote-to-TXT.html')
}
if(!('webkitdirectory' in $('folder')))$('choose').hidden=true;
let results=[],pages=[],busy=false;
function download(blob,name){
 const a=document.createElement('a'),url=URL.createObjectURL(blob);a.download=name;a.href=url;document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),30000)
}
function txt(s,name,bom=true){download(new Blob([bom?'\ufeff':'',s.replace(/\r\n?|\n/g,'\r\n')],{type:'text/plain;charset=utf-8'}),name.replace(/[<>:"/\\|?*\x00-\x1f]/g,'_').slice(0,130)+'.txt')}
function parse(file){return new Promise(resolve=>{
 let w,t;
 function end(data){clearTimeout(t);if(w)w.terminate();resolve(data)}
 try{
 w=new Worker(engine);t=setTimeout(()=>end({error:'Read timed out. Try this section on its own.'}),60000)
 w.onmessage=ev=>end(ev.data);w.onerror=e=>end({error:e.message||'Cannot start local reader. Open the downloaded file in Edge or Chrome.'});w.postMessage(file)
 }catch(e){end({error:e.message})}
})}
function reset(){results=[];pages=[];$('rows').replaceChildren();$('pages').replaceChildren();$('preview').textContent='';$('status').textContent='';$('result').hidden=true;$('detail').hidden=true;$('info').textContent='';$('hint').textContent=''}
function addrow(r){
 const n=document.createElement('div');n.className='row'
 const flags=(r.pages||[]).filter(p=>p.warnings.length).length;
 const warnings=new Set((r.pages||[]).flatMap(p=>p.warnings))
 const status=r.error|| (flags?flags+' flagged · '+[...warnings].join(', '):'Text ready')
 for(const [i,s] of [r.file,r.error?'Skipped':r.pages.length+' page'+(r.pages.length===1?'':'s'),status].entries()){
  const x=document.createElement(i===0?'strong':'span');x.textContent=s;if(i===2)x.className=(flags||r.error?'note':'ok')+' tiny';n.append(x)
 }
 $('rows').append(n)
}
function preview(){
 const p=pages[$('pages').selectedIndex];if(!p)return
 $('preview').textContent=p.body||'No typed text on this page.';$('plain').disabled=!p.body.trim()
 $('info').textContent=(p.warnings.length?'Check this page · '+p.warnings.join(', ')+' · ':'')+p.body.length.toLocaleString()+' characters · Page text only excludes headers and the report.'
}
async function read(files){
 if(busy)return;reset()
 const selected=Array.from(files).filter(f=>/\.one$/i.test(f.name)&&!/^~\$/.test(f.name)&&(!f.webkitRelativePath||f.webkitRelativePath.split('/').length===2)).sort((a,b)=>a.name.localeCompare(b.name,undefined,{numeric:true}))
 if(!selected.length){$('status').textContent='No .one files here. Select the folder that contains the sections.';return}
 busy=true;$('choose').disabled=$('pick').disabled=true
 $('progress').hidden=false;$('progress').max=selected.length;$('progress').value=0
 try{
 for(const f of selected){
  $('status').textContent='Reading '+(results.length+1)+' / '+selected.length+' · '+f.name
  const r={file:f.name,...await parse(f)};results.push(r);addrow(r)
  for(const [i,p] of (r.pages||[]).entries()){
   const seq=i+1;pages.push({...p,file:r.file,seq});$('pages').add(new Option(r.file+'  /  '+seq+'  ·  '+p.title.slice(0,150),pages.length-1))
  }
  $('progress').value=results.length
 }
 const skipped=results.filter(x=>x.error).length;
 $('result').hidden=false;$('save').disabled=!pages.length
 $('status').textContent=(selected.length-skipped)+' of '+selected.length+' sections read · '+pages.length+' pages · '+pages.filter(p=>p.body.trim()).length+' with typed text'
 $('hint').textContent=!pages.length?'No pages to export. Check the section details above.':skipped?'Skipped files are listed in the report. Their text is missing from this export.':''
 if(pages.length){$('detail').hidden=false;$('pages').selectedIndex=Math.max(0,pages.findIndex(p=>p.body.trim()));preview()}
 }catch(e){$('status').textContent='Could not finish. '+e.message}finally{busy=false;$('progress').hidden=true;$('choose').disabled=$('pick').disabled=false}
}
function save(){
 const chunks=[],issues=[]
 for(const r of results){
  if(r.error){issues.push('[SKIPPED] '+r.file+' · '+r.error);continue}
  chunks.push('='.repeat(64),'File: '+r.file,'Section: '+r.name,'')
  r.pages.forEach((p,i)=>{
   chunks.push('-'.repeat(64),'Page Title: '+p.title,'Page '+(i+1)+'   Level '+p.level,'',p.body,'')
   if(p.warnings.length)issues.push(r.file+' / '+(i+1)+' '+p.title+' · '+p.warnings.join(', '))
  })
 }
 chunks.push('='.repeat(64),'EXPORT REPORT',$('status').textContent,'Images, ink, attachments and previous versions are not included.',...issues,'')
 txt(chunks.join('\n'),(results.length===1?results[0].file.slice(0,-4):'OneNote_All')+'_'+new Date().toISOString().slice(0,19).replace(/[-:]/g,'').replace('T','_'))
}
$('choose').onclick=()=>$('folder').click();$('pick').onclick=()=>$('files').click()
for(const id of ['files','folder'])$(id).onchange=e=>{const list=Array.from(e.target.files);e.target.value='';read(list)}
$('drop').ondragover=e=>{e.preventDefault();$('drop').classList.add('hover')};$('drop').ondragleave=()=>$('drop').classList.remove('hover')
$('drop').ondrop=e=>{e.preventDefault();$('drop').classList.remove('hover');read(e.dataTransfer.files)}
$('save').onclick=save;$('clear').onclick=reset;$('pages').onchange=preview
$('plain').onclick=()=>{const p=pages[$('pages').selectedIndex];txt(p.body,'Page_'+p.seq+'_'+p.title,false)}
$('source').onclick=()=>download(new Blob([Uint8Array.from(atob(sourceZip),c=>c.charCodeAt(0))],{type:'application/zip'}),'OneNoteText-source.zip')
</script></body></html>
