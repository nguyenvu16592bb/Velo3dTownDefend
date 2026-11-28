# Velo3dTownDefend

Repo demo + game 3D theo Velo Engine
([velo-engine/velo](https://github.com/velo-engine/velo/tree/3d), nhánh `3d`).

## Có gì trong repo

| Thứ | Mở ở đâu |
| --- | --- |
| **Game Town Defend** — ví dụ game đúng cấu trúc `examples/demo3d`, chạy trên Mac/PC bằng Velo engine desktop (`v run examples/towndefend`) | Thư mục [`towndefend/`](https://github.com/nguyenvu16592bb/Velo3dTownDefend/tree/main/towndefend) — đọc `towndefend/README.md`, chạy `towndefend/run-mac.sh` trên Mac |
| **Demo 3D gốc** — scene + code V gốc của Velo, và trang chơi được trên điện thoại | `demo3d.html` (xem mục Demo3d gốc bên dưới) |
| `prefabs/` | 7 prefab gốc demo3d (slime, drone, golem, torch, tree, crystal, orb), copy nguyên văn, md5 khớp với upstream |

## Nói thẳng trước: Velo web chỉ làm 2D

- `velo-engine.js` — bản runtime WebGL trên web của Velo — **chỉ làm 2D**,
  không có ký hiệu 3D nào, **không chạy được game 3D**.
- Trang `demo3d.html` là bản port **Three.js** đọc lại file `.scene` —
  giống cách MapEditor VeloImport của studio — không phải Velo web chạy 3D.
- Game 3D thật (Town Defend) chỉ chạy trên Mac/PC bằng Velo engine
  desktop. Không có file nhị phân / FBX nào trong repo này (hero FBX
  3,8 MB được `run-mac.sh` copy từ repo Velo gốc lúc chạy).

## Ghi chú dọn dẹp (28/11/2026)

Bản Town Defend đầu tiên (file scene + viewer web ở thư mục gốc) đã được
gỡ: file scene đó dùng các component không tồn tại trong Velo engine nên
không thể chạy thật trong editor/engine. Bản thay thế đúng — đã kiểm
chứng bằng `v -check` với V 0.5.2 — nằm trong thư mục `towndefend/`
(`main.v`, `game.v`, `combat.v`, `assets/scenes/main.scene`,
`assets/prefabs/`). Trang `index.html` ở thư mục gốc giờ chỉ còn là
trang dẫn (landing page) tới 2 thứ trên.

## Mở trên điện thoại

GitHub Pages đã bật trên repo này:

- Trang dẫn: **https://nguyenvu16592bb.github.io/Velo3dTownDefend/**
- Chơi demo 3D gốc: **https://nguyenvu16592bb.github.io/Velo3dTownDefend/demo3d.html**

## Demo3d gốc (velo-engine/velo@3d)

Thêm ngày 2026-11-28 (đã đẩy lên GitHub, commit `ec4b4ff`): scene demo 3D **gốc** của
Velo Engine, copy nguyên văn từ repo
[velo-engine/velo](https://github.com/velo-engine/velo/tree/3d),
branch `3d`, tree SHA `91d04dbe76ad05c1558349b8f1e6cb22b864cf8b`.

| File | Nội dung |
| --- | --- |
| `demo3d/main.scene` (8.471 B, md5 `1b9f625e…`) | Scene gốc: arena hoàng hôn, 89 node — Ground 240, Plaza, Pond, Portal, HealSpring, 4 đuốc, 7 cây, 3 pha lê, Slime x2, Drone x2, Golem, 2 runner vang/bóng, Hero, HUD |
| `demo3d/main.scene.meta` | `id: d3a10001`, `kind: scene`, `version: 1` |
| `demo3d/main.v` / `game.v` / `combat.v` | Code game thật bằng V (1.426 / 17.150 / 17.285 B) |
| `demo3d/README.md` | Ghi nguồn, cách chạy thật, ghi chú model hero |
| `demo3d.html` | Viewer Three.js chơi được trên điện thoại (đọc `demo3d/main.scene` lúc chạy) |
| `prefabs/` (đã có từ trước) | 7 prefab gốc demo3d, md5 khớp với upstream |

**Nói thẳng:** demo 3D thật chỉ chạy trên desktop bằng
`v run examples/demo3d` (V + gg/sokol). Runtime WebGL trên web của
Velo chỉ làm 2D, không chạy được scene này — `demo3d.html` là bản
port Three.js đọc lại file `.scene`, giống như `index.html` của
Town Defend. Nhánh `3d` của repo velo **không có file LICENSE**
(đã kiểm tra LICENSE / LICENSE.md / COPYING / GitHub license API —
đều 404), nên các file demo3d ở đây chỉ dùng để demo / tham khảo,
ghi rõ nguồn.

**Mở trên điện thoại** (sau khi đẩy + bật Pages):
**https://nguyenvu16592bb.github.io/Velo3dTownDefend/demo3d.html**

**Điều khiển:** joystick trái dưới để di chuyển hero, nút **⚔ Chém**
phải dưới để chém quái trước mặt, kéo vùng trống để xoay camera,
chụm 2 ngón để zoom. Nhặt đủ 10 orb là thắng; HP về 0 là thua.
Đứng trên HealSpring (vòng xanh) để hồi máu.

**Model hero:** `main.scene` tham chiếu `than_dieu_run.fbx`
(3,8 MB, Mixamo "Fast Run") — file nhị phân nên **không có** trong
repo này; trong `demo3d.html` hero chỉ là hình khối đơn giản. Muốn
có file thật trong repo, bạn upload qua GitHub web UI vào
`demo3d/assets/models/` (xem `demo3d/README.md`).
