# CiXu Classroom (词序课堂)

> A **zero-install, single-file, system-restore-proof** English vocabulary quiz & classroom memorization web app built for K-12 and high-school classrooms.

[简体中文](https://www.google.com/search?q=./README.md) | **English**






---

## ✨ Why CiXu Classroom?

Classroom PCs in many schools share three everyday frustrations:
1. **32-bit legacy Windows (e.g., Windows 7) + C-drive system restore**: Installing software is restricted, and browser caches on `C:` are wiped after every reboot—losing class rosters, wrong-answer logs, and progress.
2. **Mixed projector aspect ratios (4:3 / 16:9)**: Generic vocabulary sites have tiny text, ads, or fail when classroom Wi-Fi drops.
3. **High setup friction for teachers**: Every class has differently formatted rosters or grade sheets.

**CiXu Classroom** bundles the entire application and **12 offline wordbooks (19,294 entries)** into a single HTML file paired with a lightweight Windows portable launcher. Drop it onto a **USB drive or D: drive**, and every class record stays intact across reboots.

---

## 🚀 Key Features

- **Universal Drag-and-Drop Roster & Grade Sheet Import**
  - Drag any `.xlsx`, `.csv`, `.tsv`, or `.txt` roster or grade sheet anywhere onto the window.
  - 100% local offline parsing automatically detects the student-name column, filters out summary rows (e.g., averages/totals), and infers the class name from the filename.
  - If total rank/score and English rank/score columns are present, it automatically populates the **Tiered Ladder** and screens students whose English lags behind their overall rank (giving them 3× weighted roll-call priority).
- **Three Classroom Modes**
  - **Live Quiz**: EN→ZH, ZH→EN, or mixed mode; custom word-index ranges (with Apple-style frosted-glass auto-expanding number inputs); weighted student roll-call reel; wrong-answer log; and tiered leaderboard.
  - **Pre-Class 3×3 Flashcard Grid**: Large, bold flip-cards designed for classroom projectors (`1–9` to flip individual cards, `Space` to flip all, plus auto-play mode).
  - **Bookshelf**: Visual progress tracker across all 12 wordbooks.
- **3-Tier Real-Human Pronunciation + Background Preloading**
  - Priority chain: **Local `audio/` offline MP3 → Online dictionary human voice (US / UK toggle) → Local Windows TTS fallback**.
  - When a quiz range is selected, the next 45 words are preloaded silently in the background so **EN→ZH questions auto-pronounce with zero latency** on every word switch—completely eliminating robotic Windows 7 TTS voices.
- **C-Drive Restore Immunity**
  - Launching via `双击启动_词序通用版.bat` redirects Edge / Chrome / 360 Chrome (or a local portable browser in `browser/`) to store all data in `./browser_data/`, completely isolated from `C:`. One-click JSON export/import is also built in.
- **Interactive First-Time Onboarding**
  - New teachers are greeted by a smooth frosted-glass spotlight tour walking them through roster import, wordbook selection, range controls, and audio settings (replayable anytime via the topbar guide button).

---

## 📚 Built-in Wordbooks (12 Books · 19,294 Entries)

| Category | Wordbook | Entries | Highlights |
| :--- | :--- | :---: | :--- |
| **PEP High School** | PEP Book 1 (必修一) | 325 | Unit tags, IPA & Chinese definitions |
| **PEP High School** | PEP Book 2 (必修二) | 346 | Unit tags, IPA & Chinese definitions |
| **PEP High School** | PEP Book 3 (必修三) | 389 | Unit tags, IPA & Chinese definitions |
| **PEP High School** | PEP Selective 1 (选必一) | 341 | Unit tags, IPA & Chinese definitions |
| **PEP High School** | PEP Selective 2 (选必二) | 305 | Unit tags, IPA & Chinese definitions |
| **PEP High School** | PEP Selective 3 (选必三) | 294 | Unit tags, IPA & Chinese definitions |
| **PEP High School** | PEP Selective 4 (选必四) | 291 | Unit tags, IPA & Chinese definitions |
| **Exam Prep** | Gaokao High-Freq 688 | 688 | Exam frequency, examples & collocations |
| **Exam Prep** | High School Curriculum 2997 | 2,997 | Curriculum `*` / `**` level markers |
| **CEFR Graded** | The Oxford 3000 (CEFR A1–B2) | 3,306 | Color-coded `CEFR A1 / A2 / B1 / B2` badges |
| **CEFR Graded** | The Oxford 5000 (CEFR B2–C1) | 2,012 | Color-coded `CEFR B2 / C1` badges |
| **Exam Prep** | IELTS High-Freq 8000 | 8,000 | Academic & advanced vocabulary |

---

## 📦 Quick Start

1. Download the latest portable archive from **Releases** and extract it to a **USB drive or D: drive** (any non-restored partition).
2. Double-click `双击启动_词序通用版.bat` (press `F11` for full-screen classroom projection).
3. Drag your class roster or grade sheet (`.xlsx` / `.csv` / `.txt`) anywhere into the window to start teaching immediately.

### Folder Layout

```text
cixu-classroom/
├── cixu_universal.html        # Single-file web app (UI, logic & 12 offline wordbooks)
├── 双击启动_词序通用版.bat     # Portable Windows 7/10/11 launcher (bypasses C: restore)
├── audio/                     # [Optional] Local offline MP3s (e.g. personal.mp3)
├── browser_data/              # Auto-created on first run to persist rosters & logs
└── 使用说明.txt               # Quick-start guide for teachers
```

---

## 🤝 Contributing

Contributions from teachers and developers are warmly welcome—whether bug reports for older classroom PCs, new textbook wordlists, or UI improvements. Please see [CONTRIBUTING.md](https://www.google.com/search?q=./CONTRIBUTING.md) before opening a PR, and **never upload real student names or grades** in issues or commits.

---

## 📄 License & Copyright Notice

- **Source Code** (HTML / CSS / JavaScript / batch launcher) is licensed under the **[MIT License](https://www.google.com/search?q=./LICENSE)**.
- **Embedded Wordlists**: The compiled PEP textbook lists, Gaokao lists, and Oxford 3000 / 5000 CEFR wordlists are included strictly for personal study and non-commercial classroom teaching. All original wordlist rights belong to their respective publishers (e.g., People's Education Press, Oxford University Press). Please open an issue if any content needs adjustment or removal.
