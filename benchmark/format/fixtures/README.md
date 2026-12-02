---
title: "Format Gate Fixtures"
description: "The planted cases the output format gate must flag or pass."
trigger_phrases:
  - "format gate fixtures"
---

# Fixtures

> The planted cases the output format gate must flag or pass.

---

## 1. OVERVIEW

Each file plants one case for `../validate-output-format.cjs`. The name says the rule and the outcome. A `-violation` file must fail, a `-silent` file must pass and an `-exempt` file must pass because the rule allows that shape. `../run_fixtures.sh` names every file it runs, so an unnamed file is never read.

---

## 2. USAGE

Run every case from the repository root:

```bash
bash benchmark/format/run_fixtures.sh
```

Expected output: `PASSED all format-validator fixtures` on the last line.

Add a fixture with the rule name and its outcome, then add its `check` line to `run_fixtures.sh`.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../README.md`](../README.md) | The output format gate |
