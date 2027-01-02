// Build only the explicitly public static site. Keep migrations and docs in source control.
import { mkdirSync, readdirSync, lstatSync, copyFileSync } from "node:fs";
import { dirname, extname, join } from "node:path";
import { fileURLToPath } from "node:url";
const root = dirname(dirname(fileURLToPath(import.meta.url)));
const output = join(root, "dist");
const rootFiles = ["index.html", "favicon.ico", "robots.txt", "sitemap.xml", "googlef8880a7d56a8f24b.html"];
const routes = ["about", "admin", "book", "catalog", "catalogo", "contact", "contato", "courses", "cursos", "livro", "shop", "sobre", "videos"];
const assetExtensions = new Set([".jpg", ".png", ".js", ".css", ".jpeg", ".webp", ".avif", ".ico", ".svg", ".woff2", ".woff", ".gif"]);
function copy(relative) {
  const entry = join(root, relative);
  if (!lstatSync(entry).isFile()) throw new Error("Expected regular static file: " + relative);
  const target = join(output, relative);
  mkdirSync(dirname(target), { recursive: true });
  copyFileSync(entry, target);
}
function assets(directory) {
  for (const entry of readdirSync(join(root, directory), { withFileTypes: true })) {
    const relative = join(directory, entry.name);
    if (entry.name.startsWith(".")) continue;
    if (entry.isDirectory()) assets(relative);
    else if (entry.isFile() && assetExtensions.has(extname(entry.name).toLowerCase())) copy(relative);
    else throw new Error("Unexpected entry in public assets: " + relative);
  }
}
// A build must start with a clean generated output directory; never delete existing files.
mkdirSync(output);
for (const file of rootFiles) copy(file);
for (const route of routes) copy(join(route, "index.html"));
assets("assets");
console.log("Static site assembled; source SQL and documentation omitted.");
