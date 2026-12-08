#!/usr/bin/env bash
# Use MCP for interactive sizing/discovery, then switch to @outboundsystem/cli for zero-token bulk exports.
npx @outboundsystem/cli login
npx @outboundsystem/cli estimate --title "VP Sales" --industry "Software Development" --country "United States" --min-employees 50 --verified --has-cell
npx @outboundsystem/cli search people --title "VP Sales" --industry "Software Development" --country "United States" --min-employees 50 --verified --has-cell --out vp-sales-us.csv
