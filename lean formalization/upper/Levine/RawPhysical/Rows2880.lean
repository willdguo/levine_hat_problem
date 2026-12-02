import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2880 : Holds entry 2880 2888 := @tile entry 2880 8 (by kernel_check_true)
private theorem part2888 : Holds entry 2888 2896 := @tile entry 2888 8 (by kernel_check_true)
private theorem part2896 : Holds entry 2896 2904 := @tile entry 2896 8 (by kernel_check_true)
private theorem part2904 : Holds entry 2904 2912 := @tile entry 2904 8 (by kernel_check_true)
private theorem part2912 : Holds entry 2912 2920 := @tile entry 2912 8 (by kernel_check_true)
private theorem part2920 : Holds entry 2920 2928 := @tile entry 2920 8 (by kernel_check_true)
private theorem part2928 : Holds entry 2928 2936 := @tile entry 2928 8 (by kernel_check_true)
private theorem part2936 : Holds entry 2936 2944 := @tile entry 2936 8 (by kernel_check_true)
private theorem part2944 : Holds entry 2944 2952 := @tile entry 2944 8 (by kernel_check_true)
private theorem part2952 : Holds entry 2952 2960 := @tile entry 2952 8 (by kernel_check_true)
private theorem part2960 : Holds entry 2960 2968 := @tile entry 2960 8 (by kernel_check_true)
private theorem part2968 : Holds entry 2968 2973 := @tile entry 2968 5 (by kernel_check_true)

theorem check2880 : Holds entry 2880 2973 := (join (join (join part2880 (join part2888 part2896)) (join part2904 (join part2912 part2920))) (join (join part2928 (join part2936 part2944)) (join part2952 (join part2960 part2968))))

end Levine.RawPhysical
