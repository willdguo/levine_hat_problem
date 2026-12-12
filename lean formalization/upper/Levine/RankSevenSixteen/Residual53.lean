import Levine.RankSevenSixteen.Page53

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [0] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [8738] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [12336] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [4626] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [13056] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [4386] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [816] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [8466] = true := by
  kernel_check_true

theorem residual53 : page53.residual 53 8 3 = true := by
  change (choices 53).all (fun a => Exceptions.blocks 53 (Exceptions.residual 53 (page53.exceptional 53) (atLeaf 53 (page53.check 8)) 4) 2 [a]) = true
  rw [show choices 53 = [0, 8738, 12336, 4626, 13056, 4386, 816, 8466] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
