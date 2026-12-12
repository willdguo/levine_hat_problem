import Levine.RankSevenSixteen.Page56

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [23040] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [20640] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [4740] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [6180] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [2720] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [0] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [16932] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [18564] = true := by
  kernel_check_true

theorem residual56 : page56.residual 56 8 3 = true := by
  change (choices 56).all (fun a => Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.check 8)) 4) 2 [a]) = true
  rw [show choices 56 = [23040, 20640, 4740, 6180, 2720, 0, 16932, 18564] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
