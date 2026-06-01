#!/bin/sh

set -e

ps aux|grep udpipe2_server

LANG=basque
LANGMODEL=basque-ud-2.17-220711:eu:eus
TOKENIZER=eu_bdt
MODEL=eu_bdt-ud-2.17-251125.model

(
    cd /bigdisk/garabik/udpipe/udpipe
    source /bigdisk/garabik/udpipevenv/bin/activate
    python3 udpipe2_server.py 8001 --logfile udpipe2_server.log --threads=8 $LANG $LANGMODEL models-2.17/$MODEL $TOKENIZER 'https://ufal.mff.cuni.cz/udpipe/2/models#universal_dependencies_217_models'
) &

