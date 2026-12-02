import Levine.RawPhysical.Tables

namespace Levine.RawPhysical

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part288 : Holds entry 288 296 := @tile entry 288 8 (by kernel_check_true)
private theorem part296 : Holds entry 296 304 := @tile entry 296 8 (by kernel_check_true)
private theorem part304 : Holds entry 304 312 := @tile entry 304 8 (by kernel_check_true)
private theorem part312 : Holds entry 312 320 := @tile entry 312 8 (by kernel_check_true)
private theorem part320 : Holds entry 320 328 := @tile entry 320 8 (by kernel_check_true)
private theorem part328 : Holds entry 328 336 := @tile entry 328 8 (by kernel_check_true)
private theorem part336 : Holds entry 336 344 := @tile entry 336 8 (by kernel_check_true)
private theorem part344 : Holds entry 344 352 := @tile entry 344 8 (by kernel_check_true)
private theorem part352 : Holds entry 352 360 := @tile entry 352 8 (by kernel_check_true)
private theorem part360 : Holds entry 360 368 := @tile entry 360 8 (by kernel_check_true)
private theorem part368 : Holds entry 368 376 := @tile entry 368 8 (by kernel_check_true)
private theorem part376 : Holds entry 376 384 := @tile entry 376 8 (by kernel_check_true)

theorem check288 : Holds entry 288 384 := (join (join (join part288 (join part296 part304)) (join part312 (join part320 part328))) (join (join part336 (join part344 part352)) (join part360 (join part368 part376))))

end Levine.RawPhysical
