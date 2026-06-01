#!/bin/sh

set -e

ps aux|grep udpipe2_server

LANG=hungarian
LANGMODEL=hungarian-ud-2.17-220711:hu:hun
TOKENIZER=hu_szeged
MODEL=hu_szeged-ud-2.17-251125.model

(
    cd /bigdisk/garabik/udpipe/udpipe
    source /bigdisk/garabik/udpipevenv/bin/activate
    python3 udpipe2_server.py 8001 --logfile udpipe2_server.log --threads=4 $LANG $LANGMODEL models-2.17/$MODEL $TOKENIZER 'https://ufal.mff.cuni.cz/udpipe/2/models#universal_dependencies_217_models'
) &

