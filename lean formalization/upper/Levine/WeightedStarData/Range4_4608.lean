import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4608 : Holds accept 4608 4620 := @tile accept 4608 12 (by kernel_check_true)
private theorem w4_4620 : Holds accept 4620 4632 := @tile accept 4620 12 (by kernel_check_true)
private theorem w4_4632 : Holds accept 4632 4644 := @tile accept 4632 12 (by kernel_check_true)
private theorem w4_4644 : Holds accept 4644 4656 := @tile accept 4644 12 (by kernel_check_true)
private theorem w4_4656 : Holds accept 4656 4668 := @tile accept 4656 12 (by kernel_check_true)
private theorem w4_4668 : Holds accept 4668 4680 := @tile accept 4668 12 (by kernel_check_true)
private theorem w4_4680 : Holds accept 4680 4692 := @tile accept 4680 12 (by kernel_check_true)
private theorem w4_4692 : Holds accept 4692 4704 := @tile accept 4692 12 (by kernel_check_true)
private theorem w4_4704 : Holds accept 4704 4716 := @tile accept 4704 12 (by kernel_check_true)
private theorem w4_4716 : Holds accept 4716 4728 := @tile accept 4716 12 (by kernel_check_true)
private theorem w4_4728 : Holds accept 4728 4740 := @tile accept 4728 12 (by kernel_check_true)
private theorem w4_4740 : Holds accept 4740 4752 := @tile accept 4740 12 (by kernel_check_true)
private theorem w4_4752 : Holds accept 4752 4764 := @tile accept 4752 12 (by kernel_check_true)
private theorem w4_4764 : Holds accept 4764 4776 := @tile accept 4764 12 (by kernel_check_true)
private theorem w4_4776 : Holds accept 4776 4788 := @tile accept 4776 12 (by kernel_check_true)
private theorem w4_4788 : Holds accept 4788 4800 := @tile accept 4788 12 (by kernel_check_true)

theorem segment4_4608 : Holds (test 4) 4608 4800 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_4608 w4_4620) (join w4_4632 w4_4644)) (join (join w4_4656 w4_4668) (join w4_4680 w4_4692))) (join (join (join w4_4704 w4_4716) (join w4_4728 w4_4740)) (join (join w4_4752 w4_4764) (join w4_4776 w4_4788))))

end Levine.WeightedStarTests
