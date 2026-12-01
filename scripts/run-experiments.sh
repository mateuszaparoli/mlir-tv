#!/usr/bin/env bash
set -uo pipefail

cd "$(dirname "$0")/.."

BIN="${MLIR_TV_BIN:-./build/mlir-tv}"

if [[ ! -x "$BIN" ]]; then
    echo "Executable not found: $BIN" >&2
    exit 1
fi

mkdir -p results/logs

CSV="results/experiments.csv"

echo "case,trees,smt_result,feasible_inputs,solver_time_ms,original_result,intermediate_timeout,exit_code,log" > "$CSV"

run_case() {
    local name="$1"
    local source="$2"
    local target="$3"
    local trees="$4"
    local expected="$5"
    local log="results/logs/${name}.log"

    echo "Running: $name"

    "$BIN" "$source" "$target" \
        --use-concrete-fp \
        --smt-to=5000 > "$log" 2>&1

    local status=$?

    # Extract observed results from the complete MLIR-TV log.
    local smt feasible trees_observed time_ms original timeout_seen

    smt=$(sed -n 's/^\[TP\] SMT Result = //p' "$log" | tail -n 1)
    feasible=$(sed -n 's/^\[TP\] Feasible inputs = //p' "$log" | tail -n 1)
    trees_observed=$(sed -n 's/^\[TP\] Trees = //p' "$log" | tail -n 1)
    time_ms=$(sed -n 's/^\[TP\] Solver Time = \([0-9]*\) ms$/\1/p' "$log" | tail -n 1)

    if grep -q '^== Result: Return value mismatch' "$log"; then
        original="Mismatch"
    elif grep -q '^== Result: correct' "$log"; then
        original="Correct"
    else
        original="Unknown"
    fi

    if grep -q '^== Result: timeout' "$log"; then
        timeout_seen="yes"
    else
        timeout_seen="no"
    fi

    echo "$name,$trees_observed,$smt,$feasible,$time_ms,$original,$timeout_seen,$status,$log" >> "$CSV"

    if [[ "$trees_observed" != "$trees" ||
          "$smt" != "$expected" ||
          "$feasible" != "SAT" ||
          "$original" == "Unknown" ]]; then
        echo "WARNING: unexpected or missing result for $name" >&2
    fi


    echo "Exit code: $status"
    echo "Log: $log"
}

DIR="tests/associativity"

run_case "3-right" \
    "$DIR/reduction-reassoc.src.mlir" \
    "$DIR/reduction-symbolic.tgt.mlir" \
    2 UNSAT

run_case "3-invalid" \
    "$DIR/reduction-reassoc.src.mlir" \
    "$DIR/reduction-outside.tgt.mlir" \
    2 SAT

run_case "4-left" \
    "$DIR/reduction-init-one.src.mlir" \
    "$DIR/reduction-four-left.tgt.mlir" \
    5 UNSAT

run_case "4-right" \
    "$DIR/reduction-init-one.src.mlir" \
    "$DIR/reduction-four-right.tgt.mlir" \
    5 UNSAT

echo "All executions completed."
echo "Results stored in results/"
