# NovaKey cho Ubuntu

Bộ gõ tiếng Việt Telex. Dành cho Ubuntu 22.04 trở lên, máy chip Intel/AMD.

## Hình ảnh

Chụp trên Ubuntu 22.04.

![Cách gõ](hinh/cach-go.png)

![Gõ tắt](hinh/go-tat.png)

![Cài đặt](hinh/cai-dat.png)

![Giao diện](hinh/giao-dien.png)

![Giao diện tối](hinh/toi.png)

![Màn hình chào](hinh/chao-mung.png)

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

## Quyền riêng tư

- NovaKey không gửi gì lên mạng.
- Không lưu chữ bạn gõ. Trên máy chỉ có cài đặt (gồm câu mẫu nếu bạn tự nhập), bảng gõ tắt bạn đặt, và ba con số đếm (số chữ, số lần tự sửa, số lần trả lại), ở `~/.config/novakey/`.

## Báo lỗi

Vì NovaKey không ghi lại gì, bạn kể lại lỗi giúp. Nhắn cho người gửi link cho bạn, theo mẫu:

1. Đang gõ trong ứng dụng nào?
2. Đã bấm những phím gì? Ví dụ: `tieengs`
3. Muốn ra chữ gì, máy ra chữ gì?
4. Ảnh chụp màn hình, nếu có (che phần riêng tư).
5. Kết quả của lệnh này:

```bash
dpkg -s novakey | grep Version; lsb_release -ds; echo $XDG_SESSION_TYPE
```

## Gỡ

```bash
sudo apt remove novakey
```
