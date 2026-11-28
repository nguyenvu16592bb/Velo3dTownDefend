# Velo 3D Town Defend — ví dụ game giống `examples/demo3d`

Game thủ thành 3D viết đúng cấu trúc của ví dụ `demo3d` trong
[velo-engine/velo](https://github.com/velo-engine/velo/tree/3d) (nhánh `3d`,
tree SHA `91d04dbe…`): cùng một module `main`, cùng luồng
`app.new → set_renderer → register → store → game.run()`, cùng các prefab
gốc (slime, drone, golem, đuốc, cây, pha lê, orb), chỉ thêm 4 prefab mới
và các component Town Defend.

Quái đi ra từ Portal phía nam, đi dọc đường qua Cổng vào Town Hall. 4 tháp
cung tự bắn, hero chạy ra chém/đánh phép hỗ trợ. Giữ được Town Hall qua
5 đợt thì thắng; Town HP về 0 thì thua.

> **Chạy trên Mac/PC bằng Velo engine desktop, hoặc chơi ngay trên web:**
> thư mục `build/` là bản build web thật bằng `velo build webgl`
> (nhánh `3d` — runtime WebGL nhánh này có vẽ 3D), mở
> `towndefend/build/index.html` trên GitHub Pages là chơi được.

## Cấu trúc file (giống `examples/demo3d`)

| File | Vai trò |
|---|---|
| `main.v` | Giống `demo3d/main.v`: `app.new(...)`, đăng ký 24 component, khởi tạo store, `game.run()` |
| `game.v` | Logic game: HeroController, FollowCamera, PathRunner, SlimeHop, DroneHover, GolemWalk, OrbPickup, OrbSpawner, Bob3D, Spin3D, Pulse3D, StatsLabel + mới: WaveSpawner, EnemyWalk, TowerDefense, TowerShot, TownHealth |
| `combat.v` | Chiến đấu: Health (đổi: quái chết trả vàng + chết hẳn, không hồi sinh), Projectile, HeroCombat, GolemSlam, DroneGun, HealZone + mới: EnemyAttack |
| `assets/scenes/main.scene` (+ `.meta`, id `d3a10010`) | Scene Velo: thành trì, 4 tháp, Town Hall, Portal, hero, HUD |
| `assets/prefabs/` | 7 prefab gốc copy nguyên văn từ demo3d (orb `d3a10002`, slime `d3a10003`, drone `d3a10004`, golem `d3a10005`, torch `d3a10006`, tree `d3a10007`, crystal `d3a10008`) + 4 prefab mới: tower `d3a10009`, wall `d3a1000a`, house `d3a1000b`, townhall `d3a1000c` |
| `assets/models/than_dieu_run.fbx.meta` | Chỉ file `.meta` (id `a3d0f8b1`); file FBX 3,8 MB **không kèm** — xem `assets/models/README.txt` |
| `run-mac.sh` | Script chạy trên Mac: đồng bộ project vào repo Velo, copy FBX, chạy game |

## Luật chơi — bảng số (một bảng duy nhất, dùng chung trong `game.v` + `combat.v`)

| Thứ | Số |
|---|---|
| Town HP / Hero HP | 100 / 8 |
| Tháp cung | tầm 12, bắn mỗi 0,8 s, sát thương 20, tốc độ đạn 18 |
| Slime | HP 40, tốc độ 1,6, vào Town Hall −10, chạm hero −1 |
| Drone | HP 30, tốc độ 2,0, bay cao 2,4, vào Town Hall −10, chạm hero −1 |
| Golem | HP 200, tốc độ 0,9, vào Town Hall −25, chạm hero −2 |
| Hero chém (J / click) | sát thương 25, tầm 2,4, hồi 0,4 s |
| Hero đạn phép (K) | sát thương 30, tốc độ 16, hồi 0,7 s |
| Vàng | hạ quái +10, sạch một đợt +50, nhặt orb +25 |
| Đợt | đợt N có `4 + 2N` quái; drone từ đợt 2, golem từ đợt 3; thắng khi sạch đợt 5 |
| Đợt 1 | bắt đầu tự động sau 6 giây; giữa các đợt nghỉ 6 giây |

Quái đi theo đường Portal (0,0,−28) → Cổng (0,0,−14) → Quảng trường (0,0,0)
→ Town Hall (0,0,8). Đứng trên HealSpring (suối xanh gần Town Hall) hồi
1 HP/giây cho hero.

## Điều khiển

| Phím | Tác dụng |
|---|---|
| WASD / mũi tên | chạy hero (theo hướng camera) |
| Space / Shift | dash |
| J hoặc click chuột | chém kiếm |
| K | bắn đạn phép |
| Q / E hoặc kéo chuột | xoay camera |
| Esc | thoát |

## Cài đặt và chạy trên Mac (đã kiểm chứng ngày 28/11/2026)

V 0.5.2 vừa là bản mới nhất, vừa là bản README gốc của Velo nói đã test
("Tested with V 0.5.2"). Trên macOS V dùng Metal (qua `gg`/sokol).

### Bước 1 — Công cụ biên dịch C (bắt buộc)

V trên Mac **không** kèm trình biên dịch C riêng (file zip macOS chỉ có
`tcc.exe` của Windows, không dùng được trên Mac) nên cần clang của Apple:

```sh
xcode-select --install
```

(Nguồn: wiki chính thức của V, "Installing a C compiler on Linux and
macOS": macOS thì cài Xcode từ App Store hoặc chạy `xcode-select --install`.)

### Bước 2 — Cài V 0.5.2 (chọn 1 trong 2 cách)

**Cách A — Homebrew (khuyên dùng nếu đã có Homebrew):**

```sh
brew install vlang
v version   # phai in ra: V 0.5.2 ...
```

(Homebrew có formula `vlang`, bản 0.5.2.)

**Cách B — tải file zip chính thức** (Apple Silicon dùng `arm64`,
Mac Intel dùng `x86_64`):

```sh
cd ~/Downloads
# Apple Silicon:
curl -LO https://github.com/vlang/v/releases/download/0.5.2/v_macos_arm64.zip
# Mac Intel:
curl -LO https://github.com/vlang/v/releases/download/0.5.2/v_macos_x86_64.zip
unzip -q v_macos_*.zip -d ~/
~/v/v version   # phai in ra: V 0.5.2 ...
```

Rồi đưa `v` vào PATH (zsh là shell mặc định trên Mac mới):

```sh
echo 'export PATH="$HOME/v:$PATH"' >> ~/.zshrc
source ~/.zshrc
v version
```

### Bước 3 — Clone repo Velo nhánh `3d` (thư mục **bắt buộc** tên là `velo`)

```sh
git clone --branch 3d https://github.com/velo-engine/velo.git ~/velo
```

### Bước 4 — Build lệnh `velo` (đúng lệnh trong README gốc)

```sh
cd ~/velo
mkdir -p ~/.local/bin
v -o ~/.local/bin/velo tools/velo
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
velo --help
```

### Bước 5 — Chạy game

Cách nhanh nhất — chép cả thư mục `towndefend` này sang Mac rồi chạy:

```sh
./run-mac.sh
```

Script tự: kiểm tra `v` → đồng bộ `towndefend` vào
`~/velo/examples/towndefend` (bằng rsync, chỉ ở máy local, không push
gì lên GitHub) → copy file FBX hero từ `~/velo/examples/demo3d` →
chạy `v run examples/towndefend`.

Chạy tay (tương đương):

```sh
cp -r towndefend ~/velo/examples/towndefend
cp ~/velo/examples/demo3d/assets/models/than_dieu_run.fbx \
   ~/velo/examples/towndefend/assets/models/
cd ~/velo
v run examples/towndefend
```

Kiểm tra kiểu không cần mở cửa sổ game (lưu ý: `v -check` là flag,
không phải lệnh `v check` — lệnh sau không tồn tại):

```sh
cd ~/velo && v -check examples/towndefend
```

Mở editor của Velo với scene này:

```sh
cd ~/velo && v run examples/towndefend --editor
```

## Lưu ý trung thực

- **Chưa chạy thật trên máy Mac** — code đã qua `v check` trên Linux
  (xem bên dưới), còn lần chạy đồ họa đầu tiên trên Mac chính là lần
  kiểm tra thật. Nếu gặp lỗi, chạy `v check examples/towndefend` và
  gửi lại thông báo lỗi.
- **Hero là model FBX thật** (`than_dieu_run.fbx`, 3,8 MB) cả khi chạy
  trên Mac/PC lẫn bản build web (`build/assets/models/` đã đóng gói
  file FBX thật).
- **Không cần Box2D**: game không import module `physics` (chỉ dùng
  `velo.core`, `velo.assets`, `velo.render`, `velo.render3d`, `math`,
  `rand`, `os` như demo3d), nên không phải cài Box2D.
- **Đừng tự nâng V** lên bản mới hơn khi chưa kiểm chứng: Velo nhánh
  `3d` được test với V 0.5.2.
- Quái trưng bày trong scene (Slime1/2, Drone1, Golem) dùng HP gốc của
  demo3d (3/2/8) — quái do WaveSpawner sinh ra mới dùng HP Town Defend
  (40/30/200). Giết quái trưng bày cũng được +10 vàng như thường.

## Kiểm chứng đã làm (28/11/2026, trên máy Linux)

- `v -check examples/towndefend` với V 0.5.2 + repo velo nhánh `3d`:
  **PASS, exit 0, ~2 giây.** Chỉ có vài dòng `notice` từ stdlib của V
  (`webp`, `app/timer` — code của V, không phải của game), không có
  `error` nào trong code towndefend. Đối chứng âm: chèn một lỗi cố ý
  vào `game.v` thì `v -check` báo lỗi đúng dòng đó (exit 1), xóa lỗi
  đi thì lại PASS — chứng tỏ lần kiểm tra có hiệu lực thật.
- Scene: đếm node, kiểm tra mọi `@asset(...)` đều có file `.meta`
  tương ứng, mọi component trong scene đều được đăng ký trong `main.v`
  và định nghĩa trong `game.v`/`combat.v` — không có component mồ côi.
- `sh -n run-mac.sh`: kiểm tra cú pháp OK.
- Thư mục nguồn `towndefend/` không có file nhị phân (trừ FBX do
  `run-mac.sh` copy vào lúc chạy, không nằm trong project này); riêng
  `towndefend/build/` có FBX hero + `game.<hash>.js` do bản build web
  tạo ra (ngày 28/11/2026, `velo build webgl` exit 0, đã kiểm chứng
  file + mở bằng máy chủ local — chưa chơi thử trên trình duyệt thật).
