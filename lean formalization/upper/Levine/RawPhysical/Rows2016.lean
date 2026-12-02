import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2016 : Holds entry 2016 2024 := @tile entry 2016 8 (by kernel_check_true)
private theorem part2024 : Holds entry 2024 2032 := @tile entry 2024 8 (by kernel_check_true)
private theorem part2032 : Holds entry 2032 2040 := @tile entry 2032 8 (by kernel_check_true)
private theorem part2040 : Holds entry 2040 2048 := @tile entry 2040 8 (by kernel_check_true)
private theorem part2048 : Holds entry 2048 2056 := @tile entry 2048 8 (by kernel_check_true)
private theorem part2056 : Holds entry 2056 2064 := @tile entry 2056 8 (by kernel_check_true)
private theorem part2064 : Holds entry 2064 2072 := @tile entry 2064 8 (by kernel_check_true)
private theorem part2072 : Holds entry 2072 2080 := @tile entry 2072 8 (by kernel_check_true)
private theorem part2080 : Holds entry 2080 2088 := @tile entry 2080 8 (by kernel_check_true)
private theorem part2088 : Holds entry 2088 2096 := @tile entry 2088 8 (by kernel_check_true)
private theorem part2096 : Holds entry 2096 2104 := @tile entry 2096 8 (by kernel_check_true)
private theorem part2104 : Holds entry 2104 2112 := @tile entry 2104 8 (by kernel_check_true)

theorem check2016 : Holds entry 2016 2112 := (join (join (join part2016 (join part2024 part2032)) (join part2040 (join part2048 part2056))) (join (join part2064 (join part2072 part2080)) (join part2088 (join part2096 part2104))))

end Levine.RawPhysical
