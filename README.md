# Gõ tiếng Việt cho Linux

NovaKey là bộ gõ tiếng Việt kiểu Telex cho Linux. Bản hiện nay cài trên Ubuntu 22.04 trở lên, máy chip Intel/AMD.

## Hình ảnh

Chụp trên Ubuntu 22.04.

![Cách gõ](hinh/cach-go.png)

![Gõ tắt](hinh/go-tat.png)

![Cài đặt](hinh/cai-dat.png)

![Giao diện](hinh/giao-dien.png)

![Giao diện tối](hinh/toi.png)

## Cài

1. Mở Terminal (Ctrl+Alt+T), dán lệnh này rồi Enter:

```bash
wget -qO- https://raw.githubusercontent.com/vanhungdanh/novakey-linux/main/install.sh | bash
```

2. Máy hỏi mật khẩu thì gõ mật khẩu máy. Lúc gõ màn hình không hiện gì, cứ gõ rồi Enter.
3. Thấy dòng **Đã thêm NovaKey** thì **đăng xuất rồi đăng nhập lại**.

## Dùng

- Chọn **NovaKey** ở góc trên bên phải (hoặc Super+Space). Góc đó hiện chữ **đ** khi gõ tiếng Việt, **đ gạch chéo** khi gõ tiếng Anh. Thích chữ **vi** hơn thì chọn trong bảng NovaKey, mục Giao diện.
- Ctrl+Shift: đổi Việt/Anh.
- Mở ứng dụng **NovaKey** (icon đỏ chữ đ) để vào bảng điều khiển: cách gõ, gõ tắt, cài đặt, giao diện.
- Chưa thấy NovaKey thì khởi động lại máy.

## Cập nhật

Mở bảng **NovaKey**, vào **Cài đặt**, bấm **Cập nhật**. Máy hỏi mật khẩu một lần, xong thì đăng xuất rồi đăng nhập lại.

Bản từ 1.0 (6) trở về trước chưa có nút này: chạy lại lệnh cài ở trên một lần.

## Quyền riêng tư

- NovaKey không gửi chữ bạn gõ đi đâu. Nó chỉ vào mạng khi bạn bấm **Cập nhật**, để tải bản mới từ GitHub.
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

1. Mở **Cài đặt** (Settings) của Ubuntu, vào **Bàn phím** (Keyboard), mục **Nguồn nhập** (Input Sources). Bấm dấu ba chấm cạnh NovaKey, chọn **Xóa** (Remove).
2. Mở Terminal (Ctrl+Alt+T), dán lệnh này rồi Enter. Máy hỏi mật khẩu thì gõ mật khẩu máy.

```bash
sudo apt remove -y novakey
```

3. Muốn xóa luôn cài đặt và bảng gõ tắt của bạn thì chạy thêm lệnh này. Xóa rồi không lấy lại được. Định cài lại sau này thì bỏ qua bước này.

```bash
rm -rf ~/.config/novakey
```

4. Đăng xuất rồi đăng nhập lại.
