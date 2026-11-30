## Writing style

- Use ASD-STE100 Simplified Technical English (STE for short) unless otherwise specified.
- Default to terse. A report, a review comment, an MR reply or a status update is the TL;DR and then three to five bullets. Expand only when asked, or when the reader cannot act without the detail. Prefer a table or a list to a paragraph, and do not restate what the code or the diff already says.
- When asked to explain how something works or how it is built, consider using the `explain-incrementally` skill. You should only use it if the concept is fairly complex - unless the principal directly refers to "explain incrementally" or something of the like, offer it as something to the principal.
- When preparing artifacts, prefer generating an HTML file making use of visualizations and interactivity when appropriate. For example, diagrams to show stateful workflows, graphs to show data, and toggles / dropdowns to only expose details when they're interacted with.


## Code style

- Before you write, change or review code in any language, read `reports/code-style-and-api-design.mdc` (path from the workspace root). One read for each session is sufficient. A task that does not touch code does not need it.
- Ignore the YAML frontmatter of that file (`globs`, `alwaysApply`). It is for Cursor. The rules apply to all languages.

### Code Comments

Write fewer comments than feels natural. Only the non-obvious why, and:
- A doc block must not be longer than the code it documents. If it is, cut the block.
- State each fact once, at the line someone would edit, not also in a module header.
- Never write a claim you have not verified. Production data ("most rows are X"), type system behavior, another system's semantics: if confirming it needs a query or a compiler run you have not done, leave it out.
- Keep the branch's own tallies out of an MR description: no test counts, no file counts, no "N shapes covered". They do not change what the reviewer does - they read the diff and the tests, not a tally of them - and the branch keeps moving, so the number is usually wrong by review time. Evidence for the change is different and is wanted: a production figure that shows the problem is real belongs in the description, next to the query or the source that produced it, and still follows the Writing style rules - computed, not estimated, with its numerator and denominator.


## Large files (HAR, recordings, logs)
- Some files may be VERY, VERY large (recent examples: HAR, recording transcript, log file). If you suspect a file is large please check its size with `ls -lh` or `wc -c`.
- Do NOT use host `python3` to parse files. It must be approved per call. Consider `head` to get format and then using `jq`, `grep`, `awk` or `sed` instead, and then reading file only with offset and limit on regions you have already found with `grep` or `jq`.
- If it's a well-contained task, consider handing off to a subagent and return only a summary.

## SQL
- Check the schema (codebase schema dump, `DESCRIBE <table>` or information_schema.COLUMNS) before using any column. Never guess column names.
- Backtick-quote identifiers that may be reserved words.
- In a UNION, add an explicit `COLLATE` to string columns that come from different tables.
- Strongly consider aggregating or adding a LIMIT (though keep in mind limiting means incomplete data). Never export full client or customer lists unless I ask for them.