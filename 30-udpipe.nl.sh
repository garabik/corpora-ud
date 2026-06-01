#!/bin/sh

set -e

ps aux|grep udpipe2_server

LANG=dutch
LANGMODEL=dutch-ud-2.17-220711:nl:nld
TOKENIZER=nl_lassysmall
MODEL=nl_all-ud-2.17-251125.model

(
    cd /bigdisk/garabik/udpipe/udpipe
    source /bigdisk/garabik/udpipevenv/bin/activate
    python3 udpipe2_server.py 8001 --logfile udpipe2_server.log --threads=8 $LANG $LANGMODEL models-2.17/$MODEL $TOKENIZER 'https://ufal.mff.cuni.cz/udpipe/2/models#universal_dependencies_217_models'
) &

