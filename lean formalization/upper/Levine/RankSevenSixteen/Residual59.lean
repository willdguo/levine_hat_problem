import Levine.RankSevenSixteen.Page59
import Levine.RankSevenSixteen.Quick

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 59 = [38400, 5160, 4680, 36960, 1632, 33864, 33320, 0] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,38400] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,38400] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,38400] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,38400] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,38400] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,38400] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,38400] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,38400] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [38400] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,5160] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,5160] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,5160] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,5160] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,5160] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,5160] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,5160] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,5160] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [5160] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,4680] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,4680] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,4680] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,4680] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,4680] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,4680] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,4680] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,4680] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [4680] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,36960] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,36960] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,36960] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,36960] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,36960] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,36960] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,36960] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,36960] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [36960] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,1632] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,1632] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,1632] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,1632] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,1632] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,1632] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,1632] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,1632] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [1632] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,33864] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,33864] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,33864] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,33864] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,33864] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,33864] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,33864] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,33864] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [33864] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,33320] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,33320] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,33320] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,33320] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,33320] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,33320] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,33320] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,33320] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [33320] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [38400,0] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [5160,0] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [4680,0] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [36960,0] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [1632,0] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33864,0] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [33320,0] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 59 (Exceptions.residual 59 (page59.exceptional 59) (atLeaf 59 (page59.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual59 : page59.residual 59 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
