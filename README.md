# Velo Town Defend — Demo 3D

Demo thủ thành 3D theo định dạng scene của Velo: quái vật chui ra từ Portal
ở phía Nam, đi dọc đường qua Cổng vào Town Hall; 4 tháp cung thủ ở 4 góc
tường tự động bắn hạ chúng. Chặn hết 5 đợt là thắng, Town HP về 0 là thua.

## Nói thẳng trước: Velo web chỉ làm 2D

- `velo-engine.js` — bản runtime WebGL trên web của Velo — **chỉ làm 2D**,
  không có ký hiệu 3D nào, **không chạy được scene 3D này**. Không có cách
  nào "bật" nó chạy 3D.
- `town-defend.scene` là file `.scene` thật theo định dạng Velo editor
  desktop (cùng kiểu với `demo3d` trong `main.scene`): mở được trong
  **Velo editor desktop**.
- `index.html` là viewer độc lập bằng **Three.js**: nó đọc
  `town-defend.scene` (lấy vị trí Torch/Tree/Crystal, đếm node) rồi vẽ lại
  thị trấn và cho chơi được luôn. Đây là cách "JS port" — giống như
  MapEditor VeloImport của studio — không phải Velo web chạy 3D.

## File trong repo

| File | Nội dung |
| --- | --- |
| `index.html` | Viewer + game Three.js r128 (CDN), chơi bằng cảm ứng |
| `town-defend.scene` | Scene Velo thật: Environment3D hoàng hôn, Sun, Camera3D + FollowCamera theo Hero, Ground 200x200, Plaza, Town Hall, 4 nhà, tường thành + Cổng phía Nam, 4 tháp cung thủ, Portal (z=-28), đường đi, HealSpring, Fireflies, Hero (tham chiếu `@asset("a3d0f8b1")` — chỉ tham chiếu, không kèm file FBX), Slime/Drone/Golem mẫu, HUD bind `town_hp` / `wave` / `gold` / `kills` |
| `prefabs/slime.scene` + `.meta` | Prefab Slime (`d3a10003`) |
| `prefabs/drone.scene` + `.meta` | Prefab Drone (`d3a10004`) |
| `prefabs/golem.scene` + `.meta` | Prefab Golem (`d3a10005`) |
| `prefabs/torch.scene` + `.meta` | Prefab Torch (`d3a10006`) |
| `prefabs/tree.scene` + `.meta` | Prefab Tree (`d3a10007`) |
| `prefabs/crystal.scene` + `.meta` | Prefab Crystal (`d3a10008`) |
| `prefabs/orb.scene` + `.meta` | Prefab Orb (`d3a10002`, giữ nguyên từ demo3d) |

Các prefab được copy nguyên văn từ fixture demo3d, md5 khớp 100%.
Không có file nhị phân / FBX nào trong repo này.

## Mở trên điện thoại

GitHub Pages **CHƯA bật** trên repo này — sau khi push, bạn cần bật Pages
cho repo `nguyenvu16592bb/Velo3dTownDefend` (Settings → Pages → Branch:
`main`), rồi mở:

**https://nguyenvu16592bb.github.io/Velo3dTownDefend/**

Mở bằng file cũng được: viewer có bố cục dự phòng sẵn trong code nên vẫn
hiện thị trấn và chơi được ngay cả khi không tải được file `.scene`.

## Điều khiển (cảm ứng, không cần bàn phím)

- **Kéo 1 ngón**: xoay camera quanh thị trấn
- **Chụm 2 ngón**: phóng to / thu nhỏ
- **▶ Bắt đầu đợt**: gọi đợt quái tiếp theo từ Portal
- **↻ Chơi lại**: reset HP / đợt / vàng / số quái đã hạ

## Luật chơi

- Đợt N có `4 + 2N` quái: Slime (HP 40, đi bộ), Drone (HP 30, bay, từ đợt 2),
  Golem (HP 200, từ đợt 3, 1 con cuối đợt).
- Quái đi từ Portal (z=-28) qua Cổng (z=-14) tới Town Hall (z=8), tốc độ
  ~1,2–2 m/s (Golem chậm hơn, ~0,9 m/s).
- 4 tháp cung thủ tự bắn: tầm 12, bắn mỗi 0,8 giây, sát thương 20.
- Quái tới Town Hall: −10 HP (Golem −25) rồi biến mất.
- Hạ 1 quái: +10 vàng. Dọn sạch 1 đợt: +50 vàng.
- **Thắng**: dọn sạch đợt 5. **Thua**: Town HP về 0.

## Giới hạn đã biết (nói thật)

- Chưa thử trên điện thoại thật — mới kiểm tra bằng máy chủ thử nội bộ.
- Hero trong viewer là hình khối đơn giản, không phải model FBX
  `than_dieu_run.fbx` / `@asset("a3d0f8b1")` trong file `.scene`.
- Viewer không chạy bằng Velo web runtime (nó chỉ làm 2D) mà là bản port
  Three.js đọc lại file `.scene`.
- Đuốc chỉ dùng 2 đèn điểm thật (Portal + 1 đuốc) để nhẹ máy điện thoại,
  các đuốc còn lại dùng vật liệu phát sáng.

## Demo3d gốc (velo-engine/velo@3d)

Thêm ngày 2026-11-28 (chưa đẩy lên GitHub): scene demo 3D **gốc** của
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
