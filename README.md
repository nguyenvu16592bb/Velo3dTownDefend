# Velo3dTownDefend

Repo demo + game 3D theo Velo Engine
([velo-engine/velo](https://github.com/velo-engine/velo/tree/3d), nhánh `3d`).

## Có gì trong repo

| Thứ | Mở ở đâu |
| --- | --- |
| **Game Town Defend** — ví dụ game đúng cấu trúc `examples/demo3d`, chạy trên Mac/PC bằng Velo engine desktop (`v run examples/towndefend`) | Thư mục [`towndefend/`](https://github.com/nguyenvu16592bb/Velo3dTownDefend/tree/main/towndefend) — đọc `towndefend/README.md`, chạy `towndefend/run-mac.sh` trên Mac |
| **Demo 3D gốc** — scene + code V gốc của Velo, chơi được trên web bằng bản build Velo | [`demo3d/build/`](https://github.com/nguyenvu16592bb/Velo3dTownDefend/tree/main/demo3d/build) (xem mục Demo3d gốc bên dưới) |
| `prefabs/` | 7 prefab gốc demo3d (slime, drone, golem, torch, tree, crystal, orb), copy nguyên văn, md5 khớp với upstream |

## Nói thẳng trước: đã có bản build web bằng chính engine Velo

- Cả 2 game đều có bản build web thật bằng `velo build webgl` (nhánh `3d`):
  `towndefend/build/` và `demo3d/build/` — code V dịch sang JavaScript,
  chạy trên runtime WebGL của Velo, **có vẽ 3D** (`render3d.ts`).
- Nhận định cũ "Velo web chỉ làm 2D" là **sai với nhánh `3d`**: nó rút ra
  từ file `velo-engine.js` cũ — bản build của một game 2D nên không có
  ký hiệu 3D. Runtime WebGL nhánh `3d` có đủ `Renderer3D` /
  `SkinnedModel3D` / `Camera3D`, và README gốc cũng ghi demo3d chạy
  được trên trình duyệt.
- Bản game Three.js (`demo3d.html`) đã **xóa** (commit `ac08c4da`).
- File FBX hero 3,8 MB **có** trong `towndefend/build/assets/models/` và
  `demo3d/build/assets/models/` (do bản build web đóng gói vào); thư mục
  nguồn `towndefend/assets/models/` và `demo3d/assets/models/` vẫn chỉ
  giữ file `.meta` (FBX lấy từ repo Velo gốc lúc build/chạy).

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
- Chơi Town Defend trên web: **https://nguyenvu16592bb.github.io/Velo3dTownDefend/towndefend/build/**
- Chơi demo 3D gốc trên web: **https://nguyenvu16592bb.github.io/Velo3dTownDefend/demo3d/build/**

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
| `demo3d/build/` | Bản build web bằng chính engine Velo (`velo build webgl`): `index.html` + `game.<hash>.js` + `assets/` (kèm FBX hero 3,8 MB) |
| `prefabs/` (đã có từ trước) | 7 prefab gốc demo3d, md5 khớp với upstream |

**Nói thẳng:** demo 3D thật chạy trên desktop bằng
`v run examples/demo3d` (V + gg/sokol), và giờ cũng chạy trên web bằng
bản build `demo3d/build/` (`velo build webgl`, nhánh `3d` — runtime
WebGL nhánh này có vẽ 3D). Bản game Three.js cũ (`demo3d.html`) đã xóa.
Nhánh `3d` của repo velo **không có file LICENSE**
(đã kiểm tra LICENSE / LICENSE.md / COPYING / GitHub license API —
đều 404), nên các file demo3d ở đây chỉ dùng để demo / tham khảo,
ghi rõ nguồn.

**Mở trên điện thoại** (sau khi đẩy + bật Pages):
**https://nguyenvu16592bb.github.io/Velo3dTownDefend/demo3d/build/**

**Điều khiển:** theo code game gốc — WASD di chuyển, J chém, K bắn
đạn phép (xem bảng điều khiển trong `towndefend/README.md`; demo3d
dùng cùng bộ phím). Nhặt đủ 10 orb là thắng; HP về 0 là thua.
Đứng trên HealSpring (vòng xanh) để hồi máu. Chưa chơi thử bản web
này trên điện thoại thật — mới kiểm chứng file + mở bằng máy chủ local.

**Model hero:** `main.scene` tham chiếu `than_dieu_run.fbx`
(3,8 MB, Mixamo "Fast Run") — file này **có** trong
`demo3d/build/assets/models/` (bản build web đóng gói vào, sha256 khớp
file gốc upstream), nên hero trong bản web là model thật, không còn là
hình khối thay thế. Thư mục nguồn `demo3d/assets/models/` vẫn chỉ có
file `.meta` (xem `demo3d/README.md`).
