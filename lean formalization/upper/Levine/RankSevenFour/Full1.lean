import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.EveryPrice

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem part1_0 :
    LiftBatch.EveryPrice.part bank 66 43690 0 = true := by kernel_check_true

private theorem part1_1 :
    LiftBatch.EveryPrice.part bank 66 43690 43690 = true := by kernel_check_true

private theorem part1_2 :
    LiftBatch.EveryPrice.part bank 66 43690 52428 = true := by kernel_check_true

private theorem part1_3 :
    LiftBatch.EveryPrice.part bank 66 43690 26214 = true := by kernel_check_true

private theorem part1_4 :
    LiftBatch.EveryPrice.part bank 66 43690 61680 = true := by kernel_check_true

private theorem part1_5 :
    LiftBatch.EveryPrice.part bank 66 43690 23130 = true := by kernel_check_true

private theorem part1_6 :
    LiftBatch.EveryPrice.part bank 66 43690 15420 = true := by kernel_check_true

private theorem part1_7 :
    LiftBatch.EveryPrice.part bank 66 43690 38550 = true := by kernel_check_true

private theorem part1_8 :
    LiftBatch.EveryPrice.part bank 66 43690 65280 = true := by kernel_check_true

private theorem part1_9 :
    LiftBatch.EveryPrice.part bank 66 43690 21930 = true := by kernel_check_true

private theorem part1_10 :
    LiftBatch.EveryPrice.part bank 66 43690 13260 = true := by kernel_check_true

private theorem part1_11 :
    LiftBatch.EveryPrice.part bank 66 43690 39270 = true := by kernel_check_true

private theorem part1_12 :
    LiftBatch.EveryPrice.part bank 66 43690 4080 = true := by kernel_check_true

private theorem part1_13 :
    LiftBatch.EveryPrice.part bank 66 43690 42330 = true := by kernel_check_true

private theorem part1_14 :
    LiftBatch.EveryPrice.part bank 66 43690 49980 = true := by kernel_check_true

private theorem part1_15 :
    LiftBatch.EveryPrice.part bank 66 43690 27030 = true := by kernel_check_true

theorem full1 : LiftBatch.EveryPrice.slice bank 66 43690 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part1_0, ⟨part1_1, ⟨part1_2, ⟨part1_3, ⟨part1_4, ⟨part1_5, ⟨part1_6, ⟨part1_7, ⟨part1_8, ⟨part1_9, ⟨part1_10, ⟨part1_11, ⟨part1_12, ⟨part1_13, ⟨part1_14, ⟨part1_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part2_0 :
    LiftBatch.EveryPrice.part bank 66 52428 0 = true := by kernel_check_true

private theorem part2_1 :
    LiftBatch.EveryPrice.part bank 66 52428 43690 = true := by kernel_check_true

private theorem part2_2 :
    LiftBatch.EveryPrice.part bank 66 52428 52428 = true := by kernel_check_true

private theorem part2_3 :
    LiftBatch.EveryPrice.part bank 66 52428 26214 = true := by kernel_check_true

private theorem part2_4 :
    LiftBatch.EveryPrice.part bank 66 52428 61680 = true := by kernel_check_true

private theorem part2_5 :
    LiftBatch.EveryPrice.part bank 66 52428 23130 = true := by kernel_check_true

private theorem part2_6 :
    LiftBatch.EveryPrice.part bank 66 52428 15420 = true := by kernel_check_true

private theorem part2_7 :
    LiftBatch.EveryPrice.part bank 66 52428 38550 = true := by kernel_check_true

private theorem part2_8 :
    LiftBatch.EveryPrice.part bank 66 52428 65280 = true := by kernel_check_true

private theorem part2_9 :
    LiftBatch.EveryPrice.part bank 66 52428 21930 = true := by kernel_check_true

private theorem part2_10 :
    LiftBatch.EveryPrice.part bank 66 52428 13260 = true := by kernel_check_true

private theorem part2_11 :
    LiftBatch.EveryPrice.part bank 66 52428 39270 = true := by kernel_check_true

private theorem part2_12 :
    LiftBatch.EveryPrice.part bank 66 52428 4080 = true := by kernel_check_true

private theorem part2_13 :
    LiftBatch.EveryPrice.part bank 66 52428 42330 = true := by kernel_check_true

private theorem part2_14 :
    LiftBatch.EveryPrice.part bank 66 52428 49980 = true := by kernel_check_true

private theorem part2_15 :
    LiftBatch.EveryPrice.part bank 66 52428 27030 = true := by kernel_check_true

theorem full2 : LiftBatch.EveryPrice.slice bank 66 52428 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part2_0, ⟨part2_1, ⟨part2_2, ⟨part2_3, ⟨part2_4, ⟨part2_5, ⟨part2_6, ⟨part2_7, ⟨part2_8, ⟨part2_9, ⟨part2_10, ⟨part2_11, ⟨part2_12, ⟨part2_13, ⟨part2_14, ⟨part2_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part3_0 :
    LiftBatch.EveryPrice.part bank 66 26214 0 = true := by kernel_check_true

private theorem part3_1 :
    LiftBatch.EveryPrice.part bank 66 26214 43690 = true := by kernel_check_true

private theorem part3_2 :
    LiftBatch.EveryPrice.part bank 66 26214 52428 = true := by kernel_check_true

private theorem part3_3 :
    LiftBatch.EveryPrice.part bank 66 26214 26214 = true := by kernel_check_true

private theorem part3_4 :
    LiftBatch.EveryPrice.part bank 66 26214 61680 = true := by kernel_check_true

private theorem part3_5 :
    LiftBatch.EveryPrice.part bank 66 26214 23130 = true := by kernel_check_true

private theorem part3_6 :
    LiftBatch.EveryPrice.part bank 66 26214 15420 = true := by kernel_check_true

private theorem part3_7 :
    LiftBatch.EveryPrice.part bank 66 26214 38550 = true := by kernel_check_true

private theorem part3_8 :
    LiftBatch.EveryPrice.part bank 66 26214 65280 = true := by kernel_check_true

private theorem part3_9 :
    LiftBatch.EveryPrice.part bank 66 26214 21930 = true := by kernel_check_true

private theorem part3_10 :
    LiftBatch.EveryPrice.part bank 66 26214 13260 = true := by kernel_check_true

private theorem part3_11 :
    LiftBatch.EveryPrice.part bank 66 26214 39270 = true := by kernel_check_true

private theorem part3_12 :
    LiftBatch.EveryPrice.part bank 66 26214 4080 = true := by kernel_check_true

private theorem part3_13 :
    LiftBatch.EveryPrice.part bank 66 26214 42330 = true := by kernel_check_true

private theorem part3_14 :
    LiftBatch.EveryPrice.part bank 66 26214 49980 = true := by kernel_check_true

private theorem part3_15 :
    LiftBatch.EveryPrice.part bank 66 26214 27030 = true := by kernel_check_true

theorem full3 : LiftBatch.EveryPrice.slice bank 66 26214 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part3_0, ⟨part3_1, ⟨part3_2, ⟨part3_3, ⟨part3_4, ⟨part3_5, ⟨part3_6, ⟨part3_7, ⟨part3_8, ⟨part3_9, ⟨part3_10, ⟨part3_11, ⟨part3_12, ⟨part3_13, ⟨part3_14, ⟨part3_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part4_0 :
    LiftBatch.EveryPrice.part bank 66 61680 0 = true := by kernel_check_true

private theorem part4_1 :
    LiftBatch.EveryPrice.part bank 66 61680 43690 = true := by kernel_check_true

private theorem part4_2 :
    LiftBatch.EveryPrice.part bank 66 61680 52428 = true := by kernel_check_true

private theorem part4_3 :
    LiftBatch.EveryPrice.part bank 66 61680 26214 = true := by kernel_check_true

private theorem part4_4 :
    LiftBatch.EveryPrice.part bank 66 61680 61680 = true := by kernel_check_true

private theorem part4_5 :
    LiftBatch.EveryPrice.part bank 66 61680 23130 = true := by kernel_check_true

private theorem part4_6 :
    LiftBatch.EveryPrice.part bank 66 61680 15420 = true := by kernel_check_true

private theorem part4_7 :
    LiftBatch.EveryPrice.part bank 66 61680 38550 = true := by kernel_check_true

private theorem part4_8 :
    LiftBatch.EveryPrice.part bank 66 61680 65280 = true := by kernel_check_true

private theorem part4_9 :
    LiftBatch.EveryPrice.part bank 66 61680 21930 = true := by kernel_check_true

private theorem part4_10 :
    LiftBatch.EveryPrice.part bank 66 61680 13260 = true := by kernel_check_true

private theorem part4_11 :
    LiftBatch.EveryPrice.part bank 66 61680 39270 = true := by kernel_check_true

private theorem part4_12 :
    LiftBatch.EveryPrice.part bank 66 61680 4080 = true := by kernel_check_true

private theorem part4_13 :
    LiftBatch.EveryPrice.part bank 66 61680 42330 = true := by kernel_check_true

private theorem part4_14 :
    LiftBatch.EveryPrice.part bank 66 61680 49980 = true := by kernel_check_true

private theorem part4_15 :
    LiftBatch.EveryPrice.part bank 66 61680 27030 = true := by kernel_check_true

theorem full4 : LiftBatch.EveryPrice.slice bank 66 61680 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part4_0, ⟨part4_1, ⟨part4_2, ⟨part4_3, ⟨part4_4, ⟨part4_5, ⟨part4_6, ⟨part4_7, ⟨part4_8, ⟨part4_9, ⟨part4_10, ⟨part4_11, ⟨part4_12, ⟨part4_13, ⟨part4_14, ⟨part4_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Fourth
