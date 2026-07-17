#!/bin/bash

RED="192.168.1"
PING_OK=0


for i in {1..255}
do
  IP="$RED.$i"

  ping -c 1 -W 3 $IP > /dev/null
  resultado=$?

  if [ $resultado -eq 0 ]
  then
    echo "[ * ] Ping correctamente a $IP"
    ((PING_OK++))
  else
    continue
  fi

done

echo "total de IP encontrados: $PING_OK"




