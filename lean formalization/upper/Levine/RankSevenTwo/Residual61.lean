import Levine.RankSevenTwo.Page61
import Levine.RankSevenTwo.Quick

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 61 = [41120, 0, 9252, 33924, 1440, 42240, 33060, 8580] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,41120] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,41120] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,41120] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,41120] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,41120] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,41120] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,41120] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,41120] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [41120] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,0] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,0] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,0] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,0] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,0] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,0] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,0] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,9252] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,9252] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,9252] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,9252] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,9252] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,9252] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,9252] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,9252] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [9252] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,33924] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,33924] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,33924] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,33924] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,33924] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,33924] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,33924] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,33924] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [33924] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,1440] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,1440] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,1440] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,1440] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,1440] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,1440] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,1440] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,1440] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [1440] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,42240] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,42240] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,42240] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,42240] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,42240] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,42240] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,42240] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,42240] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [42240] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,33060] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,33060] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,33060] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,33060] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,33060] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,33060] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,33060] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,33060] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [33060] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [41120,8580] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [0,8580] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [9252,8580] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33924,8580] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [1440,8580] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [42240,8580] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [33060,8580] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 1 [8580,8580] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 61 (Exceptions.residual 61 (page61.exceptional 61) (atLeaf 61 (page61.quick 8)) 4) 2 [8580] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual61 : page61.residual 61 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Two
