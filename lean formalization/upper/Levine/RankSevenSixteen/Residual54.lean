import Levine.RankSevenSixteen.Page54

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [15360] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [5250] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [12480] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [6210] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [3264] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [9282] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [0] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [10370] = true := by
  kernel_check_true

theorem residual54 : page54.residual 54 8 3 = true := by
  change (choices 54).all (fun a => Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.check 8)) 4) 2 [a]) = true
  rw [show choices 54 = [15360, 5250, 12480, 6210, 3264, 9282, 0, 10370] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
