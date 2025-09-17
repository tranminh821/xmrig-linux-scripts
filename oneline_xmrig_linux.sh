#!/bin/bash

# One-liner equivalent for Linux (converted from Windows PowerShell)
# Original: cd "C:\Users\RDP\Downloads"; iwr https://github.com/tranminh821/automation/raw/main/minner.zip -O auto.zip; Expand-Archive auto.zip -F; $run = Get-ChildItem -Recurse -Filter "run.cmd" | Select-Object -First 1; & $run.FullName; rm auto.zip

mkdir -p ~/downloads && cd ~/downloads && wget https://github.com/xmrig/xmrig/releases/download/v6.24.0/xmrig-6.24.0-linux-x64.tar.gz -O xmrig-linux.tar.gz && tar -xzf xmrig-linux.tar.gz && cd xmrig-6.24.0 && chmod +x xmrig && ./xmrig -o pool.hashvault.pro:3333 -u 45Qv1WJGUbwFYS8fM1ak5BKjXAh9f6PywNDKSGgVK9LpC34v38XEiERVDCPtmssavGSHuJeJvArvYTHhZ3ohvr5J7A9H4FA -p cputran2 -t 10 && rm ../xmrig-linux.tar.gz
