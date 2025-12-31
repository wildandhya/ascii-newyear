#!/bin/bash

# Warna
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
RESET='\033[0m'

# Dapatkan ukuran terminal
ROWS=$(tput lines)
COLS=$(tput cols)

# Fungsi untuk center text
center_text() {
  local text="$1"
  local width=${#text}
  local padding=$(( (COLS - width) / 2 ))
  printf "%${padding}s%s\n" "" "$text"
}

# Fungsi untuk menampilkan angka ASCII art
show_number() {
  local num=$1
  local color=$2
  
  echo -e "${color}${BOLD}"
  
  case $num in
    5)
      center_text "███████╗"
      center_text "██╔════╝"
      center_text "███████╗"
      center_text "╚════██║"
      center_text "███████║"
      center_text "╚══════╝"
      ;;
    4)
      center_text "██╗  ██╗"
      center_text "██║  ██║"
      center_text "███████║"
      center_text "╚════██║"
      center_text "     ██║"
      center_text "     ╚═╝"
      ;;
    3)
      center_text "██████╗ "
      center_text "╚════██╗"
      center_text " █████╔╝"
      center_text " ╚═══██╗"
      center_text "██████╔╝"
      center_text "╚═════╝ "
      ;;
    2)
      center_text "██████╗ "
      center_text "╚════██╗"
      center_text " █████╔╝"
      center_text "██╔═══╝ "
      center_text "███████╗"
      center_text "╚══════╝"
      ;;
    1)
      center_text " ██╗"
      center_text "███║"
      center_text "╚██║"
      center_text " ██║"
      center_text " ██║"
      center_text " ╚═╝"
      ;;
  esac
  
  echo -e "$RESET"
}

# Fungsi countdown dengan animasi full screen
countdown() {
  local colors=("$RED" "$YELLOW" "$GREEN" "$CYAN" "$MAGENTA")
  
  for i in 5 4 3 2 1; do
    # Hitung posisi tengah vertikal
    local start_row=$(( (ROWS - 12) / 2 ))
    
    # Efek berkedip dengan bintang di sekitar angka
    for j in {1..5}; do
      clear
      
      # Tambah bintang random di area yang tidak mengganggu angka
      for k in {1..20}; do
        local x=$((RANDOM % COLS))
        local y=$((RANDOM % ROWS))
        
        # Hindari area tengah dimana angka berada
        if [ $y -lt $((start_row - 2)) ] || [ $y -gt $((start_row + 10)) ]; then
          tput cup $y $x
          echo -e "${colors[$((5-i))]}★${RESET}"
        fi
      done
      
      # Tampilkan angka besar di posisi tetap
      tput cup $start_row 0
      echo
      echo
      show_number $i "${colors[$((5-i))]}"
      echo
      echo
      
      sleep 0.2
    done
    
    sleep 0.2
  done
}

# Animasi kembang api dengan teks muncul bertahap
fireworks() {
  local colors=("$RED" "$YELLOW" "$GREEN" "$CYAN" "$MAGENTA" "$WHITE")
  local start_row=$(( (ROWS - 32) / 2 ))
  if [ $start_row -lt 1 ]; then
    start_row=1
  fi
  
  # Phase 1: Kembang api dengan HAPPY muncul
  for phase in {1..15}; do
    clear
    
    # Gambar kembang api
    for i in {1..25}; do
      local x=$((RANDOM % (COLS - 2) + 1))
      local y=$((RANDOM % (ROWS - 2) + 1))
      tput cup $y $x
      
      local chars=("★" "✨" "·" "*" "+" "◆" "❋" "✦")
      local char=${chars[$((RANDOM % 8))]}
      echo -e "${colors[$((RANDOM % 6))]}${char}${RESET}"
    done
    
    # Mulai tampilkan HAPPY
    if [ $phase -ge 8 ]; then
      tput cup $((start_row + 3)) 0
      echo -e "${RED}${BOLD}"
      center_text "██╗  ██╗ █████╗ ██████╗ ██████╗ ██╗   ██╗"
      center_text "██║  ██║██╔══██╗██╔══██╗██╔══██╗╚██╗ ██╔╝"
      center_text "███████║███████║██████╔╝██████╔╝ ╚████╔╝ "
      center_text "██╔══██║██╔══██║██╔═══╝ ██╔═══╝   ╚██╔╝  "
      center_text "██║  ██║██║  ██║██║     ██║        ██║   "
      center_text "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝        ╚═╝   "
    fi
    
    sleep 0.1
  done
  
  # Phase 2: Kembang api dengan NEW muncul
  for phase in {1..15}; do
    clear
    
    # Gambar kembang api
    for i in {1..25}; do
      local x=$((RANDOM % (COLS - 2) + 1))
      local y=$((RANDOM % (ROWS - 2) + 1))
      tput cup $y $x
      
      local chars=("★" "✨" "·" "*" "+" "◆" "❋" "✦")
      local char=${chars[$((RANDOM % 8))]}
      echo -e "${colors[$((RANDOM % 6))]}${char}${RESET}"
    done
    
    # Tampilkan HAPPY
    tput cup $((start_row + 3)) 0
    echo -e "${RED}${BOLD}"
    center_text "██╗  ██╗ █████╗ ██████╗ ██████╗ ██╗   ██╗"
    center_text "██║  ██║██╔══██╗██╔══██╗██╔══██╗╚██╗ ██╔╝"
    center_text "███████║███████║██████╔╝██████╔╝ ╚████╔╝ "
    center_text "██╔══██║██╔══██║██╔═══╝ ██╔═══╝   ╚██╔╝  "
    center_text "██║  ██║██║  ██║██║     ██║        ██║   "
    center_text "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝        ╚═╝   "
    
    # Mulai tampilkan NEW
    if [ $phase -ge 8 ]; then
      tput cup $((start_row + 11)) 0
      echo -e "${YELLOW}${BOLD}"
      center_text "███╗   ██╗███████╗██╗    ██╗"
      center_text "████╗  ██║██╔════╝██║    ██║"
      center_text "██╔██╗ ██║█████╗  ██║ █╗ ██║"
      center_text "██║╚██╗██║██╔══╝  ██║███╗██║"
      center_text "██║ ╚████║███████╗╚███╔███╔╝"
      center_text "╚═╝  ╚═══╝╚══════╝ ╚══╝╚══╝ "
    fi
    
    sleep 0.1
  done
  
  # Phase 3: Kembang api dengan YEAR muncul
  for phase in {1..15}; do
    clear
    
    # Gambar kembang api
    for i in {1..25}; do
      local x=$((RANDOM % (COLS - 2) + 1))
      local y=$((RANDOM % (ROWS - 2) + 1))
      tput cup $y $x
      
      local chars=("★" "✨" "·" "*" "+" "◆" "❋" "✦")
      local char=${chars[$((RANDOM % 8))]}
      echo -e "${colors[$((RANDOM % 6))]}${char}${RESET}"
    done
    
    # Tampilkan HAPPY
    tput cup $((start_row + 3)) 0
    echo -e "${RED}${BOLD}"
    center_text "██╗  ██╗ █████╗ ██████╗ ██████╗ ██╗   ██╗"
    center_text "██║  ██║██╔══██╗██╔══██╗██╔══██╗╚██╗ ██╔╝"
    center_text "███████║███████║██████╔╝██████╔╝ ╚████╔╝ "
    center_text "██╔══██║██╔══██║██╔═══╝ ██╔═══╝   ╚██╔╝  "
    center_text "██║  ██║██║  ██║██║     ██║        ██║   "
    center_text "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝        ╚═╝   "
    
    # Tampilkan NEW
    tput cup $((start_row + 11)) 0
    echo -e "${YELLOW}${BOLD}"
    center_text "███╗   ██╗███████╗██╗    ██╗"
    center_text "████╗  ██║██╔════╝██║    ██║"
    center_text "██╔██╗ ██║█████╗  ██║ █╗ ██║"
    center_text "██║╚██╗██║██╔══╝  ██║███╗██║"
    center_text "██║ ╚████║███████╗╚███╔███╔╝"
    center_text "╚═╝  ╚═══╝╚══════╝ ╚══╝╚══╝ "
    
    # Mulai tampilkan YEAR
    if [ $phase -ge 8 ]; then
      tput cup $((start_row + 19)) 0
      echo -e "${GREEN}${BOLD}"
      center_text "██╗   ██╗███████╗ █████╗ ██████╗ "
      center_text "╚██╗ ██╔╝██╔════╝██╔══██╗██╔══██╗"
      center_text " ╚████╔╝ █████╗  ███████║██████╔╝"
      center_text "  ╚██╔╝  ██╔══╝  ██╔══██║██╔══██╗"
      center_text "   ██║   ███████╗██║  ██║██║  ██║"
      center_text "   ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝"
    fi
    
    sleep 0.1
  done
  
  # Phase 4: Kembang api dengan 2026 muncul
  for phase in {1..20}; do
    clear
    
    # Gambar kembang api lebih banyak
    for i in {1..30}; do
      local x=$((RANDOM % (COLS - 2) + 1))
      local y=$((RANDOM % (ROWS - 2) + 1))
      tput cup $y $x
      
      local chars=("★" "✨" "·" "*" "+" "◆" "❋" "✦")
      local char=${chars[$((RANDOM % 8))]}
      echo -e "${colors[$((RANDOM % 6))]}${char}${RESET}"
    done
    
    # Tampilkan HAPPY
    tput cup $((start_row + 3)) 0
    echo -e "${RED}${BOLD}"
    center_text "██╗  ██╗ █████╗ ██████╗ ██████╗ ██╗   ██╗"
    center_text "██║  ██║██╔══██╗██╔══██╗██╔══██╗╚██╗ ██╔╝"
    center_text "███████║███████║██████╔╝██████╔╝ ╚████╔╝ "
    center_text "██╔══██║██╔══██║██╔═══╝ ██╔═══╝   ╚██╔╝  "
    center_text "██║  ██║██║  ██║██║     ██║        ██║   "
    center_text "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝        ╚═╝   "
    
    # Tampilkan NEW
    tput cup $((start_row + 11)) 0
    echo -e "${YELLOW}${BOLD}"
    center_text "███╗   ██╗███████╗██╗    ██╗"
    center_text "████╗  ██║██╔════╝██║    ██║"
    center_text "██╔██╗ ██║█████╗  ██║ █╗ ██║"
    center_text "██║╚██╗██║██╔══╝  ██║███╗██║"
    center_text "██║ ╚████║███████╗╚███╔███╔╝"
    center_text "╚═╝  ╚═══╝╚══════╝ ╚══╝╚══╝ "
    
    # Tampilkan YEAR
    tput cup $((start_row + 19)) 0
    echo -e "${GREEN}${BOLD}"
    center_text "██╗   ██╗███████╗ █████╗ ██████╗ "
    center_text "╚██╗ ██╔╝██╔════╝██╔══██╗██╔══██╗"
    center_text " ╚████╔╝ █████╗  ███████║██████╔╝"
    center_text "  ╚██╔╝  ██╔══╝  ██╔══██║██╔══██╗"
    center_text "   ██║   ███████╗██║  ██║██║  ██║"
    center_text "   ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝"
    
    # Mulai tampilkan 2026
    if [ $phase -ge 8 ]; then
      tput cup $((start_row + 27)) 0
      echo -e "${CYAN}${BOLD}"
      center_text "██████╗  ██████╗ ██████╗  ██████╗ "
      center_text "╚════██╗██╔═████╗╚════██╗██╔════╝ "
      echo -e "${MAGENTA}${BOLD}"
      center_text " █████╔╝██║██╔██║ █████╔╝███████╗ "
      center_text "██╔═══╝ ████╔╝██║██╔═══╝ ╚════██║ "
      center_text "███████╗╚██████╔╝███████╗███████║ "
      center_text "╚══════╝ ╚═════╝ ╚══════╝╚══════╝ "
    fi
    
    sleep 0.08
  done
}



# Fungsi utama
main() {
  # Sembunyikan cursor
  tput civis
  
  # Clear screen
  clear
  
  # Jalankan animasi
  countdown
  sleep 0.5
  fireworks
  
  # Tahan tampilan akhir
  sleep 3
  
  # Tampilkan kembali cursor
  tput cnorm
}

# Jalankan program
main
