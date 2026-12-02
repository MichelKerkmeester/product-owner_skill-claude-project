---
title: "sk-create-figjam Changelog"
description: "Release notes for the sk-create-figjam packet, one file per version."
trigger_phrases:
  - "sk-create-figjam changelog"
  - "sk-create-figjam release notes"
version: 1.0.0.0
---

# Changelog

> Release notes for the sk-create-figjam packet, one file per version.

---

## 1. OVERVIEW

Each release gets one file named after its version. The folder holds 23 releases, from [`v1.0.0.0.md`](./v1.0.0.0.md) to [`v1.0.22.0.md`](./v1.0.22.0.md). The files follow `sk-create-changelog` in the Skilled repository: a short summary, a list of changes and an upgrade note.

---

## 2. USAGE

Add a file for each release with the next version number. Check the shape from the Skilled repository root:

```bash
python3 .skilled/skills/sk-doc/sk-create-changelog/scripts/check_changelog_shape.py "<path to this folder>"/v*.md
```

Expected output: one `PASS` line per file and `fail=0` in the summary.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../README.md`](../README.md) | The README of the folder these notes cover |
| Skilled | The framework whose changelog standard these files follow |
