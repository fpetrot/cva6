#!/bin/bash
source ./cook-env.sh
#for target in summit_pinea summit_scia; do
for target in summit_pizpalue summit_matterhorn; do
    bits=$(grep -m 1 mabi config/target/$target/isa.yml|sed -e "s/[^[:digit:]]*//g")
    ./cook.py verilator-testharness-comp --target $target
    for exe in $(ls -d build/$target/compile/*); do
        if [[ ($src =~ "64" && $bits -ne 64) || ($src =~ "32" && $bits -ne 32) ]] ; then
            continue;
        fi
        ./cook.py verilator-testharness-run --target $target --testname ${exe##*/}
    done
done
