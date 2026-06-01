#!/bin/sh

set -e

ps aux|grep udpipe2_server

LANG=german
LANGMODEL=german-ud-2.17-220711:de:deu
TOKENIZER=de_gsd
MODEL=de_gsd-ud-2.17-251125.model

(
    cd /bigdisk/garabik/udpipe/udpipe
    source /bigdisk/garabik/udpipevenv/bin/activate
    python3 udpipe2_server.py 8001 --logfile udpipe2_server.log --threads=4 $LANG $LANGMODEL models-2.17/$MODEL $TOKENIZER 'https://ufal.mff.cuni.cz/udpipe/2/models#universal_dependencies_217_models'
) &

