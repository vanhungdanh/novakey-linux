#!/bin/bash
main() {
    set -e
    local url="${NOVAKEY_URL:-https://github.com/vanhungdanh/novakey-linux/releases/latest/download/novakey_1.0_amd64.deb}"
    local key="MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEN1XRA0diori5QMmWy6TIbyyKUzdhDDF/H0vpEiUuqFjXdeZJ1P5auWkok1dAxgyQS35mbG1sBNvzU8v+bs/nvQ=="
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
    wget -q --timeout=30 --tries=3 -O "$folder/novakey.deb.sig" "$url.sig" || { echo "Không tải được. Kiểm tra mạng rồi chạy lại."; exit 1; }
    command -v openssl >/dev/null || { echo "Máy thiếu openssl. Chạy: sudo apt install openssl, rồi chạy lại."; exit 1; }
    printf -- '-----BEGIN PUBLIC KEY-----\n%s\n-----END PUBLIC KEY-----\n' "$key" | fold -w 64 > "$folder/update.pub"
    openssl dgst -sha256 -verify "$folder/update.pub" -signature "$folder/novakey.deb.sig" "$folder/novakey.deb" >/dev/null 2>&1 \
        || { echo "File tải về không đúng, chưa cài gì cả."; exit 1; }
    chmod 644 "$folder/novakey.deb"
    echo "2/3 Cài đặt (máy hỏi mật khẩu, lúc gõ không hiện gì)..."
    sudo apt-get update -qq || true
    sudo DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=300 install -y "$folder/novakey.deb"
    echo "3/3 Thêm vào danh sách bàn phím..."
    novakey-setup
}
main </dev/null; exit
