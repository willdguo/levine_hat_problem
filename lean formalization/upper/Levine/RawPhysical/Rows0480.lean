import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part480 : Holds entry 480 488 := @tile entry 480 8 (by kernel_check_true)
private theorem part488 : Holds entry 488 496 := @tile entry 488 8 (by kernel_check_true)
private theorem part496 : Holds entry 496 504 := @tile entry 496 8 (by kernel_check_true)
private theorem part504 : Holds entry 504 512 := @tile entry 504 8 (by kernel_check_true)
private theorem part512 : Holds entry 512 520 := @tile entry 512 8 (by kernel_check_true)
private theorem part520 : Holds entry 520 528 := @tile entry 520 8 (by kernel_check_true)
private theorem part528 : Holds entry 528 536 := @tile entry 528 8 (by kernel_check_true)
private theorem part536 : Holds entry 536 544 := @tile entry 536 8 (by kernel_check_true)
private theorem part544 : Holds entry 544 552 := @tile entry 544 8 (by kernel_check_true)
private theorem part552 : Holds entry 552 560 := @tile entry 552 8 (by kernel_check_true)
private theorem part560 : Holds entry 560 568 := @tile entry 560 8 (by kernel_check_true)
private theorem part568 : Holds entry 568 576 := @tile entry 568 8 (by kernel_check_true)

theorem check480 : Holds entry 480 576 := (join (join (join part480 (join part488 part496)) (join part504 (join part512 part520))) (join (join part528 (join part536 part544)) (join part552 (join part560 part568))))

end Levine.RawPhysical
