#!/bin/bash

set -euo pipefail

# Se preparara para jalar con google play store, minimo.
# Ejemplo: ./prepare-motorola-apps.sh -i -g -f -a -s "../../script/bash/instruction-get-apps.sh"
export instruction_get_apps
fdroid="$HOME/Programas/fdroidcl/fdroidcl_v0.8.1_linux_amd64"

# Variables necesarias
use_internet=false
gapps_dependencies=false
facebook_dependencies=false
low_anims=false

# ---- Usage
usage() {
    cat <<'USAGE'
Usage: ./prepare-motorola-apps.sh
    -i  Usar internet para instalar apps
    -g  Asegurar GAPPS dependencies
    -f  Asegurar Facbook dependencies
    -a  Animaciones low
    -s  Script get apps
    -h  Ayuda
USAGE
}

# ---- args
while getopts igfas:h flag
do
    case "$flag" in
        i) use_internet=true;;
        g) gapps_dependencies=true;;
        f) facebook_dependencies=true;;
        a) low_anims=true;;
        s) instruction_get_apps=${OPTARG};;
        h) usage; exit 0;;
        ?) usage >&2; exit 1;
    esac
done

# Usando funciones
echo "Get apps script: '$instruction_get_apps'"

## Borrar feos
echo Removing bad apps...
$instruction_get_apps "adb shell pm uninstall -k --user 0" ./android-remove-apps-motorola.txt
$instruction_get_apps "adb shell pm uninstall -k --user 0" ./android-google-trash.txt

## Asegurar chidos
echo Android dependencies...
$instruction_get_apps "adb shell cmd package install-existing" ./android-dependencies.txt
$instruction_get_apps "adb shell cmd package install-existing" ./android-google-internet-apps.txt

## Eliminar o asegurar dependencias especificas
if [[ $gapps_dependencies == true ]]; then
    echo GAPPS dependencies
    $instruction_get_apps "adb shell cmd package install-existing" ./android-play-store-dependencies.txt
    $instruction_get_apps "adb shell pm enable" ./android-play-store-dependencies.txt

    echo Restrict GAPPS...
    adb shell cmd appops set com.android.vending RUN_ANY_IN_BACKGROUND ignore
    adb shell cmd appops set com.google.android.gm RUN_ANY_IN_BACKGROUND ignore
else
    echo Remove GAPPS dependencies
    $instruction_get_apps "adb shell pm uninstall -k --user 0" ./android-play-store-dependencies.txt
    $instruction_get_apps "adb shell pm disable-user" ./android-play-store-dependencies.txt
fi

if [[ $facebook_dependencies == true ]]; then
    echo Facebook dependencies...
    $instruction_get_apps "adb shell cmd package install-existing" ./android-facebook-dependencies.txt 
    $instruction_get_apps "adb shell pm enable" ./android-facebook-dependencies.txt

    echo Restrict Facebook...
    adb shell cmd appops set com.facebook.system RUN_ANY_IN_BACKGROUND ignore
    adb shell cmd appops set com.facebook.katana RUN_ANY_IN_BACKGROUND ignore
else
    echo Remove facebook dependencies
    $instruction_get_apps "adb shell pm uninstall -k --user 0" ./android-facebook-dependencies.txt 
    $instruction_get_apps "adb shell pm disable-user" ./android-facebook-dependencies.txt
fi

## Instalar apps usando internet
if [[ $use_internet == true ]]; then
    echo Installing apps with fdroid...
    $fdroid update
    $instruction_get_apps "$fdroid install" ./fdroid-essentials.txt
#else
    #$instruction_get_apps "adb uninstall" "./fdroid-essentials.txt"
fi

if [[ $low_anims == true ]]; then
    echo Change anims...
    adb shell settings put global window_animation_scale 0.1
    adb shell settings put global transition_animation_scale 0.1
    adb shell settings put global animator_duration_scale 0.3
else
    adb shell settings put global window_animation_scale 1.0
    adb shell settings put global transition_animation_scale 1.0
    adb shell settings put global animator_duration_scale 1.0
fi
echo Get anims scales...
adb shell settings get global window_animation_scale
adb shell settings get global transition_animation_scale
adb shell settings get global animator_duration_scale