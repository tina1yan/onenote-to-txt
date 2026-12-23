import html,base64,zipfile,io,json
from pathlib import Path as P
lic=P('COPYING').read_text()
out=io.BytesIO()
with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as z:
 for x in ['prepare.cjs','read.js','app.tpl','build.py','COPYING','notes/package/package.json','notes/package/tsconfig.json']+[x for x in json.loads(P('inputs.json').read_text()) if x.startswith('notes/')]:z.write(x)
 z.writestr('README.txt','Local OneNote text exporter. GPL-3.0-or-later. Includes the relevant TypeScript sources of @notesnook-importer/onenote 1.1.1 (Streetwriters). Local build omits the encrypted section reader. Build using Node.js and Python 3. Run npm install esbuild@0.28.2 then node prepare.cjs then python build.py. Output in parent directory.\n')
engine=P('one.js').read_text()+'\n'+P('read.js').read_text()
assert '</script' not in engine.lower()
template=P('app.tpl').read_text().replace('@@LICENSE@@',html.escape(lic))
source=base64.b64encode(out.getvalue()).decode()
embedded=base64.b64encode(template.encode()).decode()
P('../OneNote-to-TXT.html').write_text(template.replace('@@TEMPLATE@@',embedded).replace('@@SOURCE@@',source).replace('@@ENGINE@@',engine))
