import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part960 : Holds entry 960 968 := @tile entry 960 8 (by kernel_check_true)
private theorem part968 : Holds entry 968 976 := @tile entry 968 8 (by kernel_check_true)
private theorem part976 : Holds entry 976 984 := @tile entry 976 8 (by kernel_check_true)
private theorem part984 : Holds entry 984 992 := @tile entry 984 8 (by kernel_check_true)
private theorem part992 : Holds entry 992 1000 := @tile entry 992 8 (by kernel_check_true)
private theorem part1000 : Holds entry 1000 1008 := @tile entry 1000 8 (by kernel_check_true)
private theorem part1008 : Holds entry 1008 1016 := @tile entry 1008 8 (by kernel_check_true)
private theorem part1016 : Holds entry 1016 1024 := @tile entry 1016 8 (by kernel_check_true)
private theorem part1024 : Holds entry 1024 1032 := @tile entry 1024 8 (by kernel_check_true)
private theorem part1032 : Holds entry 1032 1040 := @tile entry 1032 8 (by kernel_check_true)
private theorem part1040 : Holds entry 1040 1048 := @tile entry 1040 8 (by kernel_check_true)
private theorem part1048 : Holds entry 1048 1056 := @tile entry 1048 8 (by kernel_check_true)

theorem check960 : Holds entry 960 1056 := (join (join (join part960 (join part968 part976)) (join part984 (join part992 part1000))) (join (join part1008 (join part1016 part1024)) (join part1032 (join part1040 part1048))))

end Levine.RawPhysical
