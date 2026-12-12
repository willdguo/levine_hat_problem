import Levine.RankSevenSixteen.Page59

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [38400] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [5160] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [4680] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [36960] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [1632] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [33864] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [33320] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [0] = true := by
  kernel_check_true

theorem residual59 : page59.residual 59 8 3 = true := by
  change (choices 59).all (fun a => Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.check 8)) 4) 2 [a]) = true
  rw [show choices 59 = [38400, 5160, 4680, 36960, 1632, 33864, 33320, 0] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
