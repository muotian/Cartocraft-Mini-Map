
# level ground
execute if block ^ ^ ^0.5 #white:transparent run return run function white:move/prism_oath/s1/move

# walking on slabs (feet are above the bottom half)
execute if block ^ ^ ^0.5 #slabs[type=bottom] if block ^ ^-0.5 ^0.5 #slabs[type=bottom] run return run function white:move/prism_oath/s1/move

# 1.5 blocks high, never step over
execute if block ^ ^ ^0.5 #fences run return fail
execute if block ^ ^ ^0.5 #walls run return fail
execute if block ^ ^ ^0.5 #fence_gates run return fail

# step up : dirt path, slab, block, stairs from a half block
execute positioned ~ ~0.0625 ~ if function white:move/prism_oath/s1/can_step run return run function white:move/prism_oath/s1/move
execute positioned ~ ~0.5 ~ if function white:move/prism_oath/s1/can_step run return run function white:move/prism_oath/s1/move
execute positioned ~ ~1 ~ if function white:move/prism_oath/s1/can_step run return run function white:move/prism_oath/s1/move
execute if block ^ ^1 ^0.5 #stairs positioned ~ ~1.5 ~ if function white:move/prism_oath/s1/can_step run return run function white:move/prism_oath/s1/move
