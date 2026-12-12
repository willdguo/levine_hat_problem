import Levine.RankSevenSixteen.Page55

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem step0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [0] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [17476] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [20560] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [5140] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [21760] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [4420] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [1360] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [16660] = true := by
  kernel_check_true

theorem residual55 : page55.residual 55 8 3 = true := by
  change (choices 55).all (fun a => Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.check 8)) 4) 2 [a]) = true
  rw [show choices 55 = [0, 17476, 20560, 5140, 21760, 4420, 1360, 16660] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
