import Levine.WeightedStarFast

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable WeightedStarBudget.Fast
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4800 : Holds accept 4800 4812 := @tile accept 4800 12 (by kernel_check_true)
private theorem w4_4812 : Holds accept 4812 4824 := @tile accept 4812 12 (by kernel_check_true)
private theorem w4_4824 : Holds accept 4824 4836 := @tile accept 4824 12 (by kernel_check_true)
private theorem w4_4836 : Holds accept 4836 4848 := @tile accept 4836 12 (by kernel_check_true)
private theorem w4_4848 : Holds accept 4848 4860 := @tile accept 4848 12 (by kernel_check_true)
private theorem w4_4860 : Holds accept 4860 4872 := @tile accept 4860 12 (by kernel_check_true)
private theorem w4_4872 : Holds accept 4872 4884 := @tile accept 4872 12 (by kernel_check_true)
private theorem w4_4884 : Holds accept 4884 4896 := @tile accept 4884 12 (by kernel_check_true)
private theorem w4_4896 : Holds accept 4896 4908 := @tile accept 4896 12 (by kernel_check_true)
private theorem w4_4908 : Holds accept 4908 4920 := @tile accept 4908 12 (by kernel_check_true)
private theorem w4_4920 : Holds accept 4920 4932 := @tile accept 4920 12 (by kernel_check_true)
private theorem w4_4932 : Holds accept 4932 4944 := @tile accept 4932 12 (by kernel_check_true)
private theorem w4_4944 : Holds accept 4944 4956 := @tile accept 4944 12 (by kernel_check_true)
private theorem w4_4956 : Holds accept 4956 4968 := @tile accept 4956 12 (by kernel_check_true)
private theorem w4_4968 : Holds accept 4968 4980 := @tile accept 4968 12 (by kernel_check_true)
private theorem w4_4980 : Holds accept 4980 4992 := @tile accept 4980 12 (by kernel_check_true)

theorem segment4_4800 : Holds (test 4) 4800 4992 := by
  rw [← accept_eq]
  exact (join (join (join (join w4_4800 w4_4812) (join w4_4824 w4_4836)) (join (join w4_4848 w4_4860) (join w4_4872 w4_4884))) (join (join (join w4_4896 w4_4908) (join w4_4920 w4_4932)) (join (join w4_4944 w4_4956) (join w4_4968 w4_4980))))

end Levine.WeightedStarTests
