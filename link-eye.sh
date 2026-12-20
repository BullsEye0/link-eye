#!/bin/bash

BLUE='\033[1;34m'
GREEN='\033[1;32m'
RED='\033[1;31m'
RESET='\033[0m'

show_banner() {
    echo -e "$BLUE"
    figlet "Link Eye"
    echo -e "$RESET"
    echo "Author: Jolanda de Koff"
    echo "Hi there, Shall we play a game..? :)"
}

show_card() {
    echo "[+] User: $(whoami)"
    echo "[+] Host: $(hostname)"
}

check_link() {
    dest=""
    if [ -z "$url" ]; then
        echo "[-] No link given."
    elif curl -sS -o /dev/null "$url"; then
        dest=$(curl -Ls -o /dev/null -w '%{url_effective}' "$url")
        hops=$(curl -Ls -o /dev/null -w '%{num_redirects}' "$url")
        if [ "$hops" -eq 0 ]; then
            echo "[+] This link did not redirect. It answers with a page of its own."
        else
            echo "[+] This link really goes to: $dest"
        fi
    else
        echo "[-] $url did not answer."
    fi
}

check_headers() {
    check_link
    if [ -n "$dest" ]; then
        echo "[~] Reading the headers of $dest"
        headers=$(curl -sSI "$dest")
        for header in Strict-Transport-Security \
            Content-Security-Policy \
            X-Frame-Options \
            X-Content-Type-Options \
            Referrer-Policy \
            Permissions-Policy; do
            if echo "$headers" | grep -qi "^$header:"; then
                echo -e "$GREEN[+] present: $header$RESET"
            else
                echo -e "$RED[-] missing: $header$RESET"
            fi
        done
    fi
}

show_banner
while true; do
    echo
    echo -e "$BLUE[+] 1. Show this machine$RESET"
    echo -e "$BLUE[+] 2. Where does a link go$RESET"
    echo -e "$BLUE[+] 3. Check a link's headers$RESET"
    echo -e "$BLUE[x] q. Quit$RESET"
    read -p "Enter your choice: " choice
    case "$choice" in
        1) show_card ;;
        2) read -p "Link: " url; check_link ;;
        3) read -p "Link: " url; check_headers ;;
        q) echo "Link Eye DONE... Like to See Ya Hacking Anywhere ..!"; break ;;
        *) echo "[-] No such choice." ;;
    esac
done
