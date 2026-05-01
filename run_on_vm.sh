#!/bin/bash
sshpass -p '1' ssh -o StrictHostKeyChecking=no -p 2222 vboxuser@172.20.96.1 "$@"
