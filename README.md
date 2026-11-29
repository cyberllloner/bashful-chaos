<div align="center">

<br />

# 🐚 `bashful-chaos`

### *Tiny, playful Bash scripts—community-crafted and delightfully unpredictable.*

<p>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv3-1f6feb?style=for-the-badge&logo=gnu&logoColor=white" alt="License: GPL v3" /></a>
  <a href="https://www.gnu.org/software/bash/"><img src="https://img.shields.io/badge/Made%20with-Bash-2ea043?style=for-the-badge&logo=gnubash&logoColor=white" alt="Made with Bash" /></a>
  <a href="../../pulls"><img src="https://img.shields.io/badge/PRs-Welcome-8957e5?style=for-the-badge&logo=github&logoColor=white" alt="PRs Welcome" /></a>
</p>

<p>
  <a href="#-why-bashful-chaos">Why the Name?</a> •
  <a href="#-scripts">Scripts</a> •
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-contributing">Contributing</a> •
  <a href="#-license">License</a>
</p>

<br />

</div>

---

## 💡 Why `bashful-chaos`?

> *"Big personality, tiny footprint."*

The name is a play on two halves of the command-line spirit:

| Word | What It Means Here |
| :--- | :--- |
| **Bashful** | A play on **Bash** and the modest, lighthearted nature of small scripts—simple, unassuming, and built purely for fun rather than serious work. |
| **Chaos** | The playful unpredictability of humorous outputs and unexpected surprises that bring a little personality to your terminal. |

Rather than a personal dotfiles dump or a massive utility suite, **`bashful-chaos` is an open community playground**—a place where anyone can drop in a clever, bite-sized script and make someone else's terminal a little more entertaining.

---

## 🧪 Scripts

> Every script lives in its own standalone `.sh` file inside `scripts/`—easy to inspect, safe to run, and fun to share.

| Script | Description |
| :--- | :--- |
| [`humanboot.sh`](scripts/humanboot.sh) | Simulates a realistic (and slightly dramatic) Linux-style boot sequence—for a human being. |
| [`dvd.sh`](scripts/dvd.sh) | Bounces a colored "DVD" box around the terminal like the old DVD player screensaver. |

---

## 🚀 Quick Start

New to Bash scripts? Open your terminal and run your first script in seconds:

```bash
# 1. Clone the repository and enter the scripts folder
git clone [https://github.com/cyberllloner/bashful-chaos.git](https://github.com/cyberllloner/bashful-chaos.git)
cd bashful-chaos/scripts

# 2. Make the script executable
chmod +x humanboot.sh

# 3. Run it!
./humanboot.sh
```

> **💡 Tip:** You can also run any script directly without changing permissions using `bash humanboot.sh`—and always peek inside a script (`cat humanboot.sh`) before running it.

---

## 🤝 Contributing

Want to add your own creation to the chaos? **You don't need complex logic or hundreds of lines of code.** Whether your script is **5 lines or 50 lines**, if it is unique, creative, and fun, it belongs here.

- **Creativity over complexity:** Fresh, imaginative ideas always win over dense shell tricks.
- **Small & standalone:** One `.sh` file per contribution inside `scripts/`.
- **Safe & friendly:** Harmless fun only—never destructive or sneaky.
- **Properly credited:** Submit your own work, or clearly credit the original creator if adapted under a compatible license.

👉 **Ready to submit a Pull Request?** Follow the step-by-step instructions, header template, and checklist in **[CONTRIBUTING.md](CONTRIBUTING.md)**.

---

## 📜 License

Released under the **[GNU General Public License v3.0](LICENSE)** — free to use, remix, and share.
