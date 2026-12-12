import Levine.RankSevenSixteen.Page60

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [34952] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [0] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [6168] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [37008] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [4488] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [39168] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [33048] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [2448] = true := by
  kernel_check_true

theorem residual60 : page60.residual 60 8 3 = true := by
  change (choices 60).all (fun a => Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.check 8)) 4) 2 [a]) = true
  rw [show choices 60 = [34952, 0, 6168, 37008, 4488, 39168, 33048, 2448] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
