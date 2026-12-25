# Neovim config (LazyVim) — Python & Rust

Personal [LazyVim](https://lazyvim.github.io) setup tuned for Python and Rust development.

- **Leader key:** `Space` (written `<leader>` below). Press it and wait to see a menu of every key.
- **Local leader:** `\`
- `<C-x>` = Ctrl+x, `<M-x>` = Option/Alt+x, `<S-x>` = Shift+x.
- Keys marked **★** are custom to this config; everything else is a LazyVim or add-on default.

> **Option/Alt keys on macOS:** for `<M-h/j/k/l>` (move lines) to work, your terminal must send
> Option as Meta. In iTerm2: *Profiles → Keys → Left Option key → Esc+*. Ghostty/kitty/WezTerm have
> an equivalent `macos-option-as-alt` setting.

---

## Table of contents

1. [Config layout](#config-layout)
2. [Vim basics (coming from VS Code)](#vim-basics-coming-from-vs-code)
3. [Daily cheat sheet](#daily-cheat-sheet)
4. [Custom keymaps ★](#custom-keymaps-)
5. [Rust keymaps](#rust-keymaps)
6. [Python keymaps](#python-keymaps)
7. [LSP / code keymaps (all languages)](#lsp--code-keymaps-all-languages)
8. [Debugging](#debugging-leaderd)
9. [Testing](#testing-leadert)
10. [Refactoring](#refactoring-leaderr)
11. [Files, search & navigation](#files-search--navigation)
12. [Editing](#editing)
13. [Buffers, windows & tabs](#buffers-windows--tabs)
14. [Git](#git-leaderg)
15. [Diagnostics & lists](#diagnostics--lists)
16. [UI toggles](#ui-toggles-leaderu)
17. [Sessions, AI & misc](#sessions-ai--misc)
18. [Plugins and what they do](#plugins-and-what-they-do)
19. [Tools installed via Mason](#tools-installed-via-mason)
20. [Notes & gotchas](#notes--gotchas)

---

## Config layout

| File | Purpose |
|---|---|
| `lazyvim.json` | Which LazyVim *extras* (add-on bundles) are enabled. Also editable via `:LazyExtras`. |
| `lua/config/options.lua` | Editor options (scrolloff, visible whitespace, …) and LazyVim language switches. |
| `lua/config/keymaps.lua` | Global custom keymaps ★. |
| `lua/config/autocmds.lua` | Per-language `<leader>m` keymaps ★ and the colour column (88 for Python, 100 for Rust). |
| `lua/plugins/python.lua` | Python: debugpy, conda env detection, pyright settings, ruff formatting, pytest. |
| `lua/plugins/rust.lua` | Rust: clippy on save, inlay hints, `K` = hover actions. |
| `lua/plugins/example.lua` | LazyVim's example file — disabled, kept for reference. |

---

## Vim basics (coming from VS Code)

The main difference from VS Code is that Neovim has **modes**. VS Code is always in "typing mode".
Neovim keeps typing and moving/editing separate, so single keys like `w` or `d` can be commands
instead of letters.

### Step 1: Learn the two modes

| Mode | What it's for | How to get there |
|---|---|---|
| **Normal** | Moving and editing with commands | Press `Esc` (Neovim opens in this mode) |
| **Insert** | Typing text, like VS Code | Press `i` |

The mode is shown at the bottom-left of the status line. **When in doubt, press `Esc`.**

### Step 2: Move around (Normal mode)

Arrow keys still work, but these are faster:

| Key | Moves to |
|---|---|
| `h` `j` `k` `l` | left, down, up, right |
| `w` / `b` | next word / previous word (like Alt+→ / Alt+←) |
| `e` | end of the current word |
| `0` / `^` / `$` | start of line / first non-space character / end of line (like Home / End) |
| `gg` / `G` | top / bottom of the file (like Cmd+↑ / Cmd+↓) |
| `:42` then Enter | line 42 (like Ctrl+G) |
| `Ctrl-d` / `Ctrl-u` | half a page down / up |
| `%` | the matching `{ }` `( )` `[ ]` bracket |
| `]f` / `[f` | next / previous **function** (great in Rust) |
| `]c` / `[c` | next / previous **struct, impl or enum** |
| `/text` then Enter | search forward; `n` / `N` go to the next / previous match |
| `s` + 2 letters + label | jump anywhere visible on screen |

### Step 3: Start typing (enter Insert mode)

| Key | Starts typing… |
|---|---|
| `i` | before the cursor |
| `a` | after the cursor |
| `I` / `A` | at the start / end of the line |
| `o` / `O` | on a new line below / above |

Press `Esc` when you're done typing.

### Step 4: Delete

**While typing (Insert mode):**

| Key | VS Code equivalent |
|---|---|
| `Ctrl-w` | **Alt+Backspace**: delete the previous word |
| `Ctrl-u` | Cmd+Backspace: delete to the start of the line |
| `Backspace` | Backspace |

**In Normal mode (more powerful):**

| Key | Deletes |
|---|---|
| `x` | the character under the cursor |
| `dw` | to the start of the next word (**Alt+Delete**) |
| `db` | the previous word (**Alt+Backspace**) |
| `diw` | the whole word under the cursor, wherever the cursor is in it |
| `dd` | the whole line (Cmd+Shift+K) |
| `D` | from the cursor to the end of the line |
| `3dw` / `5dd` | 3 words / 5 lines (any number works) |

The pattern is **verb + target**: `d` = delete, `w` = word, so `dw` means "delete word".

### Step 5: Change (delete, then start typing)

`c` works like `d` but drops you into Insert mode afterwards. This is the everyday editing move:

| Key | What it does | Rust example |
|---|---|---|
| `ciw` | change the word under the cursor | rename `count` to `total` |
| `ci"` | change the text inside quotes | `"hello"` → `"world"` |
| `ci(` | change everything inside `( )` | rewrite all the arguments |
| `ci{` | change everything inside `{ }` | rewrite a function body |
| `cia` | change **one** argument | `foo(a, b, c)`: change just `b` |
| `cc` | change the whole line | |
| `C` | change from the cursor to the end of the line | |

The cursor can be anywhere inside the quotes or brackets; it doesn't need to be on the first character.

### Step 6: Select (like Shift+arrows)

| Key | Selects |
|---|---|
| `v` | characters (then move with `w`, `j`, etc.) |
| `V` | whole lines |
| `Ctrl-v` | a column/block (like Alt+drag, multi-cursor style) |
| `vaf` | the whole current **function** |
| `vac` | the whole current **struct or impl** |
| `vi{` | inside the current `{ }` block |

Once something is selected: `d` deletes, `y` copies, `c` replaces, `>` / `<` indents, `gc` comments.

### Step 7: Copy, paste, undo

| Key | VS Code equivalent |
|---|---|
| `yy` | copy line (Cmd+C with nothing selected) |
| `yiw` | copy the word |
| `p` / `P` | paste after / before the cursor |
| `u` | **undo** (Cmd+Z) |
| `Ctrl-r` | **redo** (Cmd+Shift+Z) |
| `.` | **repeat your last edit**, which is very powerful |
| `<M-j>` / `<M-k>` | move line down / up (Alt+↓ / Alt+↑) |
| `gcc` | toggle comment (Cmd+/) |
| `Ctrl-s` | save |

### Step 8: Rust walkthrough

Take this function:

```rust
fn add(a: i32, b: i32) -> i32 {
    a + b
}
```

1. Press `]f` to jump to the function.
2. Press `w` to move to `add`, then `ciw`, type `sum`, and press `Esc`. You've renamed it in this spot only.
   - To rename it everywhere, put the cursor on `add` and press `<leader>cr` (Space, c, r) instead.
3. Press `f(` to jump to the `(`, then `ci(`, type `x: i64, y: i64`, and press `Esc` to replace all the parameters.
4. Press `j` to go down into the body, then `cc`, type `x * y`, and press `Esc` to rewrite that line.
5. Press `daf` to delete the whole function, then `u` to bring it back.

### Step 9: Practice

Run **`:Tutor`** inside Neovim. It's a built-in 30-minute interactive lesson and the fastest way to
build muscle memory. Do it once or twice.

For the first week, just use `w` / `b`, `ciw`, `dd`, `u` and `Ctrl-w`, and add the rest as they
feel natural.

---

## Daily cheat sheet

| Key | Action |
|---|---|
| `<leader><leader>` | Find files |
| `<leader>/` | Grep the project |
| `<leader>e` | File explorer |
| `<leader>,` | Switch buffer |
| `H` / `L` | Previous / next buffer |
| `s` | Flash jump (type 2 chars, then the label) |
| `gd` / `gr` / `K` | Go to definition / references / hover docs |
| `<leader>ca` | Code action (quick fixes, imports, …) |
| `<leader>cr` | Rename symbol (live preview) |
| `<leader>cf` | Format file |
| `<leader>mr` | ★ Run (Python file / Rust runnables) |
| `<leader>tr` / `<leader>tt` | Run nearest test / test file |
| `<leader>db` / `<leader>dc` | Toggle breakpoint / start–continue debugging |
| `<leader>xx` | Diagnostics list |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>H` / `<leader>h` / `<leader>1`–`9` | Harpoon: mark file / menu / jump to mark |
| `<leader>cs` | Symbol outline (functions, classes) |
| `<C-/>` | Toggle terminal |
| `<leader>sk` | Search all keymaps |

---

## Custom keymaps ★

Global changes defined in `lua/config/keymaps.lua`.

| Mode | Key | Action | Why |
|---|---|---|---|
| n | `n` / `N` | Next / previous search result, centred | Match stays in the middle of the screen |
| n | `<C-d>` / `<C-u>` | Half page down / up, centred | Keeps your place while scrolling |
| n | `J` | Join lines without moving the cursor | |
| visual | `<` / `>` | Indent and **keep** the selection | Press repeatedly to indent further |
| visual | `p` | Paste over selection **without** losing your yank | Paste the same text several times |
| n | `x` | Delete a character **without** yanking it | Your clipboard survives typo fixes |
| n / visual | `<Down>` / `<Up>` | Move by screen line on wrapped text | |

---

## Rust keymaps

Only active in `.rs` files. `<leader>m` = "make/run" (★ custom).

| Key | Action |
|---|---|
| `K` | ★ **Hover actions**: docs + go to impl + run/debug for the symbol |
| `<leader>mr` | ★ Runnables picker (run a bin, example, …) |
| `<leader>mR` | ★ `cargo run` in a terminal |
| `<leader>mt` | ★ Testables picker (pick one test) |
| `<leader>mT` | ★ `cargo test` (all) |
| `<leader>mb` | ★ `cargo build` |
| `<leader>mB` | ★ `cargo build --release` |
| `<leader>mc` | ★ `cargo clippy --all-targets --all-features` |
| `<leader>me` | ★ Explain the error under the cursor (rustc `--explain`) |
| `<leader>mD` | ★ Render the full diagnostic as rustc prints it |
| `<leader>mm` | ★ Expand the macro under the cursor |
| `<leader>mp` | ★ Go to the parent module |
| `<leader>md` | ★ Open docs.rs for the symbol |
| `<leader>mC` | ★ Open `Cargo.toml` |
| `<leader>mj` | ★ Join lines the rust-analyzer way |
| `<leader>dr` | Debuggables picker (start debugger on a target) |

Always on for Rust:

- **Clippy runs on every save** (instead of plain `cargo check`).
- **Inlay hints** for types, parameters, closure return types and lifetimes. Toggle with `<leader>uh`.
- **Cargo.toml** (via crates.nvim): shows latest crate versions inline, completes crate names/versions, and hovering a crate shows its info.

---

## Python keymaps

Only active in `.py` files.

| Key | Action |
|---|---|
| `<leader>mr` | ★ Run the current file with the selected interpreter |
| `<leader>mt` | ★ `pytest` on the current file (verbose) |
| `<leader>mT` | ★ `pytest` on the whole project |
| `<leader>mm` | ★ `mypy` on the current file |
| `<leader>mi` | ★ Open an IPython REPL |
| `<leader>mv` / `<leader>cv` | Pick a Python environment (conda envs + project venvs) |
| `<leader>co` | Organize imports |
| `<leader>dPt` | Debug the test method under the cursor |
| `<leader>dPc` | Debug the test class under the cursor |

Always on for Python:

- **Ruff** formats on save and sorts imports; ruff also lints as you type.
- **Pyright** (`standard` type checking) provides types, completion and auto-imports, plus inlay hints.
- **Environment picker** finds `~/anaconda3` (base) and `~/anaconda3/envs/*` (`atlas-env`, `backend-env`,
  `mvp360`), plus any `.venv` in the project. The choice is remembered per project, and new terminals
  opened inside Neovim use it too.

---

## LSP / code keymaps (all languages)

Available whenever a language server is attached.

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gr` | References |
| `gI` | Go to implementation |
| `gy` | Go to type definition |
| `gD` | Go to declaration |
| `K` | Hover documentation |
| `gK` / `<C-k>` (insert) | Signature help |
| `gai` / `gao` | Incoming / outgoing calls |
| `]]` / `[[` | Next / previous reference of the word under the cursor |
| `<M-n>` / `<M-p>` | Next / previous reference (illuminate) |
| `<leader>ca` | Code action (normal & visual) |
| `<leader>cA` | Source action (whole-file fixes) |
| `<leader>cr` | Rename symbol with live preview |
| `<leader>cR` | Rename the current file (updates imports) |
| `<leader>cf` | Format file / selection |
| `<leader>cF` | Format injected languages (e.g. SQL inside strings) |
| `<leader>cd` | Show line diagnostics |
| `<leader>cc` / `<leader>cC` | Run codelens / refresh codelens |
| `<leader>cl` | LSP info |
| `<leader>cm` | Open Mason (install/update tools) |
| `<leader>cn` | Generate a docstring / doc comment (Neogen) |
| `<leader>cs` | Symbol outline sidebar (Aerial) |
| `<leader>cS` | LSP references/definitions panel (Trouble) |
| `<leader>ss` / `<leader>sS` | Jump to symbol in file / workspace |

Built-in Neovim LSP keys also work: `grn` rename, `gra` code action, `grr` references,
`gri` implementation, `grt` type definition, `gO` document symbols.

---

## Debugging (`<leader>d`)

Python uses **debugpy**, Rust uses **codelldb**. The debug UI opens automatically when a session starts.

| Key | Action |
|---|---|
| `<leader>db` | Toggle breakpoint |
| `<leader>dB` | Conditional breakpoint |
| `<leader>dc` | Start / continue |
| `<leader>da` | Run with arguments |
| `<leader>dC` | Run to cursor |
| `<leader>di` | Step into |
| `<leader>dO` | Step over |
| `<leader>do` | Step out |
| `<leader>dP` | Pause |
| `<leader>dt` | Terminate |
| `<leader>dl` | Re-run last session |
| `<leader>dj` / `<leader>dk` | Move down / up the call stack |
| `<leader>dg` | Go to line without executing |
| `<leader>de` | Evaluate expression (normal & visual) |
| `<leader>du` | Toggle the debug UI |
| `<leader>dw` | Widgets (hover variables) |
| `<leader>dr` | Toggle REPL (in Rust files: Debuggables picker) |
| `<leader>ds` | Session info |
| `<leader>td` | Debug the nearest test |
| `<leader>dpp` / `<leader>dph` / `<leader>dps` | Neovim profiler toggles (for config debugging) |

---

## Testing (`<leader>t`)

Uses **neotest** with pytest (Python) and cargo test (Rust). Results show inline next to each test.

| Key | Action |
|---|---|
| `<leader>tr` | Run nearest test |
| `<leader>tt` | Run all tests in file |
| `<leader>tT` | Run all test files |
| `<leader>tl` | Re-run last test |
| `<leader>td` | Debug nearest test |
| `<leader>ts` | Toggle test summary tree |
| `<leader>to` | Show output of test under cursor |
| `<leader>tO` | Toggle output panel |
| `<leader>tw` | Toggle watch mode (re-run on save) |
| `<leader>tS` | Stop running tests |
| `<leader>ta` | Attach to a running test |

---

## Refactoring (`<leader>r`)

From refactoring.nvim. Most work on a **visual selection**.

| Key | Mode | Action |
|---|---|---|
| `<leader>rs` | n, v | Pick a refactor from a menu |
| `<leader>rf` | n, v | Extract function |
| `<leader>rF` | n, v | Extract function to a new file |
| `<leader>rx` | n, v | Extract variable |
| `<leader>ri` | n, v | Inline variable |
| `<leader>rp` | n, v | Insert a debug print of the variable |
| `<leader>rP` | n | Insert a debug print of the location |
| `<leader>rc` | n | Remove all debug prints |

---

## Files, search & navigation

### Find (`<leader>f`) and search (`<leader>s`)

| Key | Action |
|---|---|
| `<leader><leader>` / `<leader>ff` | Find files (project root) |
| `<leader>fF` | Find files (current dir) |
| `<leader>fg` | Find git-tracked files |
| `<leader>fr` / `<leader>fR` | Recent files (all / current dir) |
| `<leader>fb` / `<leader>fB` | Buffers (open / all) |
| `<leader>fc` | Find a Neovim config file |
| `<leader>fp` | Projects |
| `<leader>fn` | New file |
| `<leader>e` / `<leader>fe` | File explorer (project root) |
| `<leader>E` / `<leader>fE` | File explorer (current dir) |
| `<leader>ft` / `<leader>fT` | Terminal (root / cwd) |
| `<leader>/` / `<leader>sg` | Grep project |
| `<leader>sG` | Grep current dir |
| `<leader>sw` / `<leader>sW` | Grep word under cursor or selection (root / cwd) |
| `<leader>sb` | Search lines in buffer |
| `<leader>sB` | Grep open buffers |
| `<leader>sr` | **Search & replace** across files (grug-far) |
| `<leader>sR` | Resume last search |
| `<leader>sk` | Keymaps |
| `<leader>sh` | Help pages |
| `<leader>sd` / `<leader>sD` | Diagnostics (all / buffer) |
| `<leader>st` / `<leader>sT` | TODO comments (all / TODO+FIX+FIXME) |
| `<leader>su` | Undo tree |
| `<leader>sj` | Jump list |
| `<leader>sm` | Marks |
| `<leader>s"` | Registers |
| `<leader>sc` / `<leader>:` | Command history |
| `<leader>sC` | Commands |
| `<leader>s/` | Search history |
| `<leader>sq` / `<leader>sl` | Quickfix / location list |
| `<leader>sa` / `<leader>sH` / `<leader>si` | Autocmds / highlights / icons |
| `<leader>sM` | Man pages |
| `<leader>sp` | Search plugin specs |
| `<leader>sn…` | Noice messages (`a` all, `h` history, `l` last, `d` dismiss) |

### Harpoon — pin files you jump between constantly

| Key | Action |
|---|---|
| `<leader>H` | Add current file to Harpoon |
| `<leader>h` | Open Harpoon menu (reorder / delete entries) |
| `<leader>1` … `<leader>9` | Jump to Harpoon file 1–9 |

### Jumping

| Key | Action |
|---|---|
| `s` | **Flash**: type 1–2 chars, then the label to jump anywhere on screen |
| `S` | Flash Treesitter: select a whole syntax node |
| `r` (operator pending) | Remote Flash, e.g. `yr` + jump = yank there without moving |
| `R` (operator pending / visual) | Treesitter search |
| `]f` / `[f` | Next / previous function start (`]F` / `[F` = end) |
| `]c` / `[c` | Next / previous class start (`]C` / `[C` = end) |
| `]a` / `[a` | Next / previous parameter start (`]A` / `[A` = end) |
| `]d` / `[d` | Next / previous diagnostic (`]D` / `[D` = last / first) |
| `]e` / `[e` | Next / previous error |
| `]w` / `[w` | Next / previous warning |
| `]t` / `[t` | Next / previous TODO comment |
| `]q` / `[q` | Next / previous quickfix / Trouble item |
| `<C-Space>` | Incremental selection: grow selection by syntax node (repeat to grow) |
| `]n` / `[n` (visual) | Select next / previous node (`]N` / `[N` = sibling) |

---

## Editing

### Surround (mini.surround) — `gs` prefix

| Key | Action | Example |
|---|---|---|
| `gsa{motion}{char}` | Add surrounding | `gsaiw"` → wrap word in quotes |
| `gsd{char}` | Delete surrounding | `gsd(` → remove parentheses |
| `gsr{old}{new}` | Replace surrounding | `gsr"'` → `"x"` becomes `'x'` |
| `gsf` / `gsF` | Find surrounding right / left | |
| `gsh` | Highlight surrounding | |

### Text objects (mini.ai + treesitter) — use after `v`, `d`, `c`, `y`

| Object | Meaning |
|---|---|
| `af` / `if` | Around / inside **function** |
| `ac` / `ic` | Around / inside **class** |
| `ao` / `io` | Around / inside code block (loop, if, …) |
| `aa` / `ia` | Around / inside **argument** |
| `aq` / `iq` | Any quote |
| `ab` / `ib` | Any bracket |
| `at` / `it` | HTML/XML tag |
| `ad` / `id` | Digits |
| `ae` / `ie` | Word segment (CamelCase / snake_case part) |
| `ag` / `ig` | Whole buffer |
| `au` / `iu` | Function call |
| `gc` | Comment block |

Example: `daf` deletes a whole function, `cia` changes an argument, `yig` yanks the file.

### Yank & paste (yanky)

| Key | Action |
|---|---|
| `y` / `p` / `P` | Yank / paste after / before (with yank history) |
| `[y` / `]y` | After pasting, cycle through older / newer yanks |
| `<leader>p` | Open yank history picker |
| `]p` / `[p` | Paste on the line below / above, re-indented |
| `>p` / `<p` | Paste and indent right / left |
| `=p` / `=P` | Paste after / before applying a filter |
| `gp` / `gP` | Paste after / before and move cursor past it |

### Moving lines (mini.move)

| Key | Action |
|---|---|
| `<M-j>` / `<M-k>` | Move line / selection down / up |
| `<M-h>` / `<M-l>` | Move line / selection left / right (indent) |

### Comments

| Key | Action |
|---|---|
| `gcc` | Toggle comment on line |
| `gc{motion}` / `gc` (visual) | Toggle comment on motion / selection |
| `gco` / `gcO` | Add comment below / above |

### Increment / decrement (dial)

| Key | Action |
|---|---|
| `<C-a>` / `<C-x>` | Increment / decrement numbers, dates, `true↔false`, `&&↔\|\|`, `let↔const`, etc. |
| `g<C-a>` / `g<C-x>` (visual) | Increment each line progressively (1, 2, 3, …) |

### Misc editing

| Key | Action |
|---|---|
| `<C-s>` | Save file (any mode) |
| `<Esc>` | Escape and clear search highlight |
| `]<Space>` / `[<Space>` | Add empty line below / above |
| `<Tab>` / `<S-Tab>` (insert) | Jump through snippet placeholders |
| `gx` | Open URL / file under cursor |
| `<leader>K` | Keywordprg (man page for word) |

Completion (blink.cmp): `<C-Space>` open menu, `<C-n>` / `<C-p>` or arrows to move, `<CR>` accept,
`<C-e>` close, `<C-b>` / `<C-f>` scroll docs.

---

## Buffers, windows & tabs

### Buffers (`<leader>b`)

| Key | Action |
|---|---|
| `H` / `L` or `[b` / `]b` | Previous / next buffer |
| `[B` / `]B` | Move buffer left / right in the tab bar |
| ``<leader>` `` / `<leader>bb` | Switch to the last buffer |
| `<leader>,` | Buffer picker |
| `<leader>bj` | Pick a buffer by label |
| `<leader>bd` | Delete buffer |
| `<leader>bD` | Delete buffer and window |
| `<leader>bo` | Delete other buffers |
| `<leader>bl` / `<leader>br` | Delete buffers to the left / right |
| `<leader>bi` | Delete hidden buffers |
| `<leader>bp` / `<leader>bP` | Pin buffer / delete non-pinned |

### Windows (`<leader>w`)

| Key | Action |
|---|---|
| `<C-h/j/k/l>` | Move to left / lower / upper / right window |
| `<leader>-` | Split below |
| `<leader>\|` | Split right |
| `<leader>wd` | Close window |
| `<leader>wm` / `<leader>uZ` | Zoom window (toggle) |
| `<C-Up/Down/Left/Right>` | Resize window |
| `<C-w><Space>` | Window "hydra" mode (repeat window commands) |

### Tabs (`<leader><Tab>`)

| Key | Action |
|---|---|
| `<leader><Tab><Tab>` | New tab |
| `<leader><Tab>]` / `<leader><Tab>[` | Next / previous tab |
| `<leader><Tab>f` / `<leader><Tab>l` | First / last tab |
| `<leader><Tab>d` | Close tab |
| `<leader><Tab>o` | Close other tabs |

### Terminal

| Key | Action |
|---|---|
| `<C-/>` | Toggle terminal (project root) |
| `<leader>ft` / `<leader>fT` | Terminal at project root / cwd |

---

## Git (`<leader>g`)

| Key | Action |
|---|---|
| `<leader>gs` | Git status |
| `<leader>gd` / `<leader>gD` | Diff hunks / diff against origin |
| `<leader>gl` / `<leader>gL` | Git log (root / cwd) |
| `<leader>gf` | History of current file |
| `<leader>gb` | Blame current line |
| `<leader>gS` | Stashes |
| `<leader>gB` / `<leader>gY` | Open line on GitHub / copy its URL |
| `<leader>gi` / `<leader>gI` | GitHub issues (open / all) — needs `gh` |
| `<leader>gp` / `<leader>gP` | GitHub PRs (open / all) — needs `gh` |
| `<leader>gg` | Lazygit — **needs `brew install lazygit`** |
| `]h` / `[h` | Next / previous changed hunk (gitsigns) |
| `<leader>gh…` | Hunk actions: stage, reset, preview, blame (gitsigns) |

---

## Diagnostics & lists

| Key | Action |
|---|---|
| `<leader>xx` | Diagnostics panel (Trouble) |
| `<leader>xX` | Buffer diagnostics (Trouble) |
| `<leader>xq` / `<leader>xQ` | Quickfix list (native / Trouble) |
| `<leader>xl` / `<leader>xL` | Location list (native / Trouble) |
| `<leader>xt` / `<leader>xT` | TODO comments in Trouble |
| `<C-w>d` | Diagnostic under cursor (float) |

---

## UI toggles (`<leader>u`)

| Key | Toggle |
|---|---|
| `<leader>uf` / `<leader>uF` | Format on save (global / buffer) |
| `<leader>uh` | Inlay hints |
| `<leader>ud` | Diagnostics |
| `<leader>uw` | Line wrap |
| `<leader>us` | Spell check |
| `<leader>ul` / `<leader>uL` | Line numbers / relative numbers |
| `<leader>ut` | Sticky function-header context |
| `<leader>ux` | Word-reference highlighting |
| `<leader>ug` | Indent guides |
| `<leader>uG` | Git signs |
| `<leader>uz` | Zen mode |
| `<leader>uZ` | Zoom window |
| `<leader>uD` | Dim inactive code |
| `<leader>uc` | Conceal level |
| `<leader>up` | Auto-pairs |
| `<leader>ua` / `<leader>uS` | Animations / smooth scroll |
| `<leader>uA` | Tab bar |
| `<leader>ub` | Dark / light background |
| `<leader>uC` | Colorscheme picker |
| `<leader>uT` | Treesitter highlighting |
| `<leader>ui` / `<leader>uI` | Inspect highlight / syntax tree under cursor |
| `<leader>un` | Dismiss notifications |
| `<leader>ur` | Redraw / clear highlight |

---

## Sessions, AI & misc

| Key | Action |
|---|---|
| `<leader>qs` | Restore session for this directory |
| `<leader>ql` | Restore last session |
| `<leader>qS` | Pick a session |
| `<leader>qd` | Don't save session on exit |
| `<leader>qq` | Quit all |
| `<leader>ac` | Toggle Claude Code panel |
| `<leader>af` | Focus Claude |
| `<leader>ar` / `<leader>aC` | Resume / continue Claude conversation |
| `<leader>ab` | Add current buffer to Claude's context |
| `<leader>as` (visual) | Send selection to Claude |
| `<leader>aa` / `<leader>ad` | Accept / deny Claude's proposed diff |
| `<leader>.` / `<leader>S` | Scratch buffer / pick scratch buffer |
| `<leader>n` | Notification history |
| `<leader>l` | Lazy plugin manager |
| `<leader>L` | LazyVim changelog |
| `<leader>?` | Buffer-local keymaps |

---

## Plugins and what they do

### Core framework

| Plugin | Purpose |
|---|---|
| **LazyVim** | The distribution: sensible defaults, keymaps and the extras system |
| **lazy.nvim** | Plugin manager (`:Lazy`, `<leader>l`) |
| **snacks.nvim** | Swiss-army knife: file picker, explorer, terminal, notifications, dashboard, scratch buffers, zen mode, git browse, smooth scroll, indent guides |
| **which-key.nvim** | Popup showing available keys after you press a prefix |
| **plenary.nvim**, **nui.nvim**, **nvim-nio**, **async.nvim** | Libraries other plugins depend on |

### LSP, completion, formatting & linting

| Plugin | Purpose |
|---|---|
| **nvim-lspconfig** | Configures language servers (pyright, ruff, json, docker, …) |
| **mason.nvim** | Installs language servers, formatters, linters and debuggers (`:Mason`) |
| **mason-lspconfig.nvim** | Bridges Mason-installed servers into lspconfig |
| **blink.cmp** | Autocompletion engine |
| **friendly-snippets** | Snippet collection for many languages |
| **conform.nvim** | Format-on-save (ruff for Python, rustfmt for Rust) |
| **nvim-lint** | Runs linters that aren't language servers (hadolint, markdownlint) |
| **lazydev.nvim** | Lua completion for editing this Neovim config |
| **SchemaStore.nvim** | JSON/YAML schemas (`package.json`, `pyproject`, GitHub Actions, …) |

### Rust

| Plugin | Purpose |
|---|---|
| **rustaceanvim** | Full rust-analyzer integration: runnables, testables, debuggables, macro expansion, hover actions, clippy |
| **crates.nvim** | In `Cargo.toml`: latest-version hints, crate completion, upgrade actions |

### Python

| Plugin | Purpose |
|---|---|
| **venv-selector.nvim** | Pick a conda env / virtualenv; LSP, tests, debugger and terminals follow it |
| **nvim-dap-python** | Python debug adapter config (debugpy), debug test method/class |
| **neotest-python** | pytest adapter for the test runner |

### Debugging & testing

| Plugin | Purpose |
|---|---|
| **nvim-dap** | Debug Adapter Protocol client: breakpoints, stepping |
| **nvim-dap-ui** | Debug UI: variables, watches, stack, console panels |
| **nvim-dap-virtual-text** | Shows variable values inline while debugging |
| **mason-nvim-dap.nvim** | Auto-installs debug adapters through Mason |
| **neotest** | Test runner UI: run nearest/file/all, inline pass/fail, watch mode |

### Syntax & text objects

| Plugin | Purpose |
|---|---|
| **nvim-treesitter** | Accurate syntax highlighting, indentation and code understanding |
| **nvim-treesitter-textobjects** | `]f` / `]c` / `]a` jumps between functions, classes, parameters |
| **nvim-treesitter-context** | Sticky header showing the function/class you're inside |
| **nvim-ts-autotag** | Auto-close and rename HTML/JSX tags |
| **ts-comments.nvim** | Correct comment strings in mixed-language files |
| **mini.ai** | Extra text objects (`af`, `ia`, `iq`, …) |

### Editing

| Plugin | Purpose |
|---|---|
| **mini.pairs** | Auto-close brackets and quotes |
| **mini.surround** | Add / delete / replace surroundings (`gsa`, `gsd`, `gsr`) |
| **mini.move** | Move lines and selections with Option+hjkl |
| **yanky.nvim** | Yank history and smarter paste |
| **dial.nvim** | Smarter `<C-a>` / `<C-x>` (booleans, dates, operators) |
| **inc-rename.nvim** | Rename with live preview across the file |
| **refactoring.nvim** | Extract function/variable, inline variable, debug prints |
| **neogen** | Generate docstrings / doc comments (`<leader>cn`) |
| **flash.nvim** | Jump anywhere on screen with labels (`s`) |
| **grug-far.nvim** | Project-wide search & replace UI (`<leader>sr`) |

### Navigation

| Plugin | Purpose |
|---|---|
| **harpoon** | Pin a handful of files and jump to them instantly |
| **aerial.nvim** | Symbol outline sidebar (`<leader>cs`) |
| **vim-illuminate** | Highlights other uses of the word under the cursor; `]]` / `[[` to jump |
| **persistence.nvim** | Saves and restores sessions per directory |

### UI

| Plugin | Purpose |
|---|---|
| **bufferline.nvim** | Tab bar of open buffers |
| **lualine.nvim** | Status line (mode, git branch, diagnostics, active venv) |
| **noice.nvim** | Nicer command line, messages and LSP progress |
| **mini.icons** | File type icons |
| **todo-comments.nvim** | Highlights `TODO` / `FIXME` / `HACK` and lists them |
| **trouble.nvim** | Pretty diagnostics / quickfix / references panels |
| **gitsigns.nvim** | Git change markers in the gutter, hunk staging, line blame |
| **tokyonight.nvim** (default), **catppuccin** | Colorschemes (`<leader>uC` to switch) |

### Other languages & tools

| Plugin | Purpose |
|---|---|
| **render-markdown.nvim** | Renders Markdown nicely inside the buffer |
| **markdown-preview.nvim** | Live Markdown preview in the browser |
| **claudecode.nvim** | Claude Code integration (`<leader>a`) |

### Enabled LazyVim extras (`lazyvim.json`)

`ai.claudecode` · `coding.mini-surround` · `coding.neogen` · `coding.yanky` · `dap.core` ·
`editor.aerial` · `editor.dial` · `editor.harpoon2` · `editor.illuminate` · `editor.inc-rename` ·
`editor.mini-move` · `editor.refactoring` · `lang.docker` · `lang.json` · `lang.markdown` ·
`lang.python` · `lang.rust` · `lang.toml` · `lang.typescript` · `test.core` · `ui.treesitter-context`

Manage them interactively with `:LazyExtras` (press `x` to toggle).

---

## Tools installed via Mason

| Tool | Kind | Used for |
|---|---|---|
| pyright | LSP | Python types, completion, go-to-definition |
| ruff | LSP / formatter / linter | Python linting, formatting, import sorting |
| debugpy | Debugger | Python debugging |
| codelldb | Debugger | Rust debugging |
| taplo | LSP | TOML (`Cargo.toml`, `pyproject.toml`) |
| vtsls | LSP | TypeScript / JavaScript |
| js-debug-adapter | Debugger | JavaScript / TypeScript debugging |
| json-lsp | LSP | JSON |
| dockerfile-language-server, docker-compose-language-service | LSP | Docker |
| hadolint | Linter | Dockerfiles |
| marksman | LSP | Markdown |
| markdownlint-cli2, markdown-toc | Linter / tool | Markdown |
| lua-language-server, stylua | LSP / formatter | Lua (this config) |
| shfmt | Formatter | Shell scripts |
| tree-sitter-cli | Tool | Building Treesitter parsers |

**rust-analyzer**, **rustfmt** and **clippy** come from `rustup`, not Mason.

---

## Notes & gotchas

- **`<leader>r` is refactoring**, so run/build commands live under `<leader>m`.
- **Yank history after visual paste:** because visual `p` is remapped to keep your yank, `[y` / `]y`
  cycling only works after a normal-mode `p`.
- **Rust `<leader>cR`** is "Rename File" (LazyVim's global LSP key wins over rustaceanvim's code
  action there). Use `<leader>ca` for Rust code actions.
- **`<leader>mi`** needs `ipython` installed in the selected environment.
- **`<leader>gg`** needs lazygit (`brew install lazygit`); GitHub issue/PR pickers need `gh`.
- **Picking an environment:** open a `.py` file, press `<leader>cv`, and choose. The choice is
  cached per project, so you only do it once.
- **Updating:** `:Lazy sync` updates plugins; `:MasonUpdate` / `<leader>cm` then `U` updates tools.
- **Health check:** `:checkhealth` or `:LazyHealth` if something misbehaves.- **Backup** of the config before these changes: `~/.config/nvim.backup-20260927-180956`.
