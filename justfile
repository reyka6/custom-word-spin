set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

default:
    @just --list

list:
    bash bin/custom-word-spin list

# 가짜 HOME에서 설치·고르기·되돌리기를 돌린다 (jq 필요, 실제 설정은 안 건드림)
test:
    bash tests/smoke.sh

verify:
    node -e "const fs=require('fs'),p=require('path');const files=[];const walk=d=>{for(const f of fs.readdirSync(d)){const x=p.join(d,f);fs.statSync(x).isDirectory()?walk(x):x.endsWith('.json')&&files.push(x)}};walk('themes');files.forEach(f=>JSON.parse(fs.readFileSync(f,'utf8')));console.log('themes OK',files.length)"
