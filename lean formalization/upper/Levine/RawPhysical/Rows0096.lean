import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part96 : Holds entry 96 104 := @tile entry 96 8 (by kernel_check_true)
private theorem part104 : Holds entry 104 112 := @tile entry 104 8 (by kernel_check_true)
private theorem part112 : Holds entry 112 120 := @tile entry 112 8 (by kernel_check_true)
private theorem part120 : Holds entry 120 128 := @tile entry 120 8 (by kernel_check_true)
private theorem part128 : Holds entry 128 136 := @tile entry 128 8 (by kernel_check_true)
private theorem part136 : Holds entry 136 144 := @tile entry 136 8 (by kernel_check_true)
private theorem part144 : Holds entry 144 152 := @tile entry 144 8 (by kernel_check_true)
private theorem part152 : Holds entry 152 160 := @tile entry 152 8 (by kernel_check_true)
private theorem part160 : Holds entry 160 168 := @tile entry 160 8 (by kernel_check_true)
private theorem part168 : Holds entry 168 176 := @tile entry 168 8 (by kernel_check_true)
private theorem part176 : Holds entry 176 184 := @tile entry 176 8 (by kernel_check_true)
private theorem part184 : Holds entry 184 192 := @tile entry 184 8 (by kernel_check_true)

theorem check96 : Holds entry 96 192 := (join (join (join part96 (join part104 part112)) (join part120 (join part128 part136))) (join (join part144 (join part152 part160)) (join part168 (join part176 part184))))

end Levine.RawPhysical
