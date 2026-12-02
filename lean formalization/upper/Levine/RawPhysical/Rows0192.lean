import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part192 : Holds entry 192 200 := @tile entry 192 8 (by kernel_check_true)
private theorem part200 : Holds entry 200 208 := @tile entry 200 8 (by kernel_check_true)
private theorem part208 : Holds entry 208 216 := @tile entry 208 8 (by kernel_check_true)
private theorem part216 : Holds entry 216 224 := @tile entry 216 8 (by kernel_check_true)
private theorem part224 : Holds entry 224 232 := @tile entry 224 8 (by kernel_check_true)
private theorem part232 : Holds entry 232 240 := @tile entry 232 8 (by kernel_check_true)
private theorem part240 : Holds entry 240 248 := @tile entry 240 8 (by kernel_check_true)
private theorem part248 : Holds entry 248 256 := @tile entry 248 8 (by kernel_check_true)
private theorem part256 : Holds entry 256 264 := @tile entry 256 8 (by kernel_check_true)
private theorem part264 : Holds entry 264 272 := @tile entry 264 8 (by kernel_check_true)
private theorem part272 : Holds entry 272 280 := @tile entry 272 8 (by kernel_check_true)
private theorem part280 : Holds entry 280 288 := @tile entry 280 8 (by kernel_check_true)

theorem check192 : Holds entry 192 288 := (join (join (join part192 (join part200 part208)) (join part216 (join part224 part232))) (join (join part240 (join part248 part256)) (join part264 (join part272 part280))))

end Levine.RawPhysical
