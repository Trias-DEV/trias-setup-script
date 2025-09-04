*******************************************
OPIS PACZKI
*******************************************

Paczka składa się z plików .bat (setup.bat oraz recovery.bat) oraz folderów "files" oraz "_Others".
Folder "files" zawiera komponenty wykorzystywane przez skrypt konfiguracyjny.
Folder "_Others" zawiera skrypty umożliwiające włączenie/wyłączenie explorer'a.

Skrypt konfiguracyjny jest uruchamiany z pliku setup.bat
!!! Przed uruchomieniem skryptu należy uzupełnić plik konfiguracyjny w lokalizacji files/setupConfig.txt (opis pliku poniżej). !!!
!!! Skrypt należy uruchomić z uprawnieniami administratora. !!!

Skrypt przywracania jest uruchamiany z pliku recovery.bat Umożliwia on cofnięcie części zmian dokonanych w wyniku uruchomienia pliku setup.bat. Dokładny opis znajduje się poniżej.
!!! Skrypt należy uruchomić z uprawnieniami administratora. !!!

*******************************************
OPIS PLIKU KONFIGURACYJNEGO (files/setupConfig.txt)
*******************************************


1) FUNKCJONALNOŚĆ

Każdy proces wykonywany przez skrypt można skonfigurować poprzez ustawienia odpowiedniej wartości (false/true) w pliku konfiguracyjnym.

backupRegistry - kopia zapasowa rejestru (UWAGA - jedynym powodem, dla którego istnieje opcja wyłączenie tej funkcjalności jest fakt, że kopie rejestru zajmują trochę miejsca co może być problemem na komputerach z bardzo małą ilością miejsca na dysku. W każdej innej sytuacji ta opcja powinna być WŁĄCZONA.)
setPowershellScriptPolicy - ustawienie Script Poliy powershell'a = RemoteSigned (nie ma wpływu na skrypty powershell wykonywane przez ten skrypt konfiguracyjny)
install7z - instalacja 7zip (jest on wymagany do instalacji innych programów)
installSshServer - instalacja i konfiguracja OpenSSH Server
installTightVnc - instalacja i konfiguracja TightVNC (dane konfiguracyjne w parametrach "vncMainPassword", "vncViewOnlyPassword" i "vncControlPassword" - patrz poniżej)
installTeamViewer - instalacja i konfiguracja TeamViewer (dane konfiguracyjne są w pliku files/teamviewer/TeamViewer_Settings.tvopt)
enableRemoteDesktop - włączenie zdalenego pulpitu
configurePowerplan - stworzenie planu zasialania (usypianie, hibernacja, wygaszacz ekranu, zasilanie dysku)
configureAutologin - konfiguracja automatycznego logowania (dane użytkownika w parametrach "autologinUsername" i "autologinPassword" - patrz poniżej)
disableUsbSelectiveSuspend - wyłączenie selektywnego usypiania zasilania USB (bez wpływu na zasilanie USB po wyłączeniu komputera)
disableNotificationsSounds - wyłączenie dźwięków powiadomień systemowych
setSoundLevel - ustawienie głośności dźwięku na poziomie podanym w parametrze soundLevel (patrz poniżej)
changePcName - zmiana nazwy PC (wartość w parametrze "pcName" - patrz niżej)
disableNotificationsAndGestures - wyłączenie powiadomień i obsługi gestów
disableWiFi - wyłączenie WiFi
disableBluetooth - wyłączenie Bluetooth
changeWallpaper - zmiana tapety (aby podać swoje zdjęcie należy podmienić plik files/WallpaperChange/DesktopImg.png - nazwa pliku musi zostać zachowana)
disableWindowsUpdate - wyłączenie aktualizacji systemu Windows
disableWindowsAppsRegistry - wyłączenie niepotrzebnych aplikacji z poziomu rejestru
uninstallUnnecessaryApps - usuwa niepotrzebne apliakcje / paczki domyślnie instalowane z systemem. (UWAGA - NIEODWRACALNE!)
hideTaskbar - ukrywanie paska zadań
addFirewallRules - dodanie zasad do firewall'a (zasady, które zostaną dodane, sposób formułowania zasad użytkownika i przykłady są w pliku files/firewallRules.txt)
disableTouchIndicators - wyłączanie indykatorów dotyków na ekranie dotykowym
scheduleExplorerKiller - dodanie zadania "zabijania" explorer'a przy logowaniu do harmonogramu
autoCloseBlockingAppsOnShutdown - pominięcie ekranu aplikacji uniemożliwiających wyłączenie komputera
enableDarkMode - włączenie ciemnego motywu dla systemu i aplikacji
disableLockScreen - wyłączanie wyświetlania lock-screen
disablePowerManagmentInConnectedStandbyMode - wyłączenie zarządzania energią w trybie wstrzymania 

2) PARAMETRY UŻYWANE PRZEZ PLIK KONFIGURACYJNY

autologinUsername - nazwa użytkownika, na którego konto komputer ma się automatycznie logować (WAŻNE -> konto z takimi danymi musi już istnieć - skrypt konfiguracyjny go NIE utworzy)
autologinPassword - hasło użytkownika, na którego konto komputer ma się automatycznie logować (WAŻNE -> konto z takimi danymi musi już istnieć - skrypt konfiguracyjny go NIE utworzy)
pcName - nazwa komputera na jaką chcemy zmienić aktualną

soundLevel - wartość od 0 do 100, odpowiada głośności 0% - 100%

vncMainPassword - główne hasło TightVNC - jeśli użytkownik użył go przy połączenie VNC będzie miał pełną kontrolę nad komputerem
vncViewOnlyPassword - hasło TightVNC umozliwiające tylko podgląd - jeśli użytkownik użył go przy połączenie VNC będzie mógł tylko widzieć co dzieje się na ekranie
vncControlPassword - hasło administracyjne TightVNC - konieczne do zmiany konfiguracji programu


*******************************************
OPIS SKRYPTU PRZYWRACANIA (recovery.bat)
*******************************************


Plik przywracania cofa zmiany w następujących obszarach:
1) Selektywne usypianie zasilania USB
2) Dźwieki powiadomień
3) Automatyczne logowanie
4) Powiadomienia i gesty
5) WiFi
6) Bluetooth
7) Aktualizacje systemu Windows
8) Pasek zadań

Zmiany w pozostałych obszarach (np. zainstalowane aplikacje) nie są cofane przez skrypt przywracania