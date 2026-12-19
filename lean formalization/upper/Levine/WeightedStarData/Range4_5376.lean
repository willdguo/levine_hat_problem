import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5376 : Holds accept 5376 5388 := @tile accept 5376 12 (by kernel_check_true)
private theorem w4_5388 : Holds accept 5388 5400 := @tile accept 5388 12 (by kernel_check_true)
private theorem w4_5400 : Holds accept 5400 5412 := @tile accept 5400 12 (by kernel_check_true)
private theorem w4_5412 : Holds accept 5412 5424 := @tile accept 5412 12 (by kernel_check_true)
private theorem w4_5424 : Holds accept 5424 5436 := @tile accept 5424 12 (by kernel_check_true)
private theorem w4_5436 : Holds accept 5436 5448 := @tile accept 5436 12 (by kernel_check_true)
private theorem w4_5448 : Holds accept 5448 5460 := @tile accept 5448 12 (by kernel_check_true)
private theorem w4_5460 : Holds accept 5460 5472 := @tile accept 5460 12 (by kernel_check_true)
private theorem w4_5472 : Holds accept 5472 5484 := @tile accept 5472 12 (by kernel_check_true)
private theorem w4_5484 : Holds accept 5484 5496 := @tile accept 5484 12 (by kernel_check_true)
private theorem w4_5496 : Holds accept 5496 5508 := @tile accept 5496 12 (by kernel_check_true)
private theorem w4_5508 : Holds accept 5508 5520 := @tile accept 5508 12 (by kernel_check_true)
private theorem w4_5520 : Holds accept 5520 5532 := @tile accept 5520 12 (by kernel_check_true)
private theorem w4_5532 : Holds accept 5532 5544 := @tile accept 5532 12 (by kernel_check_true)
private theorem w4_5544 : Holds accept 5544 5556 := @tile accept 5544 12 (by kernel_check_true)
private theorem w4_5556 : Holds accept 5556 5568 := @tile accept 5556 12 (by kernel_check_true)

theorem segment4_5376 : Holds (test 4) 5376 5568 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_5376 w4_5388) (join w4_5400 w4_5412)) (join (join w4_5424 w4_5436) (join w4_5448 w4_5460))) (join (join (join w4_5472 w4_5484) (join w4_5496 w4_5508)) (join (join w4_5520 w4_5532) (join w4_5544 w4_5556))))

end Levine.WeightedStarTests
