import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w3_192 : Holds (test 3) 192 204 := @tile (test 3) 192 12 (by kernel_check_true)
private theorem w3_204 : Holds (test 3) 204 216 := @tile (test 3) 204 12 (by kernel_check_true)
private theorem w3_216 : Holds (test 3) 216 228 := @tile (test 3) 216 12 (by kernel_check_true)
private theorem w3_228 : Holds (test 3) 228 240 := @tile (test 3) 228 12 (by kernel_check_true)
private theorem w3_240 : Holds (test 3) 240 252 := @tile (test 3) 240 12 (by kernel_check_true)
private theorem w3_252 : Holds (test 3) 252 264 := @tile (test 3) 252 12 (by kernel_check_true)
private theorem w3_264 : Holds (test 3) 264 276 := @tile (test 3) 264 12 (by kernel_check_true)
private theorem w3_276 : Holds (test 3) 276 288 := @tile (test 3) 276 12 (by kernel_check_true)
private theorem w3_288 : Holds (test 3) 288 300 := @tile (test 3) 288 12 (by kernel_check_true)
private theorem w3_300 : Holds (test 3) 300 312 := @tile (test 3) 300 12 (by kernel_check_true)
private theorem w3_312 : Holds (test 3) 312 324 := @tile (test 3) 312 12 (by kernel_check_true)
private theorem w3_324 : Holds (test 3) 324 336 := @tile (test 3) 324 12 (by kernel_check_true)
private theorem w3_336 : Holds (test 3) 336 348 := @tile (test 3) 336 12 (by kernel_check_true)
private theorem w3_348 : Holds (test 3) 348 360 := @tile (test 3) 348 12 (by kernel_check_true)
private theorem w3_360 : Holds (test 3) 360 372 := @tile (test 3) 360 12 (by kernel_check_true)
private theorem w3_372 : Holds (test 3) 372 384 := @tile (test 3) 372 12 (by kernel_check_true)

theorem segment3_192 : Holds (test 3) 192 384 := (join (join (join (join w3_192 w3_204) (join w3_216 w3_228)) (join (join w3_240 w3_252) (join w3_264 w3_276))) (join (join (join w3_288 w3_300) (join w3_312 w3_324)) (join (join w3_336 w3_348) (join w3_360 w3_372))))

end Levine.WeightedStarTests
