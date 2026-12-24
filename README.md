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

- Chọn **VI** ở góc trên bên phải (hoặc Super+Space).
- Ctrl+Shift: đổi Việt/Anh.
- Tùy chọn (kiểu đặt dấu, kiểm tra chính tả, gõ tắt) nằm trong menu đó.
- Chưa thấy NovaKey thì đăng xuất rồi đăng nhập lại.

## Gỡ

```bash
sudo apt remove novakey
```
