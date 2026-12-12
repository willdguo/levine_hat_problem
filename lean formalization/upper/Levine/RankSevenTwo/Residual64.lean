import Levine.RankSevenTwo.Page64
import Levine.RankSevenTwo.Quick

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 64 = [52224, 17442, 0, 34850, 3120, 33810, 49200, 18450] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,52224] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,52224] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,52224] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,52224] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,52224] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,52224] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,52224] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,52224] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [52224] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,17442] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,17442] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,17442] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,17442] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,17442] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,17442] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,17442] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,17442] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [17442] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,0] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,0] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,0] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,0] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,0] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,0] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,0] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,34850] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,34850] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,34850] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,34850] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,34850] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,34850] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,34850] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,34850] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [34850] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,3120] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,3120] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,3120] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,3120] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,3120] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,3120] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,3120] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,3120] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [3120] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,33810] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,33810] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,33810] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,33810] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,33810] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,33810] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,33810] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,33810] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [33810] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,49200] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,49200] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,49200] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,49200] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,49200] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,49200] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,49200] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,49200] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [49200] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [52224,18450] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [17442,18450] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [0,18450] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [34850,18450] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [3120,18450] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [33810,18450] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [49200,18450] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 1 [18450,18450] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 64 (Exceptions.residual 64 (page64.exceptional 64) (atLeaf 64 (page64.quick 8)) 4) 2 [18450] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual64 : page64.residual 64 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Two
