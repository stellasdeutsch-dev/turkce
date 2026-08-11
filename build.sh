#!/bin/sh
# Собирает index.html для GitHub Pages из turkce.html.
# turkce.html — фрагмент без <head>: в таком виде он публикуется как Artifact.
# Здесь к нему добавляется полноценная обвязка документа (charset, viewport, og-теги).
set -e
cd "$(dirname "$0")"

cat > index.html <<'HEAD'
<!doctype html>
<html lang="ru">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Турецкий: падежи и послелоги — разбор на пальцах</title>
<meta name="description" content="Падежные окончания и многозначные послелоги турецкого языка: гармония гласных, шесть падежей, буферы -y- и -n-, ile, için, gibi, kadar, göre, sonra. С пошаговым конструктором.">
<meta name="theme-color" content="#FF6A13">
<meta property="og:type" content="website">
<meta property="og:title" content="Турецкий: падежи и послелоги">
<meta property="og:description" content="Почему eve kadar — это «до дома», а senin kadar — «как ты». Одно и то же слово.">
<meta property="og:locale" content="ru_RU">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><circle cx='50' cy='50' r='48' fill='%232E7DE0'/><circle cx='50' cy='50' r='32' fill='%23fff'/><circle cx='50' cy='50' r='20' fill='%232E7DE0'/><circle cx='50' cy='50' r='9' fill='%230E1A2E'/></svg>">
<style>html,body{margin:0;padding:0}</style>
</head>
<body>
HEAD

# первая строка turkce.html — это <title>, он уже есть в <head> выше
tail -n +2 turkce.html >> index.html

cat >> index.html <<'FOOT'
</body>
</html>
FOOT

echo "index.html собран ($(wc -c < index.html | tr -d ' ') байт)"
