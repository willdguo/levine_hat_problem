import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part2496 : Holds entry 2496 2504 := @tile entry 2496 8 (by kernel_check_true)
private theorem part2504 : Holds entry 2504 2512 := @tile entry 2504 8 (by kernel_check_true)
private theorem part2512 : Holds entry 2512 2520 := @tile entry 2512 8 (by kernel_check_true)
private theorem part2520 : Holds entry 2520 2528 := @tile entry 2520 8 (by kernel_check_true)
private theorem part2528 : Holds entry 2528 2536 := @tile entry 2528 8 (by kernel_check_true)
private theorem part2536 : Holds entry 2536 2544 := @tile entry 2536 8 (by kernel_check_true)
private theorem part2544 : Holds entry 2544 2552 := @tile entry 2544 8 (by kernel_check_true)
private theorem part2552 : Holds entry 2552 2560 := @tile entry 2552 8 (by kernel_check_true)
private theorem part2560 : Holds entry 2560 2568 := @tile entry 2560 8 (by kernel_check_true)
private theorem part2568 : Holds entry 2568 2576 := @tile entry 2568 8 (by kernel_check_true)
private theorem part2576 : Holds entry 2576 2584 := @tile entry 2576 8 (by kernel_check_true)
private theorem part2584 : Holds entry 2584 2592 := @tile entry 2584 8 (by kernel_check_true)

theorem check2496 : Holds entry 2496 2592 := (join (join (join part2496 (join part2504 part2512)) (join part2520 (join part2528 part2536))) (join (join part2544 (join part2552 part2560)) (join part2568 (join part2576 part2584))))

end Levine.RawPhysical
