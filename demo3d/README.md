# Demo3d gốc — velo-engine/velo (branch 3d)

Scene demo 3D gốc của Velo Engine, copy **nguyên văn** từ repo
[velo-engine/velo](https://github.com/velo-engine/velo/tree/3d), branch `3d`,
tree SHA `91d04dbe76ad05c1558349b8f1e6cb22b864cf8b`, ngày 2026-11-28.
Không sửa một byte nào trong các file dưới đây (kể cả `main.scene`).

> Lưu ý bản quyền: nhánh `3d` của repo velo **không có file LICENSE**
> (đã kiểm tra `LICENSE`, `LICENSE.md`, `LICENCE`, `LICENSE.txt`,
> `COPYING` và GitHub license API — đều 404). Các file ở đây chỉ dùng
> để demo / tham khảo, ghi rõ nguồn như trên.

## File

| File | Nội dung |
| --- | --- |
| `main.scene` (8.471 B, md5 `1b9f625efbc36fa509fda41d1f031474`) | Scene chính: arena hoàng hôn — Ground 240, Plaza, Pond, Portal, HealSpring, 4 đuốc, 7 cây, 3 pha lê, 2 đá, Fireflies, OrbSpawner x10, Slime x2, Drone x2, Golem, 2 runner vang/bóng chạy vòng tròn, Hero, HUD |
| `main.scene.meta` (36 B) | `id: d3a10001`, `kind: scene`, `version: 1` |
| `main.v` (1.426 B) | Điểm vào: tạo app `Velo Engine — 3D demo`, đăng ký 18 component (HeroController, FollowCamera, PathRunner, SlimeHop, DroneHover, GolemWalk, OrbPickup, OrbSpawner, Bob3D, Spin3D, Pulse3D, StatsLabel, Health, HeroCombat, Projectile, GolemSlam, DroneGun, HealZone) |
| `game.v` (17.150 B) | Logic game chính (V) |
| `combat.v` (17.285 B) | Logic chiến đấu (V) |

Prefab của scene (`slime`, `drone`, `golem`, `torch`, `tree`, `crystal`,
`orb`) nằm ở `../prefabs/` — cùng file gốc demo3d, đã có từ trước trong
repo này, md5 khớp.

## Chạy bản demo THẬT (desktop)

```sh
git clone -b 3d https://github.com/velo-engine/velo.git
cd velo
v run examples/demo3d
```

Cần **V 0.5.2** trở lên (engine dùng gg/sokol để vẽ 3D). Đây là cách duy
nhất chạy đúng demo 3D — bản WebGL trên web của Velo **chỉ làm 2D**,
không chạy được scene này.

## Chơi trên điện thoại (bản port Three.js)

Repo này có `../demo3d.html`: viewer Three.js đọc `main.scene` rồi vẽ
lại arena và cho chơi được bằng cảm ứng (joystick di chuyển, nút Chém,
nhặt 10 orb là thắng). Đó là bản port, không phải Velo chạy 3D.

## Model hero KHÔNG có trong repo

`main.scene` tham chiếu hero là `SkinnedModel3D` model
`@asset("a3d0f8b1")` = file `assets/models/than_dieu_run.fbx`
(3.797.328 B, Mixamo "Fast Run"). Đây là **file nhị phân**, không copy
vào repo qua công cụ đẩy file text được. Muốn có nó trong repo, bạn
tự upload file đó qua GitHub web UI vào `demo3d/assets/models/`,
hoặc chạy thẳng repo velo gốc ở trên (đã có sẵn model).
Trong `demo3d.html`, hero chỉ là hình khối đơn giản thay thế.
