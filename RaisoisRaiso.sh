#!/bin/bash

# TEAM BARQ ANGRY - Ethical Hacking Toolkit
# Author: TEAM BARQ
# Language: Bash
# Part 1: First 30 commands (network + recon + basic tools)

tool_name="Raiso ProGrammer"

main_menu() {
    clear
    echo "=========================================="
    echo "           $tool_name - Main Menu"
    echo "=========================================="
    echo "1) Network Tools"
    echo "2) Reconnaissance"
    echo "3) Vulnerability Scanning"
    echo "4) Web Hacking Tools"
    echo "5) Password Attacks"
    echo "6) Install Popular Tools"
    echo "0) Exit"
    echo -n "Choose a section: "
}

network_tools() {
    clear
    echo "[+] Network Tools"
    echo "1) ping"
    echo "2) traceroute"
    echo "3) ifconfig"
    echo "4) netstat"
    echo "5) ss"
    echo "6) ip a"
    echo "7) arp"
    echo "8) route"
    echo "9) who"
    echo "10) hostname"
    read -p "Choose command number to run or press Enter to return: " n
    case $n in
        1) read -p "Enter IP or domain: " ip; ping -c 4 $ip ;;
        2) read -p "Enter IP or domain: " ip; traceroute $ip ;;
        3) ifconfig ;;
        4) netstat -tulnp ;;
        5) ss -tulnp ;;
        6) ip a ;;
        7) arp ;;
        8) route ;;
        9) who ;;
        10) hostname ;;
        *) echo "Returning..." ;;
    esac
    read -p "Press Enter to return to menu..."
}

recon_tools() {
    clear
    echo "[+] Reconnaissance Tools"
    echo "11) whois"
    echo "12) nslookup"
    echo "13) dig"
    echo "14) dnsenum"
    echo "15) whatweb"
    echo "16) theHarvester"
    echo "17) curl -I"
    echo "18) wget"
    echo "19) ipinfo.io lookup"
    echo "20) traceroute"
    read -p "Choose command number to run or press Enter to return: " r
    case $r in
        11) read -p "Enter domain: " d; whois $d ;;
        12) read -p "Enter domain: " d; nslookup $d ;;
        13) read -p "Enter domain: " d; dig $d any ;;
        14) read -p "Enter domain: " d; dnsenum $d ;;
        15) read -p "Enter website: " w; whatweb $w ;;
        16) theHarvester ;;
        17) read -p "Enter URL: " u; curl -I $u ;;
        18) read -p "Enter URL: " u; wget $u ;;
        19) read -p "Enter IP: " ip; curl ipinfo.io/$ip ;;
        20) read -p "Enter host: " h; traceroute $h ;;
        *) echo "Returning..." ;;
    esac
    read -p "Press Enter to return to menu..."
}

vulnerability_scanning() {
    clear
    echo "[+] Vulnerability Scanners"
    echo "21) nmap"
    echo "22) nikto"
    echo "23) sqlmap"
    echo "24) wafw00f"
    echo "25) testssl.sh"
    read -p "Choose a scanner to run: " v
    case $v in
        21) read -p "Enter IP: " ip; nmap -sV $ip ;;
        22) read -p "Enter target URL: " url; nikto -h $url ;;
        23) read -p "Enter target URL: " url; sqlmap -u $url --batch --dbs ;;
        24) read -p "Enter website: " site; wafw00f $site ;;
        25) read -p "Enter domain: " d; testssl.sh $d ;;
        *) echo "Returning..." ;;
    esac
    read -p "Press Enter to return to menu..."
}

web_tools() {
    clear
    echo "[+] Web Hacking Tools"
    echo "26) curl"
    echo "27) dirb"
    echo "28) dirsearch"
    echo "29) httpie"
    echo "30) whatweb"
    read -p "Choose a tool to run: " w
    case $w in
        26) read -p "Enter URL: " url; curl $url ;;
        27) read -p "Enter site: " site; dirb $site ;;
        28) read -p "Enter URL: " url; python3 dirsearch/dirsearch.py -u $url ;;
        29) read -p "Enter request (e.g. GET https://example.com): " req; http $req ;;
        30) read -p "Enter URL: " u; whatweb $u ;;
        *) echo "Returning..." ;;
    esac
    read -p "Press Enter to return to menu..."
}

install_tools() {
    clear
    echo "[+] Installing Popular Tools"
    echo "Installing: nmap, sqlmap, hydra, nikto, whatweb, wafw00f, theHarvester"
    pkg install -y nmap hydra wget curl python git
    pip install sqlmap whatweb wafw00f theHarvester
    echo "Done installing."
    read -p "Press Enter to return to menu..."
}

main() {
    while true; do
        main_menu
        read opt
        case $opt in
            1) network_tools ;;
            2) recon_tools ;;
            3) vulnerability_scanning ;;
            4) web_tools ;;
            5) echo "[+] Coming soon in next update..." ;;
            6) install_tools ;;
            0) echo "Goodbye from $tool_name"; exit ;;
            *) echo "Invalid choice!" ;;
        esac
    done
}

main