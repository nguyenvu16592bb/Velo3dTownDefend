module main

import os
import velo.app
import velo.core
import velo.render3d

// Velo 3D Town Defend — defend the town from 5 waves of monsters coming through the Portal.
// Same shape as examples/demo3d (velo-engine/velo, branch 3d): one module, the same
// app.new + set_renderer + register + store + run flow.
//   v run examples/towndefend        (from the velo repo root, on macOS or PC)
fn main() {
	mut game := app.new(
		title:      'Velo Engine — Town Defend 3D'
		assets_dir: os.join_path(os.dir(@FILE), 'assets')
		scene:      'scenes/main.scene'
		width:      1280
		height:     720
		app_id:     'velo-towndefend'
		background: core.rgba(88, 78, 138, 255)
	) or {
		eprintln(err)
		exit(1)
	}
	set_renderer(render3d.install(mut game)) // 3D components + the 3D pass
	game.registry.register[HeroController]()
	game.registry.register[FollowCamera]()
	game.registry.register[PathRunner]()
	game.registry.register[SlimeHop]()
	game.registry.register[DroneHover]()
	game.registry.register[GolemWalk]()
	game.registry.register[OrbPickup]()
	game.registry.register[OrbSpawner]()
	game.registry.register[Bob3D]()
	game.registry.register[Spin3D]()
	game.registry.register[Pulse3D]()
	game.registry.register[StatsLabel]()
	game.registry.register[Health]()
	game.registry.register[HeroCombat]()
	game.registry.register[Projectile]()
	game.registry.register[GolemSlam]()
	game.registry.register[DroneGun]()
	game.registry.register[HealZone]()
	game.registry.register[WaveSpawner]()
	game.registry.register[EnemyWalk]()
	game.registry.register[TowerDefense]()
	game.registry.register[TowerShot]()
	game.registry.register[TownHealth]()
	game.registry.register[EnemyAttack]()
	game.store.set_int('town_hp', 100)
	game.store.set_int('max_town_hp', 100)
	game.store.set_int('wave', 0)
	game.store.set_int('gold', 0)
	game.store.set_int('kills', 0)
	game.store.set_string('status', '')
	game.store.set_string('status_text', '')
	game.run()
}
