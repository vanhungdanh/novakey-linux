#!/bin/bash
# Installs or updates NovaKey on Ubuntu:
#   wget -qO- https://raw.githubusercontent.com/vanhungdanh/novakey-linux/main/install.sh | bash
main() {
    set -e
    local url="${NOVAKEY_URL:-https://github.com/vanhungdanh/novakey-linux/releases/latest/download/novakey_1.0_amd64.deb}"
    if [ "$(id -u)" = 0 ]; then
        echo "Chạy bằng tài khoản của bạn, không dùng sudo."; exit 1
    fi
    if [ "$(dpkg --print-architecture)" != amd64 ]; then
        echo "NovaKey chỉ có bản cho máy chip Intel/AMD."; exit 1
    fi
    folder="$(mktemp -d)"
    trap 'rm -rf "$folder"' EXIT
    chmod 755 "$folder"
    echo "1/3 Tải NovaKey..."
    wget -q --timeout=30 --tries=3 -O "$folder/novakey.deb" "$url" || { echo "Không tải được. Kiểm tra mạng rồi chạy lại."; exit 1; }
    chmod 644 "$folder/novakey.deb"
    echo "2/3 Cài đặt (máy hỏi mật khẩu, lúc gõ không hiện gì)..."
    # A broken third-party repository must not stop the installation.
    sudo apt-get update -qq || true
    sudo DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=300 install -y "$folder/novakey.deb"
    echo "3/3 Thêm vào danh sách bàn phím..."
    novakey-setup
}
main </dev/null; exit
