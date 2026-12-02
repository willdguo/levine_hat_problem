import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part0 : Holds entry 0 8 := @tile entry 0 8 (by kernel_check_true)
private theorem part8 : Holds entry 8 16 := @tile entry 8 8 (by kernel_check_true)
private theorem part16 : Holds entry 16 24 := @tile entry 16 8 (by kernel_check_true)
private theorem part24 : Holds entry 24 32 := @tile entry 24 8 (by kernel_check_true)
private theorem part32 : Holds entry 32 40 := @tile entry 32 8 (by kernel_check_true)
private theorem part40 : Holds entry 40 48 := @tile entry 40 8 (by kernel_check_true)
private theorem part48 : Holds entry 48 56 := @tile entry 48 8 (by kernel_check_true)
private theorem part56 : Holds entry 56 64 := @tile entry 56 8 (by kernel_check_true)
private theorem part64 : Holds entry 64 72 := @tile entry 64 8 (by kernel_check_true)
private theorem part72 : Holds entry 72 80 := @tile entry 72 8 (by kernel_check_true)
private theorem part80 : Holds entry 80 88 := @tile entry 80 8 (by kernel_check_true)
private theorem part88 : Holds entry 88 96 := @tile entry 88 8 (by kernel_check_true)

theorem check0 : Holds entry 0 96 := (join (join (join part0 (join part8 part16)) (join part24 (join part32 part40))) (join (join part48 (join part56 part64)) (join part72 (join part80 part88))))

end Levine.RawPhysical
