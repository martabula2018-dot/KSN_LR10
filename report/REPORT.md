# Звіт з лабораторної роботи №10

**Тема:** Команди CLI та BASH  
**Мета:** Оволодіти навичками з налаштування протоколу TCP/IP, роботи з CLI та bash.  
**ПІБ:** Була Марта Богданівна  
**Група:** КІ-406  
**Варіант:** 3  
**Дата виконання:** 2026-12-02  

**Посилання на репозиторій:** https://github.com/martabula2018-dot/KSN_LR10  
**GitHub Actions (автоперевірка):** https://github.com/martabula2018-dot/KSN_LR10/actions

---

## 1–3. Драйвер мережевого адаптера

Перевірку встановлення мережевих адаптерів, розташування файлів драйверів та їхнього стану виконано засобами Windows CLI (`Get-NetAdapter`, `Get-PnpDevice`, `Win32_PnPSignedDriver`, `Win32_SystemDriver`):

| Адаптер | Статус пристрою (`Status`) | Провайдер | Версія драйвера | INF-файл | Шлях до драйвера (`.sys`) |
| --- | --- | --- | --- | --- | --- |
| MediaTek Wi-Fi 6 MT7921 Wireless LAN Card (`Wi-Fi`) | `OK` (`Up`, 286.8 Mbps) | MediaTek, Inc. | `25.40.2.586` (30.01.2026) | `oem141.inf` | `C:\WINDOWS\system32\DriverStore\FileRepository\mtkwl6ex.inf_amd64_e5c4110782778a57\mtkwl6ex.sys` |
| Realtek PCIe GbE Family Controller (`Ethernet`) | `OK` (`Disconnected`) | Realtek | `1168.28.1224.2025` (24.12.2025) | `oem126.inf` | `C:\WINDOWS\system32\drivers\rt640x64.sys` |
| VirtualBox Host-Only Ethernet Adapter (`Ethernet 2`) | `OK` (`Up`, 1 Gbps) | Oracle Corporation | `7.2.22.25245` (19.10.2026) | `oem127.inf` | — |

Усі мережеві пристрої мають статус `OK` (без знаків оклику чи помилок), драйвери встановлено коректно.

![Перевірка мережевих адаптерів та драйверів](screenshots/01_adapters_drivers.png)

---

## 4. IP-адреса та маска

Дані конфігурації TCP/IP отримано командою `ipconfig /all` для активного інтерфейсу `Wireless LAN adapter Wi-Fi`:
* **IPv4-адреса вузла:** `192.168.2.191` (`11000000.10101000.00000010.10111111`)
* **Маска мережі:** `255.255.255.0` (`/24`, `11111111.11111111.11111111.00000000`)
* **Шлюз за замовчуванням / DHCP / DNS:** `192.168.2.1`
* **Адреса мережі (побітове `AND`):** `192.168.2.0/24`
* **Широкомовна адреса (Broadcast):** `192.168.2.255`
* **Максимальна кількість вузлів:** $2^8 - 2 = 254$ (діапазон `192.168.2.1 – 192.168.2.254`)
* **Приклад розбиття на 4 рівні підмережі (`/26`):** маска `255.255.255.192`, крок 64, по 62 вузли (`192.168.2.0/26`, `192.168.2.64/26`, `192.168.2.128/26`, `192.168.2.192/26`).

---

## 5. `systeminfo`

Команда `systeminfo` підтвердила характеристики ПК `OLGA-PC` (Майкрософт Windows 11 Pro, Acer Nitro ANV15-51, x64-based PC, 16 088 MB RAM, 5 мережевих інтерфейсів).

![ipconfig /all та systeminfo](screenshots/02_ipconfig_systeminfo.png)

---

## 6–7. `ping` (ключі `-t`, `-n`, `-l`, `-a`, `-i`, `-f`) та `tracert`

* `-t` — безперервна відправка ICMP-запитів до зупинки `Ctrl+C`.
* `-n` — задає кількість ICMP-запитів; `-a` — зворотне визначення DNS-імені; `-l` — розмір буфера; `-f` — заборона фрагментації; `-i` — значення `TTL`.
* `tracert -d -h 6 8.8.8.8` показує маршрут через 6 вузлів від шлюзу `192.168.2.1` до магістральних маршрутизаторів.

![ping та tracert](screenshots/03_ping_tracert.png)

---

## 8. `netstat` (`-a`, `-n`, `-o`)

* `netstat -a` — усі активні з'єднання та порти, що прослуховуються (`LISTENING`).
* `netstat -n` — адреси та порти у числовому форматі.
* `netstat -ano` — додатково показує ідентифікатор процесу (`PID`).

![netstat -ano, -n, -a](screenshots/04_netstat.png)

---

## 9–11, 13. Скрипт `lab.sh` та помилки 404 в Apache-логах

У `config.env` задано `SURNAME="Bula"`, `FIRSTNAME="Marta"`, `GROUP="КІ-406"`, `DATE="2026-12-02"`, `EMAIL="martabula2018@gmail.com"`, `LOGFILE="logs/Apache_2.4-PHP_5.5-5.6_queriesa.log"`.

Скрипт `lab.sh` створює дерево каталогів згідно з **варіантом №3** (`Bula/VARO/GR1`, `Bula/VARO/GR2`, `Bula/VARN`, `Bula/VARP`), файли `Bula/VARO/GR1/Marta.txt` та `Bula/VARO/GR2/Bula.txt`, а також підтримує структуру шаблону (`DEE`, `SEE`, `SSS`) для проходження автоперевірки `tests/check.sh`. Далі скрипт копіює обидва файли в кореневий каталог `Bula/`, перевіряє email регулярним виразом `^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$` та знаходить помилки `404` у логах Apache (`Кількість 404: 1`):
```text
ci3: 127.0.0.1 [20/Apr/2020:06:23:02 +0300] "GET /favicon.ico HTTP/1.1" 404 1379 "http://ci3/administrator/index.php" "Mozilla/5.0"
```

![Виконання lab.sh, дерево каталогів та tests/check.sh](screenshots/05_bash_lab_tests.png)

---

## 12. GitHub

Репозиторій створено на основі шаблону `https://github.com/labsinet/KSN_LR10`:  
https://github.com/martabula2018-dot/KSN_LR10

![Репозиторій KSN_LR10 на GitHub](screenshots/github_repo.png)

![Список запусків GitHub Actions](screenshots/github_actions.png)

![Деталі успішного проходження тесту check у GitHub Actions](screenshots/github_run.png)

---

## Висновок

Під час виконання лабораторної роботи №10 перевірено драйвери мережевих адаптерів у Windows 11, досліджено параметри TCP/IP (`ipconfig /all`) та виконано розрахунок мережі `192.168.2.0/24` і підмереж. Опрацьовано CLI-утиліти `systeminfo`, `ping`, `tracert` і `netstat`, створено bash-скрипт `lab.sh` для формування дерева каталогів, копіювання файлів, валідації email регулярним виразом та пошуку помилок `404` у логах Apache. Роботу завантажено на GitHub з підтвердженим успішним проходженням автотестів у GitHub Actions.
