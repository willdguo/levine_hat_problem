import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2784 : Holds entry 2784 2792 := @tile entry 2784 8 (by kernel_check_true)
private theorem part2792 : Holds entry 2792 2800 := @tile entry 2792 8 (by kernel_check_true)
private theorem part2800 : Holds entry 2800 2808 := @tile entry 2800 8 (by kernel_check_true)
private theorem part2808 : Holds entry 2808 2816 := @tile entry 2808 8 (by kernel_check_true)
private theorem part2816 : Holds entry 2816 2824 := @tile entry 2816 8 (by kernel_check_true)
private theorem part2824 : Holds entry 2824 2832 := @tile entry 2824 8 (by kernel_check_true)
private theorem part2832 : Holds entry 2832 2840 := @tile entry 2832 8 (by kernel_check_true)
private theorem part2840 : Holds entry 2840 2848 := @tile entry 2840 8 (by kernel_check_true)
private theorem part2848 : Holds entry 2848 2856 := @tile entry 2848 8 (by kernel_check_true)
private theorem part2856 : Holds entry 2856 2864 := @tile entry 2856 8 (by kernel_check_true)
private theorem part2864 : Holds entry 2864 2872 := @tile entry 2864 8 (by kernel_check_true)
private theorem part2872 : Holds entry 2872 2880 := @tile entry 2872 8 (by kernel_check_true)

theorem check2784 : Holds entry 2784 2880 := (join (join (join part2784 (join part2792 part2800)) (join part2808 (join part2816 part2824))) (join (join part2832 (join part2840 part2848)) (join part2856 (join part2864 part2872))))

end Levine.RawPhysical
