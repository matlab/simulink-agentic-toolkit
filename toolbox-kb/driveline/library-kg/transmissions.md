---
type: Simulink Block Category
title: Transmissions
description: Simscape Driveline > Transmissions (7 blocks)
tags: [toolbox-kb, driveline]
status: draft
sources:
  - resource: matlab:sdl_lib
source: toolbox_kb
managed_by: satk
library: Driveline
kb_folder: driveline
category: transmissions
block_count: 7
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Transmissions

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| 10-Speed | sdl_lib/Transmissions/10-Speed | R2023a+ | This transmission is composed of four planetary gearsets controlled by six disk clutches. The clutches are configured to implement ten forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 10 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
| 4-Speed CR-CR | sdl_lib/Transmissions/4-Speed CR-CR | R2023a+ | This transmission is composed of a two planetary gearsets controlled by five friction clutches. The clutches are configured to implement four forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 4 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
| 4-Speed Ravigneaux | sdl_lib/Transmissions/4-Speed Ravigneaux | R2023a+ | This transmission is composed of a Ravigneaux gearset controlled by five friction clutches. The clutches are configured to implement four forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 4 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
| 6-Speed Lepelletier | sdl_lib/Transmissions/6-Speed Lepelletier | R2023a+ | This transmission is composed of a Ravigneaux gearset and a planetary gearset controlled by five friction clutches. The clutches are configured to implement six forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 6 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
| 7-Speed Lepelletier | sdl_lib/Transmissions/7-Speed Lepelletier | R2023a+ | This transmission is composed of a Ravigneaux gearset and a planetary gearset controlled by six friction clutches. The clutches are configured to implement seven forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 7 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
| 8-Speed | sdl_lib/Transmissions/8-Speed | R2023a+ | This transmission is composed of four planetary gearsets controlled by three cone clutches and two brakes. The clutches and brakes are configured to implement eight forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 8 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
| 9-Speed | sdl_lib/Transmissions/9-Speed | R2023a+ | This transmission is composed of four planetary gearsets controlled by two dog clutches, two cone clutches, and two brakes. The clutches and brakes are configured to implement nine forward ratios, one reverse ratio, and neutral. The Gear input accepts a numerical input for the gear: -1 for reverse, 0 for neutral, and 1 to 9 for the forward gears. Connections B (base) and F (follower) are mechanical rotational conserving ports. |
