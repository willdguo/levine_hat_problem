import Levine.RankSevenTwo.Page51
import Levine.RankSevenTwo.Quick

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 51 = [0, 170, 204, 102, 240, 90, 60, 150] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,0] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,0] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,0] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,0] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,0] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,0] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,0] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,170] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,170] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,170] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,170] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,170] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,170] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,170] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,170] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [170] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,204] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,204] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,204] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,204] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,204] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,204] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,204] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,204] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [204] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,102] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,102] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,102] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,102] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,102] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,102] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,102] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,102] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [102] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,240] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,240] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,240] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,240] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,240] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,240] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,240] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,240] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [240] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,90] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,90] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,90] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,90] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,90] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,90] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,90] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,90] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [90] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,60] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,60] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,60] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,60] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,60] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,60] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,60] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,60] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [60] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [0,150] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [170,150] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [204,150] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [102,150] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [240,150] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [90,150] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [60,150] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 1 [150,150] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 51 (Exceptions.residual 51 (page51.exceptional 51) (atLeaf 51 (page51.quick 8)) 4) 2 [150] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual51 : page51.residual 51 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Two
