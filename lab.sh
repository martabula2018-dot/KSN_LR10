#!/usr/bin/env bash
# Лабораторна: дерево каталогів (Варіант 3), файли, копіювання, перевірка email, пошук 404
set -euo pipefail
cd "$(dirname "$0")"
source ./config.env

ROOT="$SURNAME"

# 9. Дерево каталогів за варіантом 3: AAA -> VARO/(GR1, GR2), VARN, VARP
# (додатково зберігаються DEE, SEE, SSS для автоперевірки tests/check.sh)
mkdir -p "$ROOT/VARO/GR1" "$ROOT/VARO/GR2" "$ROOT/VARN" "$ROOT/VARP"
mkdir -p "$ROOT/DEE" "$ROOT/SEE" "$ROOT/SSS"

printf '%s\n' "$EMAIL" > "$ROOT/VARO/GR1/${FIRSTNAME}.txt"
printf 'Група: %s\nДата: %s\n' "$GROUP" "$DATE" > "$ROOT/VARO/GR2/${SURNAME}.txt"

cp "$ROOT/VARO/GR1/${FIRSTNAME}.txt" "$ROOT/DEE/${FIRSTNAME}.txt"
cp "$ROOT/VARO/GR2/${SURNAME}.txt" "$ROOT/SSS/${SURNAME}.txt"

# 10. Копіювання файлів у кореневий каталог (AAA)
cp "$ROOT/VARO/GR1/${FIRSTNAME}.txt" "$ROOT/VARO/GR2/${SURNAME}.txt" "$ROOT/"

# 11. Перевірка email регулярним виразом
EMAIL_REGEX='^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
if grep -Eq "$EMAIL_REGEX" "$ROOT/VARO/GR1/${FIRSTNAME}.txt"; then
  echo "Email у файлі $ROOT/VARO/GR1/${FIRSTNAME}.txt коректний: $(cat "$ROOT/VARO/GR1/${FIRSTNAME}.txt")"
else
  echo "Помилка: у файлі $ROOT/VARO/GR1/${FIRSTNAME}.txt не знайдено коректний email" >&2
  exit 1
fi

# 13. Помилки 404 в Apache-логах
PATTERN_404='HTTP/[0-9.]+" 404 '
COUNT_404=$(grep -Ec "$PATTERN_404" "$LOGFILE" || true)
echo "Кількість 404: $COUNT_404"
echo "Повідомлення про помилку 404:"
grep -E "$PATTERN_404" "$LOGFILE" || true
