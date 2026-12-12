import Levine.RankSevenSixteen.Page54
import Levine.RankSevenSixteen.Quick

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 54 = [15360, 5250, 12480, 6210, 3264, 9282, 0, 10370] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,15360] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,15360] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,15360] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,15360] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,15360] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,15360] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,15360] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,15360] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [15360] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,5250] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,5250] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,5250] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,5250] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,5250] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,5250] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,5250] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,5250] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [5250] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,12480] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,12480] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,12480] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,12480] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,12480] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,12480] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,12480] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,12480] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [12480] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,6210] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,6210] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,6210] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,6210] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,6210] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,6210] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,6210] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,6210] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [6210] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,3264] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,3264] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,3264] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,3264] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,3264] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,3264] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,3264] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,3264] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [3264] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,9282] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,9282] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,9282] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,9282] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,9282] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,9282] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,9282] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,9282] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [9282] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,0] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,0] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,0] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,0] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,0] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,0] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,0] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [15360,10370] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [5250,10370] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [12480,10370] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [6210,10370] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [3264,10370] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [9282,10370] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [0,10370] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 1 [10370,10370] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 54 (Exceptions.residual 54 (page54.exceptional 54) (atLeaf 54 (page54.quick 8)) 4) 2 [10370] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual54 : page54.residual 54 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
