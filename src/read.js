function norm(text){return String(text??'').replace(/\r\n?|[\v\u2028\u2029]/g,'\n').replace(/\u00a0/g,' ')}
function visible(r){
 let s=String(r.text??''),runs=r.textRunFormatting||[],cuts=[0,...(r.textRunIndices||[]),s.length];
 if(runs.some(x=>x.hidden)&&cuts.length===runs.length+1){
  s=runs.map((run,i)=>run.hidden?'':s.slice(cuts[i],cuts[i+1])).join('')
 }
 return norm(s.replace(/\ufddfHYPERLINK\s+"[^"]*"\s*\ufddf/g,''))
}
function pageText(page,index){
 const warns=new Set();
 function outline(items,depth){
  return items.map(item=>item.type==='group'?outline(item.group.outlines,depth):element(item.element,depth)).join('\n')
 }
 function element(e,depth){
  const own=e.contents.map(c=>component(c,depth)).join('\n');
  const nested=e.children.length?outline(e.children,depth+1):'';
  const head=own.length?'  '.repeat(Math.min(40,depth))+own:'';
  return head+(nested?(head?'\n':'')+nested:'')
 }
 function component(c,depth){
  if(c.type==='outline')return outline(c.outline.items,depth)
  if(c.type==='richText'){
   if(c.richText.embeddedObjects?.length)warns.add('ink')
   return visible(c.richText)
  }
  if(c.type==='table'){
   return c.table.contents.map(row=>row.contents.map(cell=>cell.contents.map(e=>element(e,0)).join('\n')).join('\t')).join('\n')
  }
  warns.add(({image:'image',embeddedFile:'attachment',ink:'ink'})[c.type]||'other object')
  return ''
 }
 const body=page.contents.map(c=>component(c,0)).join('\n\n')
 const title=norm(page.titleText).split('\n')[0].trim()||('Untitled page '+(index+1))
 if(!body.trim())warns.add('no typed body')
 return {title,body,level:page.level||1,warnings:[...warns]}
}
self.onmessage=async({data:file})=>{
 try{
  const raw=new Uint8Array(await file.arrayBuffer())
  if(OneCore.sniffOneNoteFileType(raw)!=='section')throw new Error('Unsupported format. Use a desktop .one section.')
  const section=await OneCore.parseOneNoteSection(raw,file.name)
  const pages=section.pageSeries.flatMap(series=>series.pages).map(pageText)
  if(!pages.length)throw new Error('No current pages found')
  self.postMessage({pages,name:section.displayName||file.name.slice(0,-4)})
 }catch(e){self.postMessage({error:e.name==='OneNoteEncryptedError'?'Password-protected section skipped.':String(e.message||e).slice(0,160)})}
}
