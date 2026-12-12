import Levine.RankSevenSixteen.Page65

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [61440] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [20490] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [12300] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [36870] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [0] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [40970] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [49164] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [24582] = true := by
  kernel_check_true

theorem residual65 : page65.residual 65 8 3 = true := by
  change (choices 65).all (fun a => Exceptions.blocks 65 (Exceptions.residual 65 (page65.exceptional 65) (atLeaf 65 (page65.check 8)) 4) 2 [a]) = true
  rw [show choices 65 = [61440, 20490, 12300, 36870, 0, 40970, 49164, 24582] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
