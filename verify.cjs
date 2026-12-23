const vm=require('node:vm'),fs=require('node:fs'),assert=require('node:assert/strict');
const html=fs.readFileSync('public/index.html','utf8');
const engine=html.split('id="engine" type="text/plain">')[1].split('</script>')[0];
const ui=html.split('<script>')[1].split('</script>')[0];
const sandbox={self:{postMessage(m){this.msg=m}},console,TextDecoder,TextEncoder,atob,btoa,Blob,Uint8Array};
vm.runInNewContext(engine,sandbox);
const rich=text=>({type:'richText',richText:{text}});
const cell=text=>({contents:[{contents:[rich(text)],children:[]}]});
const page={titleText:'第一章',contents:[rich('Hello, 世界'),{type:'table',table:{contents:[{contents:[cell('1'),cell('2')]}]}},{type:'image'}]};
const parsed=sandbox.pageText(page,0);
assert.equal(parsed.body,'Hello, 世界\n\n1\t2\n\n');
assert.deepEqual([...parsed.warnings],['image']);
const els={},downloads=[];
class Element{constructor(){this.children=[];this.textContent='';this.selectedIndex=0}
 appendChild(x){this.append(x)} append(x){this.children.push(x)}add(x){this.append(x)} replaceChildren(){this.children=[]}remove(){}click(){downloads.push([this.download,this.href])}}
const doc={getElementById:id=>els[id]??=new Element(),createElement:()=>new Element(),body:new Element()};
doc.getElementById('engine').textContent=engine;
let ctx={location:{protocol:'https:'},document:doc,TextDecoder,Blob,URL:{createObjectURL:b=>b,revokeObjectURL(){}},Option:class{},atob,setTimeout:()=>0,clearTimeout(){},Worker:class{terminate(){}postMessage(f){this.onmessage({data:f.name==='bad.one'?{error:'unsupported'}:{pages:[parsed],name:'Example'}})}}};
vm.runInNewContext(ui,ctx);
(async()=>{
await sandbox.self.onmessage({data:new File(['invalid'],'bad.one')});assert.match(sandbox.self.msg.error,/Unsupported/);
await ctx.read([{name:'bad.one'},{name:'demo.one'},{name:'deep.one',webkitRelativePath:'a/b/deep.one'},{name:'index.onetoc2'}]);
assert.match(els.status.textContent,/1 of 2/);assert.equal(els.preview.textContent,parsed.body);
els.save.onclick();els.plain.onclick();els.source.onclick();
const combined=await downloads[0][1].text(); assert.match(combined,/\[SKIPPED\] bad.one/);assert.match(combined,/Page Title: 第一章/);
assert.equal(await downloads[1][1].text(),parsed.body.replaceAll('\n','\r\n'));
assert.equal(downloads[2][0],'OneNoteText-source.zip');fs.writeFileSync('check.zip',Buffer.from(await downloads[2][1].arrayBuffer()));
els.offline.onclick({preventDefault(){}});
const offline=await downloads[3][1].text();
assert.equal(downloads[3][0],'OneNote-to-TXT.html');
assert.ok(!offline.includes('第一章') && !offline.includes('demo.one'));
assert.equal(offline,html.replace(/const offlineTemplate='[^']*';/,"const offlineTemplate='';"));
new vm.Script(offline.split('<script>')[1].split('</script>')[0]);
els.clear.onclick();assert.equal(els.preview.textContent,'');assert.equal(els.rows.children.length,0);console.log('PASS – worker rejection, Unicode, table, media warning, simulated batch, TXT downloads, source ZIP, reset');
})()
