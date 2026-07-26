#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

BOT_REPO="https://github.com/aris11192w-star/Elfaria-bot-wa.git"
BOT_DIR="Elfaria-bot-wa/Elfaria"

show_menu() {
    clear
    echo -e "${MAGENTA}========================================${NC}"
    echo -e "${GREEN}      Auto Installer Bot WhatsApp        ${NC}"
    echo -e "${MAGENTA}========================================${NC}"
    echo -e "${YELLOW}Developer : Dolphin Osin${NC}"
    echo -e "${CYAN}Website    : https://miokuu.web.id/${NC}"
    echo -e "${CYAN}Website    : https://arisxdev.my.id/${NC}"
    echo -e "${MAGENTA}========================================${NC}"
    echo -e "${YELLOW}1.${NC} Install Bot + Node + Ffmpeg"
    echo -e "${YELLOW}2.${NC} Jalankan Bot"
    echo -e "${YELLOW}3.${NC} Keluar"
    echo -e "${MAGENTA}========================================${NC}"
    read -p "Pilih menu [1-3]: " choice

    case $choice in
        1)
            install_all
            ;;
        2)
            run_bot
            ;;
        3)
            exit 0
            ;;
        *)
            echo -e "${RED}Pilihan tidak valid!${NC}"
            sleep 2
            show_menu
            ;;
    esac
}

install_all() {
    echo -e "${YELLOW}[*] Memulai instalasi paket Termux...${NC}"
    pkg update && pkg upgrade -y
    pkg install nodejs git ffmpeg python build-essential -y

    echo -e "${YELLOW}[*] Cek Versi Node & NPM:${NC}"
    node -v
    npm -v

    echo -e "${YELLOW}[*] Clone Repository Bot...${NC}"
    cd ~
    if [ -d "Elfaria-bot-wa" ]; then
        echo "Folder bot sudah ada, melakukan git pull..."
        cd Elfaria-bot-wa && git pull
    else
        git clone $BOT_REPO
        cd Elfaria-bot-wa
    fi

    echo -e "${YELLOW}[*] Masuk ke folder Elfaria...${NC}"
    cd Elfaria

    echo -e "${YELLOW}[*] Menginstal dependencies bot (npm install)...${NC}"
    npm install

    echo -e "${GREEN}[✓] INSTALASI SELESAI!${NC}"
    echo -e "${CYAN}Jangan lupa kunjungi website owner:${NC}"
    echo -e "${YELLOW}>> https://miokuu.web.id/${NC}"
    echo -e "${YELLOW}>> https://arisxdev.my.id/${NC}"
    echo -e "${GREEN}Silakan pilih menu 2 untuk menjalankan bot.${NC}"
    read -p "Tekan Enter untuk kembali ke menu..."
    show_menu
}

run_bot() {
    echo -e "${YELLOW}[*] Menjalankan Bot...${NC}"
    cd ~/$BOT_DIR
    
    if [ ! -f "package.json" ]; then
        echo -e "${RED}File bot tidak ditemukan! Pastikan sudah melakukan instalasi (Menu 1).${NC}"
    else
        echo "Memulai bot..."
        npm start
    fi
    
    echo -e "${RED}[!] Bot berhenti berjalan.${NC}"
    read -p "Tekan Enter untuk kembali ke menu..."
    show_menu
}

while true; do
    show_menu
done
