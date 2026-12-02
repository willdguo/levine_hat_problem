import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2688 : Holds entry 2688 2696 := @tile entry 2688 8 (by kernel_check_true)
private theorem part2696 : Holds entry 2696 2704 := @tile entry 2696 8 (by kernel_check_true)
private theorem part2704 : Holds entry 2704 2712 := @tile entry 2704 8 (by kernel_check_true)
private theorem part2712 : Holds entry 2712 2720 := @tile entry 2712 8 (by kernel_check_true)
private theorem part2720 : Holds entry 2720 2728 := @tile entry 2720 8 (by kernel_check_true)
private theorem part2728 : Holds entry 2728 2736 := @tile entry 2728 8 (by kernel_check_true)
private theorem part2736 : Holds entry 2736 2744 := @tile entry 2736 8 (by kernel_check_true)
private theorem part2744 : Holds entry 2744 2752 := @tile entry 2744 8 (by kernel_check_true)
private theorem part2752 : Holds entry 2752 2760 := @tile entry 2752 8 (by kernel_check_true)
private theorem part2760 : Holds entry 2760 2768 := @tile entry 2760 8 (by kernel_check_true)
private theorem part2768 : Holds entry 2768 2776 := @tile entry 2768 8 (by kernel_check_true)
private theorem part2776 : Holds entry 2776 2784 := @tile entry 2776 8 (by kernel_check_true)

theorem check2688 : Holds entry 2688 2784 := (join (join (join part2688 (join part2696 part2704)) (join part2712 (join part2720 part2728))) (join (join part2736 (join part2744 part2752)) (join part2760 (join part2768 part2776))))

end Levine.RawPhysical
