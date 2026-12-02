import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2592 : Holds entry 2592 2600 := @tile entry 2592 8 (by kernel_check_true)
private theorem part2600 : Holds entry 2600 2608 := @tile entry 2600 8 (by kernel_check_true)
private theorem part2608 : Holds entry 2608 2616 := @tile entry 2608 8 (by kernel_check_true)
private theorem part2616 : Holds entry 2616 2624 := @tile entry 2616 8 (by kernel_check_true)
private theorem part2624 : Holds entry 2624 2632 := @tile entry 2624 8 (by kernel_check_true)
private theorem part2632 : Holds entry 2632 2640 := @tile entry 2632 8 (by kernel_check_true)
private theorem part2640 : Holds entry 2640 2648 := @tile entry 2640 8 (by kernel_check_true)
private theorem part2648 : Holds entry 2648 2656 := @tile entry 2648 8 (by kernel_check_true)
private theorem part2656 : Holds entry 2656 2664 := @tile entry 2656 8 (by kernel_check_true)
private theorem part2664 : Holds entry 2664 2672 := @tile entry 2664 8 (by kernel_check_true)
private theorem part2672 : Holds entry 2672 2680 := @tile entry 2672 8 (by kernel_check_true)
private theorem part2680 : Holds entry 2680 2688 := @tile entry 2680 8 (by kernel_check_true)

theorem check2592 : Holds entry 2592 2688 := (join (join (join part2592 (join part2600 part2608)) (join part2616 (join part2624 part2632))) (join (join part2640 (join part2648 part2656)) (join part2664 (join part2672 part2680))))

end Levine.RawPhysical
