./bob-linux-x86_64 --version
bob 1.1.1

bob eval --json --out plate.glb --render plate.png plate.pipe
{"ok":true,"elapsed_ms":28717,"parts":{"plate":{"faces":860,"watertight":true,"genus":5,"volume":2.541,"bbox_min":[-2,-1,-0.2],"bbox_max":[2,1,0.2],"material":"steel"}},"lights":1,"written":["plate.glb","plate.png"],"render":"render 1280x720 spp=64 bounces=6 tris=1594 lights=1 threads=2 bvh=2.2ms trace=27799.9ms denoise=757.8ms"}