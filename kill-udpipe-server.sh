#!/bin/sh

kill $(ps aux|grep 'python3 udpipe2_server.py 8001'|grep -v grep|awk  '{ print $2 }')

