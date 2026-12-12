import Levine.RankSevenSixteen.Page56
import Levine.RankSevenSixteen.Quick

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 56 = [23040, 20640, 4740, 6180, 2720, 0, 16932, 18564] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,23040] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,23040] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,23040] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,23040] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,23040] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,23040] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,23040] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,23040] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [23040] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,20640] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,20640] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,20640] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,20640] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,20640] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,20640] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,20640] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,20640] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [20640] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,4740] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,4740] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,4740] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,4740] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,4740] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,4740] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,4740] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,4740] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [4740] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,6180] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,6180] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,6180] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,6180] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,6180] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,6180] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,6180] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,6180] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [6180] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,2720] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,2720] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,2720] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,2720] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,2720] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,2720] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,2720] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,2720] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [2720] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,0] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,0] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,0] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,0] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,0] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,0] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,0] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,16932] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,16932] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,16932] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,16932] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,16932] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,16932] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,16932] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,16932] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [16932] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [23040,18564] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [20640,18564] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [4740,18564] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [6180,18564] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [2720,18564] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [0,18564] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [16932,18564] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 1 [18564,18564] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 56 (Exceptions.residual 56 (page56.exceptional 56) (atLeaf 56 (page56.quick 8)) 4) 2 [18564] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual56 : page56.residual 56 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
