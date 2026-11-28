Hero model — NOT included in this folder.
=========================================

The hero (and the two echo runners) use the model than_dieu_run.fbx,
asset id a3d0f8b1 (see than_dieu_run.fbx.meta next to this file). The FBX
itself is a 3.8 MB binary file, so it is NOT stored here.

How it gets here (automatic):
  run-mac.sh copies it from the upstream Velo repo you already cloned:
    $VELO_DIR/examples/demo3d/assets/models/than_dieu_run.fbx
  into this folder before running the game. You do nothing by hand.

How to do it by hand (if you ever need to):
  cp ~/velo/examples/demo3d/assets/models/than_dieu_run.fbx \
     <this folder>/than_dieu_run.fbx

Without the file the game cannot start: the scene references the model
through @asset("a3d0f8b1") and the asset database fails to load the scene.
If you see an asset error at startup, this missing file is the first
thing to check.
