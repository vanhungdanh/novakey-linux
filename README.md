# NovaKey cho Ubuntu

Bộ gõ tiếng Việt Telex. Dành cho Ubuntu 22.04 trở lên, máy chip Intel/AMD.

## Cài

Mở Terminal (Ctrl+Alt+T), dán từng lệnh rồi Enter:

```bash
cd /tmp && wget -O novakey.deb https://github.com/vanhungdanh/novakey-linux/releases/latest/download/novakey_1.0_amd64.deb
```

```bash
sudo apt update && sudo apt install -y ./novakey.deb
```

```bash
novakey-setup
```

`sudo` sẽ hỏi mật khẩu máy. Lúc gõ mật khẩu màn hình không hiện gì, cứ gõ rồi Enter.

## Dùng

- Chọn **NovaKey** ở góc trên bên phải (hoặc Super+Space). Góc đó hiện chữ **đ** khi gõ tiếng Việt, **d** khi gõ tiếng Anh.
- Ctrl+Shift: đổi Việt/Anh.
- Mở ứng dụng **NovaKey** (icon đỏ chữ đ) để vào bảng điều khiển: cách gõ, gõ tắt, cài đặt, giao diện.
- Chưa thấy NovaKey thì đăng xuất rồi đăng nhập lại.

## Cập nhật

Chạy lại đúng ba lệnh cài ở trên.

## Gỡ

```bash
sudo apt remove novakey
```
