#!/usr/bin/env bash
# ───────────────────────────────────────────────────────────────
# COMPONENT: ROUTE CONTRACT GATE
# ───────────────────────────────────────────────────────────────
# Deterministic route-contract gate.
#
# Three checks run, and the gate fails if any one of them does.
#
# The language check is the floor under the Output Language rule. It pins which
# language a request gets and when one question comes first, so no change can
# quietly send an English request to another language's files.
#
# The fixture manifest is the regression oracle for the executable route
# contract: the same command must fail on a naive substring/keyword-first
# router (which would bind $document to DOC, or match bug inside debugging)
# and pass on the exact-token, word-boundary one.
#
# The differential harness is the anti-drift oracle. It lifts the Smart Router
# pseudocode out of the skill document, executes it, and proves the contract
# agrees with it on tables, on each detection layer and on the whole route
# object. Fixtures alone cannot catch prose and code drifting together in the
# same wrong direction, and this catches it.
#
# Exit Codes:
#   0 - Every check passed
#   1 - At least one check failed
#   2 - The run was refused before anything was checked
# Deliberately omit -e so every check runs and their statuses can be combined.
set -uo pipefail
cd "$(dirname "$0")" || exit 2

status=0
python3 ../language/language_switch.py || status=1
python3 route_contract.py fixtures.json || status=1
python3 differential.py || status=1
exit "$status"
