#!/bin/sh

set -e

# 10 min
#time ./15-shuffle.sh slk

# 12h
#time ./20-parse-jsonl.sh slk


annotate_corpora() {
./30-anotbank.sh bul 1200000 bg_btb-ud-2.17-251125-lusus
./30-anotbank.sh cat 1200000 ca_ancora-ud-2.17-251125-lusus
./30-anotbank.sh ces 1200000 cs_pdtc-ud-2.17-251125-lusus
./30-anotbank.sh dan 1200000 da-ddt-ud-2.17-251125-lusus
./30-anotbank.sh deu 1200000 de_gsd-ud-2.17-251125-lusus
./30-anotbank.sh ell 1200000 el_gdt-ud-2.17-251125-lusus
./30-anotbank.sh eus 1200000 eu_bdt-ud-2.17-251125-lusus


./30-anotbank.sh fin 1200000 fi_tdt-ud-2.17-251125-lusus
./30-anotbank.sh fra 1200000 fr_gsd-ud-2.17-251125-lusus
./30-anotbank.sh hun 1200000 hu_szeged-ud-2.17-251125-lusus
./30-anotbank.sh hrv 1200000 hr_set-ud-2.17-251125-lusus


./30-anotbank.sh ita 1200000 it_vit-ud-2.17-251125-lusus
./30-anotbank.sh lit 1200000 lt_hse-ud-2.17-251125-lusus
./30-anotbank.sh lvs 1200000 lv_lvtb-ud-2.17-251125-lusus

./30-anotbank.sh nld 1200000 nl_lassysmall-ud-2.17-251125-lusus
./30-anotbank.sh pol 1200000 pl_pdb-ud-2.17-251125-lusus
./30-anotbank.sh por 1200000 pt_gsd-ud-2.17-251125-lusus


./30-anotbank.sh ron 1200000 ro_rrt-ud-2.17-251125-lusus
./30-anotbank.sh rus 1200000 ru_gsd-ud-2.17-251125-lusus


./30-anotbank.sh slk 1200000 sk_snk-ud-2.17-251125-lusus
./30-anotbank.sh slv 1200000 sl_ssj-ud-2.17-251125-lusus


./30-anotbank.sh spa 1200000 es_gsd-ud-2.17-251125-lusus
./30-anotbank.sh swe 1200000 sv_talbanken-ud-2.17-251125-lusus
./30-anotbank.sh tur 1200000 tr_boun-ud-2.17-251125-lusus

./30-anotbank.sh ukr 1200000 uk_iu-ud-2.17-251125-lusus



}

make_registry() {
./40-make-registry.sh bg_btb-ud-2.17-251125-lusus bul Bulgarian
./40-make-registry.sh bg_btb-ud-2.17-251125-minus bul Bulgarian
./40-make-registry.sh cs_pdtc-ud-2.17-251125-lusus ces Czech
./40-make-registry.sh cs_pdtc-ud-2.17-251125-minus ces Czech
./40-make-registry.sh de_gsd-ud-2.17-251125-lusus deu German
./40-make-registry.sh fi_tdt-ud-2.17-251125-lusus fin Finnish
./40-make-registry.sh fr_gsd-ud-2.17-251125-lusus fra French
./40-make-registry.sh fr_gsd-ud-2.17-251125-minus fra French
./40-make-registry.sh hu_szeged-ud-2.17-251125-lusus hun Hungarian
./40-make-registry.sh it_vit-ud-2.17-251125-lusus ita Italian
./40-make-registry.sh lt_hse-ud-2.17-251125-lusus lit Lithuanian
./40-make-registry.sh nl_lassysmall-ud-2.17-251125-lusus nld Dutch
./40-make-registry.sh pl_pdb-ud-2.17-251125-lusus pol Polish
./40-make-registry.sh pl_pdb-ud-2.17-251125-minus pol Polish
./40-make-registry.sh ro_rrt-ud-2.17-251125-lusus ron Romanian
./40-make-registry.sh sk_snk-ud-2.17-251125-lusus slk Slovak
./40-make-registry.sh sk_snk-ud-2.17-251125-minus slk Slovak
./40-make-registry.sh es_gsd-ud-2.17-251125-lusus spa Spanish
./40-make-registry.sh sv_talbanken-ud-2.17-251125-lusus swe Swedish
./40-make-registry.sh tr_boun-ud-2.17-251125-lusus tur Turkish
}

make_verticals() {
./50-make-vertical.sh bg_btb-ud-2.17-251125-lusus bul Bulgarian
./50-make-vertical.sh cs_pdtc-ud-2.17-251125-lusus ces Czech
./50-make-vertical.sh de_gsd-ud-2.17-251125-lusus deu German
./50-make-vertical.sh fi_tdt-ud-2.17-251125-lusus fin Finnish
./50-make-vertical.sh fr_gsd-ud-2.17-251125-lusus fra French
./50-make-vertical.sh hu_szeged-ud-2.17-251125-lusus hun Hungarian
./50-make-vertical.sh it_vit-ud-2.17-251125-lusus ita Italian
./50-make-vertical.sh lt_hse-ud-2.17-251125-lusus lit Lithuanian
./50-make-vertical.sh nl_lassysmall-ud-2.17-251125-lusus nld Dutch
./50-make-vertical.sh pl_pdb-ud-2.17-251125-lusus pol Polish
./50-make-vertical.sh ro_rrt-ud-2.17-251125-lusus ron Romanian
./50-make-vertical.sh sk_snk-ud-2.17-251125-lusus slk Slovak
./50-make-vertical.sh es_gsd-ud-2.17-251125-lusus spa Spanish
./50-make-vertical.sh sv_talbanken-ud-2.17-251125-lusus swe Swedish
./50-make-vertical.sh tr_boun-ud-2.17-251125-lusus tur Turkish
}

#./50-make-vertical.sh sk_snk-ud-2.17-251125-minus slk Slovak
#./50-make-vertical.sh pl_pdb-ud-2.17-251125-minus pol Polish
#./50-make-vertical.sh fr_gsd-ud-2.17-251125-minus fra French
./50-make-vertical.sh bg_btb-ud-2.17-251125-minus bul Bulgarian

make_registry
#make_verticals
                
