#!/bin/bash

# Ejemplo: ./prepare-tableta-china.sh ../../script/bash/instruction-get-apps.sh
# Esta tableta no deja uninstall `--user 0`., tiene android 7

# Android info
adb shell getprop ro.build.version.release
adb shell pm list users

# Se preparara para jalar sin google.
instruction_get_apps=$1
fdroidcl="$HOME/Programas/fdroidcl/fdroidcl_v0.8.1_linux_amd64"

# Borrar foes google
$instruction_get_apps "adb shell pm disable-user" ./android-google-trash.txt

$instruction_get_apps "adb shell pm disable-user" ./android-play-store-dependencies.txt

$instruction_get_apps "adb shell pm disable-user" ./android-google-internet-apps.txt

# Borrar feos facebook
$instruction_get_apps "adb shell pm disable-user" ./android-facebook-dependencies.txt

# Asegurar chidos y dependencias
$instruction_get_apps "adb shell cmd package install-existing" "./android-dependencies.txt"

# Instalar con fdroid apps chidas
$fdroidcl update
$instruction_get_apps "$fdroidcl install" "./fdroid-essentials.txt"