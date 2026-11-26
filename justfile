set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

default:
    @just --list

list:
    bash bin/custom-word-spin list

verify:
    node -e "const fs=require('fs'),p=require('path');const files=[];const walk=d=>{for(const f of fs.readdirSync(d)){const x=p.join(d,f);fs.statSync(x).isDirectory()?walk(x):x.endsWith('.json')&&files.push(x)}};walk('themes');files.forEach(f=>JSON.parse(fs.readFileSync(f,'utf8')));console.log('themes OK',files.length)"
