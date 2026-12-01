#!/usr/bin/env bash
# Лабораторна: дерево каталогів, файли, копіювання, перевірка email, пошук 404
set -euo pipefail
cd "$(dirname "$0")"
source ./config.env

ROOT="$SURNAME"

# 9. Дерево: AAA -> DEE/GR1, SEE, SSS/GR2
mkdir -p "$ROOT/DEE/GR1" "$ROOT/SEE" "$ROOT/SSS/GR2"
printf '%s\n' "$EMAIL" > "$ROOT/DEE/${FIRSTNAME}.txt"
printf 'Група: %s\nДата: %s\n' "$GROUP" "$DATE" > "$ROOT/SSS/${SURNAME}.txt"

# 10. Копіювання файлів у кореневий каталог (AAA)
cp "$ROOT/DEE/${FIRSTNAME}.txt" "$ROOT/SSS/${SURNAME}.txt" "$ROOT/"

# 11. Перевірка email регулярним виразом
EMAIL_REGEX='^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
if grep -Eq "$EMAIL_REGEX" "$ROOT/DEE/${FIRSTNAME}.txt"; then
  echo "Email у файлі $ROOT/DEE/${FIRSTNAME}.txt коректний: $(cat "$ROOT/DEE/${FIRSTNAME}.txt")"
else
  echo "Помилка: у файлі $ROOT/DEE/${FIRSTNAME}.txt не знайдено коректний email" >&2
  exit 1
fi

# 13. Помилки 404 в Apache-логах
PATTERN_404='HTTP/[0-9.]+" 404 '
COUNT_404=$(grep -Ec "$PATTERN_404" "$LOGFILE" || true)
echo "Кількість 404: $COUNT_404"
echo "Повідомлення про помилку 404:"
grep -E "$PATTERN_404" "$LOGFILE" || true
