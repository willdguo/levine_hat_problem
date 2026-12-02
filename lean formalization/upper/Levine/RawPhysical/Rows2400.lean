import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2400 : Holds entry 2400 2408 := @tile entry 2400 8 (by kernel_check_true)
private theorem part2408 : Holds entry 2408 2416 := @tile entry 2408 8 (by kernel_check_true)
private theorem part2416 : Holds entry 2416 2424 := @tile entry 2416 8 (by kernel_check_true)
private theorem part2424 : Holds entry 2424 2432 := @tile entry 2424 8 (by kernel_check_true)
private theorem part2432 : Holds entry 2432 2440 := @tile entry 2432 8 (by kernel_check_true)
private theorem part2440 : Holds entry 2440 2448 := @tile entry 2440 8 (by kernel_check_true)
private theorem part2448 : Holds entry 2448 2456 := @tile entry 2448 8 (by kernel_check_true)
private theorem part2456 : Holds entry 2456 2464 := @tile entry 2456 8 (by kernel_check_true)
private theorem part2464 : Holds entry 2464 2472 := @tile entry 2464 8 (by kernel_check_true)
private theorem part2472 : Holds entry 2472 2480 := @tile entry 2472 8 (by kernel_check_true)
private theorem part2480 : Holds entry 2480 2488 := @tile entry 2480 8 (by kernel_check_true)
private theorem part2488 : Holds entry 2488 2496 := @tile entry 2488 8 (by kernel_check_true)

theorem check2400 : Holds entry 2400 2496 := (join (join (join part2400 (join part2408 part2416)) (join part2424 (join part2432 part2440))) (join (join part2448 (join part2456 part2464)) (join part2472 (join part2480 part2488))))

end Levine.RawPhysical
