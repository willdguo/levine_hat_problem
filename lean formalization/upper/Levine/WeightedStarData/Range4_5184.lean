import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5184 : Holds accept 5184 5196 := @tile accept 5184 12 (by kernel_check_true)
private theorem w4_5196 : Holds accept 5196 5208 := @tile accept 5196 12 (by kernel_check_true)
private theorem w4_5208 : Holds accept 5208 5220 := @tile accept 5208 12 (by kernel_check_true)
private theorem w4_5220 : Holds accept 5220 5232 := @tile accept 5220 12 (by kernel_check_true)
private theorem w4_5232 : Holds accept 5232 5244 := @tile accept 5232 12 (by kernel_check_true)
private theorem w4_5244 : Holds accept 5244 5256 := @tile accept 5244 12 (by kernel_check_true)
private theorem w4_5256 : Holds accept 5256 5268 := @tile accept 5256 12 (by kernel_check_true)
private theorem w4_5268 : Holds accept 5268 5280 := @tile accept 5268 12 (by kernel_check_true)
private theorem w4_5280 : Holds accept 5280 5292 := @tile accept 5280 12 (by kernel_check_true)
private theorem w4_5292 : Holds accept 5292 5304 := @tile accept 5292 12 (by kernel_check_true)
private theorem w4_5304 : Holds accept 5304 5316 := @tile accept 5304 12 (by kernel_check_true)
private theorem w4_5316 : Holds accept 5316 5328 := @tile accept 5316 12 (by kernel_check_true)
private theorem w4_5328 : Holds accept 5328 5340 := @tile accept 5328 12 (by kernel_check_true)
private theorem w4_5340 : Holds accept 5340 5352 := @tile accept 5340 12 (by kernel_check_true)
private theorem w4_5352 : Holds accept 5352 5364 := @tile accept 5352 12 (by kernel_check_true)
private theorem w4_5364 : Holds accept 5364 5376 := @tile accept 5364 12 (by kernel_check_true)

theorem segment4_5184 : Holds (test 4) 5184 5376 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_5184 w4_5196) (join w4_5208 w4_5220)) (join (join w4_5232 w4_5244) (join w4_5256 w4_5268))) (join (join (join w4_5280 w4_5292) (join w4_5304 w4_5316)) (join (join w4_5328 w4_5340) (join w4_5352 w4_5364))))

end Levine.WeightedStarTests
