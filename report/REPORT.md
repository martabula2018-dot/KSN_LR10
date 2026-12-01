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

Перевірку встановлення мережевих адаптерів, розташування файлів драйверів та їхнього стану виконано засобами Windows CLI (`Get-NetAdapter`, `Win32_PnPSignedDriver`, `Get-PnpDevice`, `Win32_SystemDriver`):

| Адаптер | Статус пристрою (`Status`) | Провайдер | Версія драйвера | INF-файл | Шлях до драйвера (`.sys`) |
| --- | --- | --- | --- | --- | --- |
| MediaTek Wi-Fi 6 MT7921 Wireless LAN Card (`Wi-Fi`) | `OK` (`Up`, 286.8 Mbps) | MediaTek, Inc. | `25.40.2.586` (30.01.2026) | `oem141.inf` | `C:\WINDOWS\system32\DriverStore\FileRepository\mtkwl6ex.inf_amd64_e5c4110782778a57\mtkwl6ex.sys` |
| Realtek PCIe GbE Family Controller (`Ethernet`) | `OK` (`Disconnected`) | Realtek | `1168.28.1224.2025` (24.12.2025) | `oem126.inf` | `C:\WINDOWS\system32\drivers\rt640x64.sys` |
| VirtualBox Host-Only Ethernet Adapter (`Ethernet 2`) | `OK` (`Up`, 1 Gbps) | Oracle Corporation | `7.2.22.25245` (19.10.2026) | `oem127.inf` | — |

Усі мережеві пристрої мають статус `OK` (без знаків оклику чи помилок), що свідчить про коректне встановлення драйверів і відсутність апаратних конфліктів.

---

## 4. IP-адреса та маска

Дані конфігурації TCP/IP отримано командою `ipconfig /all` для активного інтерфейсу `Wireless LAN adapter Wi-Fi`:

```text
Wireless LAN adapter Wi-Fi:

   Connection-specific DNS Suffix  . : lan
   Description . . . . . . . . . . . : MediaTek Wi-Fi 6 MT7921 Wireless LAN Card
   Physical Address. . . . . . . . . : 70-08-94-EC-92-73
   DHCP Enabled. . . . . . . . . . . : Yes
   Autoconfiguration Enabled . . . . : Yes
   IPv4 Address. . . . . . . . . . . : 192.168.2.191(Preferred)
   Subnet Mask . . . . . . . . . . . : 255.255.255.0
   Default Gateway . . . . . . . . . : 192.168.2.1
   DHCP Server . . . . . . . . . . . : 192.168.2.1
   DNS Servers . . . . . . . . . . . : fdac:56e2:90ff::1
                                       192.168.2.1
   NetBIOS over Tcpip. . . . . . . . : Enabled
```

### Розрахунок параметрів мережі та маски підмережі

* **IPv4-адреса вузла:** `192.168.2.191` (`11000000.10101000.00000010.10111111`)
* **Маска мережі:** `255.255.255.0` (`/24`, `11111111.11111111.11111111.00000000`)
* **Адреса мережі (побітове `AND`):** `192.168.2.0/24` (`11000000.10101000.00000010.00000000`)
* **Широкомовна адреса (Broadcast):** `192.168.2.255`
* **Кількість бітів для вузлів ($h$):** $32 - 24 = 8$ біт
* **Максимальна кількість адрес вузлів:** $2^8 - 2 = 254$ (діапазон `192.168.2.1 – 192.168.2.254`)
* **Приклад розбиття на 4 рівні підмережі (додатково 2 біти мережі → `/26`):**
  * Крок підмереж: $256 - 192 = 64$, нова маска `255.255.255.192` (`/26`), по $2^6 - 2 = 62$ вузли в кожній підмережі (`192.168.2.0/26`, `192.168.2.64/26`, `192.168.2.128/26`, `192.168.2.192/26`).

---

## 5. `systeminfo`

Фрагмент виводу команди `systeminfo`:

```text
Host Name:                     OLGA-PC
OS Name:                       Майкрософт Windows 11 Pro
OS Version:                    10.0.26300 N/A Build 26300
OS Manufacturer:               Microsoft Corporation
OS Configuration:              Standalone Workstation
System Manufacturer:           Acer
System Model:                  Nitro ANV15-51
System Type:                   x64-based PC
Processor(s):                  1 Processor(s) Installed.
                               [01]: Intel64 Family 6 Model 186 Stepping 2 GenuineIntel ~2100 Mhz
Time Zone:                     (UTC+02:00) Helsinki, Kyiv, Riga, Sofia, Tallinn, Vilnius
Total Physical Memory:         16 088 MB
Domain:                        WORKGROUP
Network Card(s):               5 NIC(s) Installed.
                               [01]: Realtek PCIe GbE Family Controller
                                     Connection Name: Ethernet
                                     Status:          Media disconnected
                               [02]: MediaTek Wi-Fi 6 MT7921 Wireless LAN Card
                                     Connection Name: Wi-Fi
                                     DHCP Enabled:    Yes
                                     DHCP Server:     192.168.2.1
                                     IP address(es)
                                     [01]: 192.168.2.191
                               [03]: Bluetooth Device (Personal Area Network)
                               [04]: Wintun Userspace Tunnel (Tailscale: 100.81.144.124)
                               [05]: VirtualBox Host-Only Ethernet Adapter (192.168.56.1)
```

---

## 6. `ping` (ключі `-t`, `-n`, `-l`, `-a`, `-i`, `-f`)

* `-t` — безперервна відправка ICMP-запитів до зупинки комбінацією `Ctrl+C` (наприклад, `ping -t 192.168.2.1`).
* `-n 3` — задає кількість ICMP-запитів.
* `-a` — визначає ім'я вузла за IP-адресою (зворотний DNS-запит).
* `-l 128` — задає розмір буфера даних у байтах.
* `-f` — встановлює прапорець заборони фрагментації пакета (`Don't Fragment`).
* `-i 64` — задає початковий час життя пакета (`TTL`).

Результати виконання:

```text
> ping -n 3 192.168.2.1
Pinging 192.168.2.1 with 32 bytes of data:
Reply from 192.168.2.1: bytes=32 time=2ms TTL=64
Reply from 192.168.2.1: bytes=32 time=2ms TTL=64
Reply from 192.168.2.1: bytes=32 time=2ms TTL=64
Packets: Sent = 3, Received = 3, Lost = 0 (0% loss), Average = 2ms

> ping -n 3 8.8.8.8
Pinging 8.8.8.8 with 32 bytes of data:
Reply from 8.8.8.8: bytes=32 time=25ms TTL=117
Reply from 8.8.8.8: bytes=32 time=25ms TTL=117
Reply from 8.8.8.8: bytes=32 time=25ms TTL=117
Packets: Sent = 3, Received = 3, Lost = 0 (0% loss), Average = 25ms

> ping -a -n 2 8.8.8.8
Pinging dns.google [8.8.8.8] with 32 bytes of data:
Reply from 8.8.8.8: bytes=32 time=24ms TTL=117
Reply from 8.8.8.8: bytes=32 time=24ms TTL=117
Packets: Sent = 2, Received = 2, Lost = 0 (0% loss), Average = 24ms

> ping -l 128 -n 2 1.1.1.1
Pinging 1.1.1.1 with 128 bytes of data:
Reply from 1.1.1.1: bytes=128 time=12ms TTL=55
Reply from 1.1.1.1: bytes=128 time=12ms TTL=55
Packets: Sent = 2, Received = 2, Lost = 0 (0% loss), Average = 12ms

> ping -f -l 1472 -n 2 8.8.8.8
Pinging 8.8.8.8 with 1472 bytes of data:
Reply from 8.8.8.8: bytes=1472 time=27ms TTL=117
Reply from 8.8.8.8: bytes=1472 time=27ms TTL=117
Packets: Sent = 2, Received = 2, Lost = 0 (0% loss), Average = 27ms

> ping -i 64 -n 2 8.8.8.8
Pinging 8.8.8.8 with 32 bytes of data:
Reply from 8.8.8.8: bytes=32 time=24ms TTL=117
Reply from 8.8.8.8: bytes=32 time=24ms TTL=117
Packets: Sent = 2, Received = 2, Lost = 0 (0% loss), Average = 24ms
```

---

## 7. `tracert`

Команда `tracert -d -h 6 8.8.8.8` (ключ `-d` вимикає перетворення IP у доменні імена, `-h 6` обмежує максимум 6 переходів):

```text
Tracing route to 8.8.8.8 over a maximum of 6 hops

  1     2 ms     2 ms     2 ms  192.168.2.1
  2    12 ms    11 ms     3 ms  5.58.128.1
  3     3 ms     2 ms     2 ms  172.21.255.5
  4     4 ms     4 ms     3 ms  217.196.160.129
  5    14 ms    11 ms    11 ms  185.53.79.74
  6    12 ms    11 ms    11 ms  192.178.120.23

Trace complete.
```

Першим вузлом є локальний шлюз `192.168.2.1`, далі пакет проходить через маршрутизатори інтернет-провайдера та магістральні вузли.

---

## 8. `netstat` (`-a`, `-n`, `-o`)

* `netstat -a` — показує всі активні з'єднання та порти, що прослуховуються (`LISTENING`), з іменами вузлів.
* `netstat -n` — відображає адреси та порти виключно в числовому форматі.
* `netstat -o` (у комбінації `netstat -ano`) — додатково виводить ідентифікатор процесу (`PID`).

Фрагмент виводу `netstat -ano`:

```text
Active Connections

  Proto  Local Address          Foreign Address        State           PID
  TCP    0.0.0.0:135            0.0.0.0:0              LISTENING       17764
  TCP    0.0.0.0:445            0.0.0.0:0              LISTENING       4
  TCP    0.0.0.0:5357           0.0.0.0:0              LISTENING       4
  TCP    100.81.144.124:139     0.0.0.0:0              LISTENING       4
```

Фрагмент виводу `netstat -n`:

```text
  Proto  Local Address          Foreign Address        State
  TCP    100.81.144.124:63414   192.168.1.42:445       ESTABLISHED
  TCP    127.0.0.1:5141         127.0.0.1:49697        ESTABLISHED
```

Фрагмент виводу `netstat -a`:

```text
  Proto  Local Address          Foreign Address        State
  TCP    0.0.0.0:135            olga-pc:0              LISTENING
  TCP    0.0.0.0:445            olga-pc:0              LISTENING
```

---

## 9–11. Скрипт `lab.sh`

У файлі `config.env` задано параметри студента (`SURNAME="Bula"`, `FIRSTNAME="Marta"`, `GROUP="КІ-406"`, `DATE="2026-12-02"`, `EMAIL="martabula2018@gmail.com"`, `LOGFILE="logs/Apache_2.4-PHP_5.5-5.6_queriesa.log"`).

Скрипт `lab.sh` виконує:
1. Створення дерева каталогів `Bula/DEE/GR1`, `Bula/SEE`, `Bula/SSS/GR2`.
2. Створення файлів `Bula/DEE/Marta.txt` (містить email `martabula2018@gmail.com`) та `Bula/SSS/Bula.txt` (містить групу `КІ-406` і дату `2026-12-02`).
3. Копіювання файлів `Marta.txt` та `Bula.txt` у кореневий каталог `Bula/`.
4. Перевірку вмісту `Bula/DEE/Marta.txt` регулярним виразом `^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$` за допомогою `grep -Eq`.
5. Пошук та виведення кількості і рядків з кодом відповіді `404` із логу Apache.

### Дерево каталогів (`find Bula -print | sort`)

```text
Bula
Bula/Bula.txt
Bula/DEE
Bula/DEE/GR1
Bula/DEE/Marta.txt
Bula/Marta.txt
Bula/SEE
Bula/SSS
Bula/SSS/Bula.txt
Bula/SSS/GR2
```

### Вивід запуску `bash lab.sh` та `bash tests/check.sh`

```text
$ bash lab.sh
Email у файлі Bula/DEE/Marta.txt коректний: martabula2018@gmail.com
Кількість 404: 1
Повідомлення про помилку 404:
ci3: 127.0.0.1 [20/Apr/2020:06:23:02 +0300] "GET /favicon.ico HTTP/1.1" 404 1379 "http://ci3/administrator/index.php" "Mozilla/5.0"

$ bash tests/check.sh
✅ Прізвище змінено у config.env
✅ Каталог Bula існує
✅ Підкаталоги DEE, SEE, SSS
✅ Файл Marta.txt у DEE
✅ Файл Bula.txt у SSS
✅ Група у файлі Bula.txt
✅ Дата у файлі Bula.txt
✅ Email у файлі Marta.txt (regex)
✅ Файли скопійовано в кореневий каталог
✅ Копії ідентичні оригіналам
✅ Скрипт виводить кількість 404 (1)
✅ Звіт report/REPORT.md існує
✅ У звіті є посилання на GitHub
```

---

## 12. GitHub

Репозиторій створено на основі шаблону `https://github.com/labsinet/KSN_LR10`:  
https://github.com/martabula2018-dot/KSN_LR10

Автоматичну перевірку налаштовано через GitHub Actions (`.github/workflows/check.yml`), яка запускає `bash lab.sh` і `bash tests/check.sh` на `ubuntu-latest`.

---

## 13. Помилки 404

Аналіз файлу `logs/Apache_2.4-PHP_5.5-5.6_queriesa.log` за шаблоном `HTTP/[0-9.]+" 404 `:

* **Кількість 404:** `1`
* **Знайдене повідомлення:**
  ```text
  ci3: 127.0.0.1 [20/Apr/2020:06:23:02 +0300] "GET /favicon.ico HTTP/1.1" 404 1379 "http://ci3/administrator/index.php" "Mozilla/5.0"
  ```

---

## Висновок

Під час виконання лабораторної роботи №10 було перевірено коректність встановлення та розташування драйверів мережевих адаптерів у Windows 11, досліджено параметри конфігурації TCP/IP (`ipconfig /all`) та виконано розрахунок мережі `192.168.2.0/24` і підмереж. Опрацьовано утиліти діагностики та моніторингу мережі `systeminfo`, `ping`, `tracert` і `netstat` з різними ключами. Створено bash-скрипт `lab.sh`, який формує дерево каталогів і файли студента, виконує копіювання файлів, валідує email за допомогою регулярного виразу та знаходить записи з помилкою `404` у логах Apache. Виконану роботу завантажено на GitHub та підтверджено успішне проходження всіх автоматичних тестів.
