// Checks that a document cannot inject markup through a link, in both copies of the Markdown
// view: this plugin's and copilot-app's. The renderer lives inline in the page, so the test
// lifts its functions out of the script rather than importing them.
import { readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const plugins = path.resolve(here, "..", "..", "..", "..");
const views = [
    path.join(plugins, "claude-desktop", "mcp", "orch-dashboard", "views", "markdown.html"),
    path.join(plugins, "copilot-app", "extensions", "markdown-canvas", "public", "markdown.html"),
];

const link = (href, label) => `<p><a href="${href}" target="_blank" rel="noopener">${label}</a></p>`;
const cases = [
    ["https link", "[a](https://example.com/x?y=1&z=2)", link("https://example.com/x?y=1&amp;z=2", "a")],
    ["link with a title", '[a](https://example.com "A title")', link("https://example.com", "a")],
    ["mailto link", "[a](mailto:a@example.com)", link("mailto:a@example.com", "a")],
    ["relative link", "[a](../adr/0001.md#why)", link("../adr/0001.md#why", "a")],
    ["colon after the path starts", "[a](docs/a:b.md)", link("docs/a:b.md", "a")],
    ["quote in the target stays inside the attribute", '[a](https://e.com/"onmouseover="alert`1`)',
        link("https://e.com/&quot;onmouseover=&quot;alert<code>1</code>", "a")],
    ["javascript scheme", "[a](javascript:alert`1`)", "<p>a</p>"],
    ["javascript scheme, mixed case", "[a](JaVaScRiPt:alert`1`)", "<p>a</p>"],
    ["javascript scheme behind a control character", "[a](\u0001javascript:alert`1`)", "<p>a</p>"],
    ["data scheme", "[a](data:text/html,x)", "<p>a</p>"],
    ["raw markup", '<img src=x onerror="x">', "<p>&lt;img src=x onerror=&quot;x&quot;&gt;</p>"],
];

let failures = 0;
for (const view of views) {
    const page = readFileSync(view, "utf8").replace(/\r\n/g, "\n");
    const source = page.slice(page.indexOf("  function escapeHtml"), page.indexOf("  async function renderView"));
    const markdownToHtml = new Function(`${source}\nreturn markdownToHtml;`)();
    for (const [label, input, expected] of cases) {
        const actual = markdownToHtml(input);
        const ok = actual === expected;
        if (!ok) failures++;
        console.log(`${ok ? "PASS" : "FAIL"}  ${path.relative(plugins, view)}: ${label}${ok ? "" : `\n        expected: ${expected}\n        actual:   ${actual}`}`);
    }
}
console.log(failures ? `\n${failures} failed` : "\nall passed");
process.exit(failures ? 1 : 0);
