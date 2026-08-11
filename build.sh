#!/bin/sh
# Собирает страницы сайта из фрагментов.
# Фрагменты (turkce.html, rod.html) идут без <head>: в таком виде они публикуются как Artifact.
# Здесь к каждому добавляется полноценная обвязка документа.
set -e
cd "$(dirname "$0")"

# page <фрагмент> <куда> <title> <description> <og:description> <theme-color>
page() {
  src="$1"; out="$2"; title="$3"; desc="$4"; og="$5"; theme="$6"
  mkdir -p "$(dirname "$out")"
  {
    echo '<!doctype html>'
    echo '<html lang="ru">'
    echo '<head>'
    echo '<meta charset="utf-8">'
    echo '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">'
    echo "<title>$title</title>"
    echo "<meta name=\"description\" content=\"$desc\">"
    echo "<meta name=\"theme-color\" content=\"$theme\">"
    echo '<meta property="og:type" content="website">'
    echo "<meta property=\"og:title\" content=\"$title\">"
    echo "<meta property=\"og:description\" content=\"$og\">"
    echo '<meta property="og:locale" content="ru_RU">'
    echo "<link rel=\"icon\" href=\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><circle cx='50' cy='50' r='48' fill='%232E7DE0'/><circle cx='50' cy='50' r='32' fill='%23fff'/><circle cx='50' cy='50' r='20' fill='%232E7DE0'/><circle cx='50' cy='50' r='9' fill='%230E1A2E'/></svg>\">"
    echo '<style>html,body{margin:0;padding:0}</style>'
    echo '</head>'
    echo '<body>'
    # первая строка фрагмента — <title>, он уже выведен выше
    tail -n +2 "$src"
    echo '</body>'
    echo '</html>'
  } > "$out"
  echo "  $out — $(wc -c < "$out" | tr -d ' ') байт"
}

echo "Сборка:"
page turkce.html index.html \
  "Турецкий: падежи и послелоги — разбор на пальцах" \
  "Падежные окончания и многозначные послелоги турецкого: гармония гласных, шесть падежей, буферы -y- и -n-, ile, için, gibi, kadar, göre, sonra. С пошаговым конструктором." \
  "Почему eve kadar — это «до дома», а senin kadar — «как ты». Одно и то же слово." \
  "#FF6A13"

page rod.html rod/index.html \
  "Турецкий: нет рода и артиклей" \
  "Почему в турецком языке нет грамматического рода и артиклей: одно слово kedi на все случаи, одно местоимение O, и как обойтись без the при помощи bir, bu и şu." \
  "Какой род у стула, у любви, у собаки? В турецком — никакой. И это кайф." \
  "#1D64F2"

page zamir.html zamir/index.html \
  "Турецкий: личные местоимения" \
  "Ben, sen, o, biz, siz, onlar — шесть личных местоимений турецкого и аффиксы сказуемости: почему местоимение можно выкинуть, что умеет слово o и когда sen превращается в siz." \
  "Шесть слов, минута делов. А потом выясняется, что учить надо хвосты." \
  "#E9A23B"
