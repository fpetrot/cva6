#!/bin/bash
source ./cook-env.sh
#for target in summit_pinea summit_scia; do
for target in summit_pizpalue summit_matterhorn; do
    bits=$(grep -m 1 mabi config/target/$target/isa.yml|sed -e "s/[^[:digit:]]*//g")
    for src in verif/tests/custom/Zcmp/*.S; do
        if [[ ($src =~ "64" && $bits -ne 64) || ($src =~ "32" && $bits -ne 32) ]] ; then
            continue;
        fi
        ./cook.py sw-compile --target $target \
                  --toolchain gcc-14 --options nostdlib \
                  --inc verif/tests/custom/env \
                  --linker verif/tests/custom/Zcmp/link.ld \
                  --out $(basename ${src##*/} .S)$bits \
                  $src
    done
done
