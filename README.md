# AZMEDIA spamlocket

<p>
  <a href="https://zalo.me/g/5ak4gt3fniwmdgqilgve" target="_blank">
    <img src="https://img.shields.io/badge/Tham_gia_Group_Zalo-zalo.me-0068FF?style=for-the-badge&logo=zalo&logoColor=white" alt="Zalo Group" />
  </a>
</p>

> [!CAUTION]
> **CHỈ DÀNH CHO MỤC ĐÍCH GIÁO DỤC & NGHIÊN CỨU (EDUCATIONAL ONLY)**
> - **NGHIÊM CẤM BUÔN BÁN, THƯƠNG MẠI HÓA HOẶC ĐÓNG GÓI THU PHÍ** dưới mọi hình thức. Dự án được chia sẻ công khai, hoàn toàn miễn phí.
> - **TÁC GIẢ KHÔNG CHỊU BẤT KỲ TRÁCH NHIỆM NÀO** đối với mọi rủi ro, gián đoạn dịch vụ hoặc khóa/hạn chế tài khoản phát sinh trong quá trình sử dụng. Người dùng tự quyết định và tự chịu toàn bộ trách nhiệm khi vận hành trên máy và tài khoản của mình.

Công cụ CLI đa luồng hiệu năng cao hỗ trợ gửi/xoá yêu cầu kết bạn Locket qua **HTTP/2** (`curl_cffi` / `httpx`), tích hợp **Rotating Proxy**, **iPhone Wi-Fi MITM** và **MuMuPlayer ADB**.

## Cài đặt

Yêu cầu Python **3.12+**:

```bash
git clone https://github.com/minhquan247/spam-locket-new.git
cd spam-locket-new
pip install -r requirements.txt
```

## Khởi chạy nhanh

- Interactive menu: chạy `start.bat` hoặc:

```bash
python AZMEDIA-SpamLocket.py
```

- 3 chế độ chính trong menu (`AZMEDIA SPAMLOCKET v2.0.0` — `Tự Lấy Token • Spam Kết Bạn • Hủy Kết Bạn`):
  - **`[01]` Tự Lấy Token**: Gồm 4 chế độ con + `[0] Quay lại`:
    - `[1]` Bắt từ iPhone qua Wi-Fi Proxy (1 lần, `--get-token` / `--ios-mitm`)
    - `[2]` Giữ MITM iPhone tự gia hạn liên tục (`--get-token --watch` / `--ios-mitm --watch`)
    - `[3]` Tự kết nối MuMuPlayer & bắt API/Token (`--get-token --capture-mode hybrid --serial ...` / `--capture-api`)
    - `[4]` Nhập URL HTTP (`--token-url`) hoặc nhập JWT thủ công (`--get-token --token-url ...` / `--manual-token ...`)
  - **`[02]` Spam Kết Bạn**: Chế độ Pure HTTP Requests (kiểm tra AppCheck upfront, không tự gọi MuMu), hỗ trợ `token.json`, `--manual-token`, `--token-url` (`AZMEDIA_TOKEN_URL`) hoặc cấu hình `azmedia_spamlocket_config.json` (`AZMEDIA_*`):
    ```bash
    python AZMEDIA-SpamLocket.py --target <uid_hoac_link_hoac_@username> --requests-per-account 1 --threads 20
    ```
  - **`[03]` Hủy Kết Bạn**: Xoá yêu cầu kết bạn đến (Locket endpoint + Firestore REST fallback):
    ```bash
    python AZMEDIA-SpamLocket.py --delete-incoming --login-account email@example.com:password --limit 100
    ```
  - **`[00]` Thoát Tool**

## Thiết bị lấy Token (iPhone Jailbreak & thường)

- **Chưa có iPhone Jailbreak:** Dùng bình thường qua **iPhone Wi-Fi Proxy MITM** (`[01]` -> `[1]` hoặc `[2]` `--watch`), cài chứng chỉ tại `http://mitm.it` rồi mở Locket để bắt `X-Firebase-AppCheck`.
- **Có iPhone Jailbreak càng tốt:** Hỗ trợ `frida-server` trực tiếp trên iOS để vượt SSL pinning chặt, theo dõi/bắt `X-Firebase-AppCheck` trực tiếp ở tầng app mà không phụ thuộc hoàn toàn vào cấu hình Wi-Fi Proxy thủ công hay bản cập nhật pinning mới.
- **Lưu ý giới hạn:** Mỗi `X-Firebase-AppCheck` JWT có hạn ~1 giờ và bị Locket giới hạn ~5 tài khoản liên tiếp trên cùng token (`HTTP 429`). Nên kết hợp `--watch`, `--token-url` hoặc nhiều thiết bị để xoay token liên tục.

## Rotating Proxy

Sao chép [proxy.example.txt](proxy.example.txt) thành `proxy.txt` rồi điền danh sách proxy của bạn (tự động nhận diện proxy xoay khi trùng lặp >= 5 dòng hoặc gắn prefix `(rotating)` / `# rotating`), hoặc truyền trực tiếp qua CLI:

```bash
python AZMEDIA-SpamLocket.py --target <target> --proxy host:port:user:pass --rotating-proxy --strict-proxy --requests-per-account 1
```

## Kiểm thử

```bash
python -m pytest -v
```

---

## Cộng đồng & Bản quyền

- **Zalo Group:** [https://zalo.me/g/5ak4gt3fniwmdgqilgve](https://zalo.me/g/5ak4gt3fniwmdgqilgve)
- **Chỉ phục vụ mục đích giáo dục và nghiên cứu kỹ thuật.** Không chịu trách nhiệm đối với mọi rủi ro phát sinh từ việc sử dụng.
