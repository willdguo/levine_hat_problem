import Levine.RankSevenSixteen.Page60
import Levine.RankSevenSixteen.Quick

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 60 = [34952, 0, 6168, 37008, 4488, 39168, 33048, 2448] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,34952] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,34952] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,34952] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,34952] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,34952] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,34952] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,34952] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,34952] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [34952] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,0] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,0] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,0] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,0] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,0] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,0] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,0] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,6168] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,6168] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,6168] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,6168] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,6168] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,6168] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,6168] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,6168] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [6168] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,37008] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,37008] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,37008] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,37008] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,37008] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,37008] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,37008] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,37008] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [37008] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,4488] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,4488] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,4488] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,4488] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,4488] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,4488] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,4488] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,4488] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [4488] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,39168] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,39168] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,39168] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,39168] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,39168] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,39168] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,39168] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,39168] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [39168] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,33048] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,33048] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,33048] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,33048] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,33048] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,33048] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,33048] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,33048] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [33048] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [34952,2448] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [0,2448] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [6168,2448] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [37008,2448] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [4488,2448] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [39168,2448] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [33048,2448] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 1 [2448,2448] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 60 (Exceptions.residual 60 (page60.exceptional 60) (atLeaf 60 (page60.quick 8)) 4) 2 [2448] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual60 : page60.residual 60 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
