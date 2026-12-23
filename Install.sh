cat > ~/install.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
clear
echo "======================================"
echo "        LAYANAN PREMIUM DOWNLOADER"
echo "           By Adityaa Rahman"
echo "======================================"
echo ""
echo "Memulai instalasi, mohon tunggu..."
echo ""

pkg update -y
pkg install yt-dlp ffmpeg curl -y

echo ""
echo "Mengunduh script premium..."
curl -o ~/dl https://raw.githubusercontent.com/USERNAME_LU/NAMA_REPO_LU/main/dl
chmod +x ~/dl

if ! grep -q 'alias dl=' ~/.bashrc; then
  echo 'alias dl="~/dl"' >> ~/.bashrc
fi

echo ""
echo "======================================"
echo "Instalasi selesai."
echo "Silakan tutup dan buka kembali Termux,"
echo "lalu ketik: dl"
echo "======================================"
EOF
chmod +x ~/install.sh
