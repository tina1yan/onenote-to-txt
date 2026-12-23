# OneNote to TXT

[Open the converter](https://onenote-to-txt.pages.dev/) · [Download the standalone HTML](https://github.com/tina1yan/onenote-to-txt/raw/refs/heads/main/public/index.html)

Turn desktop OneNote sections into UTF-8 text in your browser. No account, backend, external scripts or analytics. The HTML includes the reader and its source archive.

## Export notes

1. Open the converter in desktop Chrome or Edge. To work offline, click **Download offline app**, disconnect and open the saved HTML file.
2. Choose one or more `.one` files, drop files on the page or select a folder. The folder picker may say “Upload” before granting access. Processing stays on your device. The reader skips subfolders, notebook indexes and temporary files.
3. Select a page to preview it. **Save page text only** exports the body without a title or report. **Save combined TXT** includes section names, titles, page levels and a report of warnings and skipped sections.

Keep your originals. Sections are sorted by filename. The reader exports typed text from current pages, using tabs for tables and spaces for outline levels. Check indentation and reading order. Images, ink, attachments and previous versions are omitted. Password-protected sections, OneDrive links and `.onepkg` archives are unsupported. Large sections can hit the 60-second per-file timeout.

## Privacy

The host serves static files. A browser worker reads each selected section locally. The page sets `connect-src 'none'` and uses no cookies or browser storage for notes. **Clear** removes the displayed results. Files you save remain on your device. Please use synthetic examples when reporting issues.

## Development

Serve `public/` as a static directory or open `public/index.html` directly. Cloudflare Pages serves the public directory with the included response headers. No server functions are required.

To rebuild from the source directory with Node.js and Python 3, run the following from the repository root.

```sh
cd src
npm install --no-save esbuild@0.28.2
node prepare.cjs
python3 build.py
cp ../OneNote-to-TXT.html ../public/index.html
cd ..
node verify.cjs
```

The test uses Node.js 22+ and synthetic data to check text formatting, unsupported files, batch handling and downloads. It writes a temporary check.zip containing the embedded source. The generated HTML is self-contained and includes the source under **How it works & source code**.

## License and attribution

[GPL-3.0-or-later](COPYING). Includes the relevant TypeScript sources from [@notesnook-importer/onenote 1.1.1](https://github.com/streetwriters/notesnook-importer), copyright © 2023 Streetwriters (Private) Limited. The browser build omits the encrypted-section reader. The local text exporter and public interface were adapted on 2026-12-23. No warranty. Independent project, unaffiliated with Microsoft.
