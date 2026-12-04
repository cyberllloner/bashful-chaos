<div align="center">

<br />

# 🤝 Contributing to Bashful Chaos

<p>
  <a href="README.md">← Back to README</a> •
  <a href="#guidelines">Guidelines</a> •
  <a href="#workflow">Workflow</a> •
  <a href="#checklist">Checklist</a>
</p>

<br />

</div>

---

<a id="guidelines"></a>

## ✨ What Makes a Great Script?

> *"Line count and code complexity do not matter here; uniqueness and creativity do."*

If your script brings a fresh, fun, and original twist to the terminal, it belongs in `bashful-chaos`, whether it is **5 lines or 50 lines**. Keep these core principles in mind:

| Principle | What It Means |
| :--- | :--- |
| **Original and Unique** | Your idea and behavior should be meaningfully different from scripts already in `scripts/`. |
| **Creative Over Complex** | Simple, readable Bash with a clever idea beats dense, overly engineered shell gymnastics every time. |
| **Small and Single File** | Each contribution must live in a single `.sh` file inside `scripts/` and work in common Bash environments. |
| **Friendly and Harmless** | Playful, weird, and entertaining scripts are encouraged; destructive commands, prank traps, or unsafe system changes are strictly off limits. |
| **Properly Credited** | Always credit the real author of the script. If you wrote it, credit yourself; if you adapted someone else's work, credit that person instead and make sure their license allows reuse. |

---

<a id="workflow"></a>

## 🛠️ How to Contribute

### 1. Fork and Clone
Fork the repository to your GitHub account, then clone your fork locally:

```bash
git clone https://github.com/<your-username>/bashful-chaos.git
cd bashful-chaos/scripts
```

### 2. Choose a Unique, Descriptive Name
Pick a clear filename in lowercase with hyphens, ending in `.sh`, inside `scripts/`:
- ✅ `scripts/coffee-timer.sh`, `scripts/excuse-gen.sh`, `scripts/mood-check.sh`
- ❌ `scripts/script1.sh`, `scripts/test.sh`, `scripts/my_cool_script_final.sh`

### 3. Add the Attribution Header
Write one small Bash script and place this attribution header directly below the `#!/bin/bash` shebang. Replace the placeholder values with the real author's name and GitHub link, whether that is you or the person whose work you adapted:

```bash
#!/bin/bash

# Author: Your Name
# GitHub: https://github.com/your-username
```

### 4. Test in a Safe Environment
Make your script executable and run it locally to confirm it works cleanly without unintended side effects:

```bash
chmod +x your-script.sh
./your-script.sh
```

### 5. Open a Pull Request
Commit your changes and open a Pull Request using this exact title format:

```text
script-name.sh: short one sentence description of the script.
```

**Example:**
```text
coffee-timer.sh: displays a playful countdown while your coffee brews.
```

---

<a id="checklist"></a>

## ✅ Pre Submission Checklist

Before submitting your Pull Request, double check that:

- [ ] The idea and script are original and distinct from existing work in `scripts/`.
- [ ] The script is small, focused, and easy to read (creativity and uniqueness over complexity).
- [ ] It uses a single `.sh` file inside `scripts/` and runs in common Bash environments.
- [ ] It is friendly, safe, and completely harmless to execute.
- [ ] The attribution header names the real author and links their real GitHub profile, with no placeholder text left behind.
- [ ] The PR title follows `script-name.sh: short one sentence description of the script.`
