import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part384 : Holds entry 384 392 := @tile entry 384 8 (by kernel_check_true)
private theorem part392 : Holds entry 392 400 := @tile entry 392 8 (by kernel_check_true)
private theorem part400 : Holds entry 400 408 := @tile entry 400 8 (by kernel_check_true)
private theorem part408 : Holds entry 408 416 := @tile entry 408 8 (by kernel_check_true)
private theorem part416 : Holds entry 416 424 := @tile entry 416 8 (by kernel_check_true)
private theorem part424 : Holds entry 424 432 := @tile entry 424 8 (by kernel_check_true)
private theorem part432 : Holds entry 432 440 := @tile entry 432 8 (by kernel_check_true)
private theorem part440 : Holds entry 440 448 := @tile entry 440 8 (by kernel_check_true)
private theorem part448 : Holds entry 448 456 := @tile entry 448 8 (by kernel_check_true)
private theorem part456 : Holds entry 456 464 := @tile entry 456 8 (by kernel_check_true)
private theorem part464 : Holds entry 464 472 := @tile entry 464 8 (by kernel_check_true)
private theorem part472 : Holds entry 472 480 := @tile entry 472 8 (by kernel_check_true)

theorem check384 : Holds entry 384 480 := (join (join (join part384 (join part392 part400)) (join part408 (join part416 part424))) (join (join part432 (join part440 part448)) (join part456 (join part464 part472))))

end Levine.RawPhysical
