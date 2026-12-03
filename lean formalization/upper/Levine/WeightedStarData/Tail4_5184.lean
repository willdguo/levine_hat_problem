import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5184 : Holds (test 4) 5184 5196 := @tile (test 4) 5184 12 (by kernel_check_true)

private theorem w4_5196 : Holds (test 4) 5196 5208 := @tile (test 4) 5196 12 (by kernel_check_true)

private theorem w4_5208 : Holds (test 4) 5208 5220 := @tile (test 4) 5208 12 (by kernel_check_true)

private theorem w4_5220 : Holds (test 4) 5220 5232 := @tile (test 4) 5220 12 (by kernel_check_true)

private theorem w4_5232 : Holds (test 4) 5232 5244 := @tile (test 4) 5232 12 (by kernel_check_true)

private theorem w4_5244 : Holds (test 4) 5244 5256 := @tile (test 4) 5244 12 (by kernel_check_true)

private theorem w4_5256 : Holds (test 4) 5256 5268 := @tile (test 4) 5256 12 (by kernel_check_true)

private theorem w4_5268 : Holds (test 4) 5268 5280 := @tile (test 4) 5268 12 (by kernel_check_true)

private theorem w4_5280 : Holds (test 4) 5280 5292 := @tile (test 4) 5280 12 (by kernel_check_true)

private theorem w4_5292 : Holds (test 4) 5292 5304 := @tile (test 4) 5292 12 (by kernel_check_true)

private theorem w4_5304 : Holds (test 4) 5304 5316 := @tile (test 4) 5304 12 (by kernel_check_true)

private theorem w4_5316 : Holds (test 4) 5316 5328 := @tile (test 4) 5316 12 (by kernel_check_true)

private theorem w4_5328 : Holds (test 4) 5328 5340 := @tile (test 4) 5328 12 (by kernel_check_true)

private theorem w4_5340 : Holds (test 4) 5340 5352 := @tile (test 4) 5340 12 (by kernel_check_true)

private theorem w4_5352 : Holds (test 4) 5352 5364 := @tile (test 4) 5352 12 (by kernel_check_true)

private theorem w4_5364 : Holds (test 4) 5364 5376 := @tile (test 4) 5364 12 (by kernel_check_true)

theorem segment4_5184 : Holds (test 4) 5184 5376 := (join (join (join (join w4_5184 w4_5196) (join w4_5208 w4_5220)) (join (join w4_5232 w4_5244) (join w4_5256 w4_5268))) (join (join (join w4_5280 w4_5292) (join w4_5304 w4_5316)) (join (join w4_5328 w4_5340) (join w4_5352 w4_5364))))

end Levine.WeightedStarTests
