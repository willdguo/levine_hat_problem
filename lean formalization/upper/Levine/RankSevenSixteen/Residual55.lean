import Levine.RankSevenSixteen.Page55
import Levine.RankSevenSixteen.Quick

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open LiftBatch ChartWalsh

private theorem directions : choices 55 = [0, 17476, 20560, 5140, 21760, 4420, 1360, 16660] := by decide +kernel

private theorem leaf0_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,0] = true := by
  kernel_check_true

private theorem leaf0_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,0] = true := by
  kernel_check_true

private theorem leaf0_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,0] = true := by
  kernel_check_true

private theorem leaf0_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,0] = true := by
  kernel_check_true

private theorem leaf0_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,0] = true := by
  kernel_check_true

private theorem leaf0_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,0] = true := by
  kernel_check_true

private theorem leaf0_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,0] = true := by
  kernel_check_true

private theorem leaf0_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,0] = true := by
  kernel_check_true

private theorem step0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [0] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf0_0, ⟨leaf0_1, ⟨leaf0_2, ⟨leaf0_3, ⟨leaf0_4, ⟨leaf0_5, ⟨leaf0_6, ⟨leaf0_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf1_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,17476] = true := by
  kernel_check_true

private theorem leaf1_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,17476] = true := by
  kernel_check_true

private theorem leaf1_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,17476] = true := by
  kernel_check_true

private theorem leaf1_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,17476] = true := by
  kernel_check_true

private theorem leaf1_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,17476] = true := by
  kernel_check_true

private theorem leaf1_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,17476] = true := by
  kernel_check_true

private theorem leaf1_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,17476] = true := by
  kernel_check_true

private theorem leaf1_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,17476] = true := by
  kernel_check_true

private theorem step1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [17476] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf1_0, ⟨leaf1_1, ⟨leaf1_2, ⟨leaf1_3, ⟨leaf1_4, ⟨leaf1_5, ⟨leaf1_6, ⟨leaf1_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf2_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,20560] = true := by
  kernel_check_true

private theorem leaf2_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,20560] = true := by
  kernel_check_true

private theorem leaf2_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,20560] = true := by
  kernel_check_true

private theorem leaf2_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,20560] = true := by
  kernel_check_true

private theorem leaf2_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,20560] = true := by
  kernel_check_true

private theorem leaf2_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,20560] = true := by
  kernel_check_true

private theorem leaf2_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,20560] = true := by
  kernel_check_true

private theorem leaf2_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,20560] = true := by
  kernel_check_true

private theorem step2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [20560] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf2_0, ⟨leaf2_1, ⟨leaf2_2, ⟨leaf2_3, ⟨leaf2_4, ⟨leaf2_5, ⟨leaf2_6, ⟨leaf2_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf3_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,5140] = true := by
  kernel_check_true

private theorem leaf3_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,5140] = true := by
  kernel_check_true

private theorem leaf3_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,5140] = true := by
  kernel_check_true

private theorem leaf3_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,5140] = true := by
  kernel_check_true

private theorem leaf3_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,5140] = true := by
  kernel_check_true

private theorem leaf3_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,5140] = true := by
  kernel_check_true

private theorem leaf3_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,5140] = true := by
  kernel_check_true

private theorem leaf3_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,5140] = true := by
  kernel_check_true

private theorem step3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [5140] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf3_0, ⟨leaf3_1, ⟨leaf3_2, ⟨leaf3_3, ⟨leaf3_4, ⟨leaf3_5, ⟨leaf3_6, ⟨leaf3_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf4_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,21760] = true := by
  kernel_check_true

private theorem leaf4_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,21760] = true := by
  kernel_check_true

private theorem leaf4_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,21760] = true := by
  kernel_check_true

private theorem leaf4_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,21760] = true := by
  kernel_check_true

private theorem leaf4_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,21760] = true := by
  kernel_check_true

private theorem leaf4_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,21760] = true := by
  kernel_check_true

private theorem leaf4_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,21760] = true := by
  kernel_check_true

private theorem leaf4_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,21760] = true := by
  kernel_check_true

private theorem step4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [21760] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf4_0, ⟨leaf4_1, ⟨leaf4_2, ⟨leaf4_3, ⟨leaf4_4, ⟨leaf4_5, ⟨leaf4_6, ⟨leaf4_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf5_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,4420] = true := by
  kernel_check_true

private theorem leaf5_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,4420] = true := by
  kernel_check_true

private theorem leaf5_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,4420] = true := by
  kernel_check_true

private theorem leaf5_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,4420] = true := by
  kernel_check_true

private theorem leaf5_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,4420] = true := by
  kernel_check_true

private theorem leaf5_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,4420] = true := by
  kernel_check_true

private theorem leaf5_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,4420] = true := by
  kernel_check_true

private theorem leaf5_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,4420] = true := by
  kernel_check_true

private theorem step5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [4420] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf5_0, ⟨leaf5_1, ⟨leaf5_2, ⟨leaf5_3, ⟨leaf5_4, ⟨leaf5_5, ⟨leaf5_6, ⟨leaf5_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf6_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,1360] = true := by
  kernel_check_true

private theorem leaf6_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,1360] = true := by
  kernel_check_true

private theorem leaf6_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,1360] = true := by
  kernel_check_true

private theorem leaf6_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,1360] = true := by
  kernel_check_true

private theorem leaf6_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,1360] = true := by
  kernel_check_true

private theorem leaf6_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,1360] = true := by
  kernel_check_true

private theorem leaf6_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,1360] = true := by
  kernel_check_true

private theorem leaf6_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,1360] = true := by
  kernel_check_true

private theorem step6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [1360] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf6_0, ⟨leaf6_1, ⟨leaf6_2, ⟨leaf6_3, ⟨leaf6_4, ⟨leaf6_5, ⟨leaf6_6, ⟨leaf6_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

private theorem leaf7_0 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [0,16660] = true := by
  kernel_check_true

private theorem leaf7_1 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [17476,16660] = true := by
  kernel_check_true

private theorem leaf7_2 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [20560,16660] = true := by
  kernel_check_true

private theorem leaf7_3 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [5140,16660] = true := by
  kernel_check_true

private theorem leaf7_4 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [21760,16660] = true := by
  kernel_check_true

private theorem leaf7_5 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [4420,16660] = true := by
  kernel_check_true

private theorem leaf7_6 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [1360,16660] = true := by
  kernel_check_true

private theorem leaf7_7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 1 [16660,16660] = true := by
  kernel_check_true

private theorem step7 : Exceptions.blocks 55 (Exceptions.residual 55 (page55.exceptional 55) (atLeaf 55 (page55.quick 8)) 4) 2 [16660] = true := by
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨leaf7_0, ⟨leaf7_1, ⟨leaf7_2, ⟨leaf7_3, ⟨leaf7_4, ⟨leaf7_5, ⟨leaf7_6, ⟨leaf7_7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

theorem residual55 : page55.residual 55 8 3 = true := by
  apply Page.from_blocks
  rw [Exceptions.blocks, directions]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨step0, ⟨step1, ⟨step2, ⟨step3, ⟨step4, ⟨step5, ⟨step6, ⟨step7, rfl⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Sixteen
