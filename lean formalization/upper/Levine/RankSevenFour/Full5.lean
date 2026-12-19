import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.EveryPrice

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem part5_0 :
    LiftBatch.EveryPrice.part bank 66 23130 0 = true := by kernel_check_true

private theorem part5_1 :
    LiftBatch.EveryPrice.part bank 66 23130 43690 = true := by kernel_check_true

private theorem part5_2 :
    LiftBatch.EveryPrice.part bank 66 23130 52428 = true := by kernel_check_true

private theorem part5_3 :
    LiftBatch.EveryPrice.part bank 66 23130 26214 = true := by kernel_check_true

private theorem part5_4 :
    LiftBatch.EveryPrice.part bank 66 23130 61680 = true := by kernel_check_true

private theorem part5_5 :
    LiftBatch.EveryPrice.part bank 66 23130 23130 = true := by kernel_check_true

private theorem part5_6 :
    LiftBatch.EveryPrice.part bank 66 23130 15420 = true := by kernel_check_true

private theorem part5_7 :
    LiftBatch.EveryPrice.part bank 66 23130 38550 = true := by kernel_check_true

private theorem part5_8 :
    LiftBatch.EveryPrice.part bank 66 23130 65280 = true := by kernel_check_true

private theorem part5_9 :
    LiftBatch.EveryPrice.part bank 66 23130 21930 = true := by kernel_check_true

private theorem part5_10 :
    LiftBatch.EveryPrice.part bank 66 23130 13260 = true := by kernel_check_true

private theorem part5_11 :
    LiftBatch.EveryPrice.part bank 66 23130 39270 = true := by kernel_check_true

private theorem part5_12 :
    LiftBatch.EveryPrice.part bank 66 23130 4080 = true := by kernel_check_true

private theorem part5_13 :
    LiftBatch.EveryPrice.part bank 66 23130 42330 = true := by kernel_check_true

private theorem part5_14 :
    LiftBatch.EveryPrice.part bank 66 23130 49980 = true := by kernel_check_true

private theorem part5_15 :
    LiftBatch.EveryPrice.part bank 66 23130 27030 = true := by kernel_check_true

theorem full5 : LiftBatch.EveryPrice.slice bank 66 23130 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part5_0, ⟨part5_1, ⟨part5_2, ⟨part5_3, ⟨part5_4, ⟨part5_5, ⟨part5_6, ⟨part5_7, ⟨part5_8, ⟨part5_9, ⟨part5_10, ⟨part5_11, ⟨part5_12, ⟨part5_13, ⟨part5_14, ⟨part5_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part6_0 :
    LiftBatch.EveryPrice.part bank 66 15420 0 = true := by kernel_check_true

private theorem part6_1 :
    LiftBatch.EveryPrice.part bank 66 15420 43690 = true := by kernel_check_true

private theorem part6_2 :
    LiftBatch.EveryPrice.part bank 66 15420 52428 = true := by kernel_check_true

private theorem part6_3 :
    LiftBatch.EveryPrice.part bank 66 15420 26214 = true := by kernel_check_true

private theorem part6_4 :
    LiftBatch.EveryPrice.part bank 66 15420 61680 = true := by kernel_check_true

private theorem part6_5 :
    LiftBatch.EveryPrice.part bank 66 15420 23130 = true := by kernel_check_true

private theorem part6_6 :
    LiftBatch.EveryPrice.part bank 66 15420 15420 = true := by kernel_check_true

private theorem part6_7 :
    LiftBatch.EveryPrice.part bank 66 15420 38550 = true := by kernel_check_true

private theorem part6_8 :
    LiftBatch.EveryPrice.part bank 66 15420 65280 = true := by kernel_check_true

private theorem part6_9 :
    LiftBatch.EveryPrice.part bank 66 15420 21930 = true := by kernel_check_true

private theorem part6_10 :
    LiftBatch.EveryPrice.part bank 66 15420 13260 = true := by kernel_check_true

private theorem part6_11 :
    LiftBatch.EveryPrice.part bank 66 15420 39270 = true := by kernel_check_true

private theorem part6_12 :
    LiftBatch.EveryPrice.part bank 66 15420 4080 = true := by kernel_check_true

private theorem part6_13 :
    LiftBatch.EveryPrice.part bank 66 15420 42330 = true := by kernel_check_true

private theorem part6_14 :
    LiftBatch.EveryPrice.part bank 66 15420 49980 = true := by kernel_check_true

private theorem part6_15 :
    LiftBatch.EveryPrice.part bank 66 15420 27030 = true := by kernel_check_true

theorem full6 : LiftBatch.EveryPrice.slice bank 66 15420 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part6_0, ⟨part6_1, ⟨part6_2, ⟨part6_3, ⟨part6_4, ⟨part6_5, ⟨part6_6, ⟨part6_7, ⟨part6_8, ⟨part6_9, ⟨part6_10, ⟨part6_11, ⟨part6_12, ⟨part6_13, ⟨part6_14, ⟨part6_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part7_0 :
    LiftBatch.EveryPrice.part bank 66 38550 0 = true := by kernel_check_true

private theorem part7_1 :
    LiftBatch.EveryPrice.part bank 66 38550 43690 = true := by kernel_check_true

private theorem part7_2 :
    LiftBatch.EveryPrice.part bank 66 38550 52428 = true := by kernel_check_true

private theorem part7_3 :
    LiftBatch.EveryPrice.part bank 66 38550 26214 = true := by kernel_check_true

private theorem part7_4 :
    LiftBatch.EveryPrice.part bank 66 38550 61680 = true := by kernel_check_true

private theorem part7_5 :
    LiftBatch.EveryPrice.part bank 66 38550 23130 = true := by kernel_check_true

private theorem part7_6 :
    LiftBatch.EveryPrice.part bank 66 38550 15420 = true := by kernel_check_true

private theorem part7_7 :
    LiftBatch.EveryPrice.part bank 66 38550 38550 = true := by kernel_check_true

private theorem part7_8 :
    LiftBatch.EveryPrice.part bank 66 38550 65280 = true := by kernel_check_true

private theorem part7_9 :
    LiftBatch.EveryPrice.part bank 66 38550 21930 = true := by kernel_check_true

private theorem part7_10 :
    LiftBatch.EveryPrice.part bank 66 38550 13260 = true := by kernel_check_true

private theorem part7_11 :
    LiftBatch.EveryPrice.part bank 66 38550 39270 = true := by kernel_check_true

private theorem part7_12 :
    LiftBatch.EveryPrice.part bank 66 38550 4080 = true := by kernel_check_true

private theorem part7_13 :
    LiftBatch.EveryPrice.part bank 66 38550 42330 = true := by kernel_check_true

private theorem part7_14 :
    LiftBatch.EveryPrice.part bank 66 38550 49980 = true := by kernel_check_true

private theorem part7_15 :
    LiftBatch.EveryPrice.part bank 66 38550 27030 = true := by kernel_check_true

theorem full7 : LiftBatch.EveryPrice.slice bank 66 38550 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part7_0, ⟨part7_1, ⟨part7_2, ⟨part7_3, ⟨part7_4, ⟨part7_5, ⟨part7_6, ⟨part7_7, ⟨part7_8, ⟨part7_9, ⟨part7_10, ⟨part7_11, ⟨part7_12, ⟨part7_13, ⟨part7_14, ⟨part7_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part8_0 :
    LiftBatch.EveryPrice.part bank 66 65280 0 = true := by kernel_check_true

private theorem part8_1 :
    LiftBatch.EveryPrice.part bank 66 65280 43690 = true := by kernel_check_true

private theorem part8_2 :
    LiftBatch.EveryPrice.part bank 66 65280 52428 = true := by kernel_check_true

private theorem part8_3 :
    LiftBatch.EveryPrice.part bank 66 65280 26214 = true := by kernel_check_true

private theorem part8_4 :
    LiftBatch.EveryPrice.part bank 66 65280 61680 = true := by kernel_check_true

private theorem part8_5 :
    LiftBatch.EveryPrice.part bank 66 65280 23130 = true := by kernel_check_true

private theorem part8_6 :
    LiftBatch.EveryPrice.part bank 66 65280 15420 = true := by kernel_check_true

private theorem part8_7 :
    LiftBatch.EveryPrice.part bank 66 65280 38550 = true := by kernel_check_true

private theorem part8_8 :
    LiftBatch.EveryPrice.part bank 66 65280 65280 = true := by kernel_check_true

private theorem part8_9 :
    LiftBatch.EveryPrice.part bank 66 65280 21930 = true := by kernel_check_true

private theorem part8_10 :
    LiftBatch.EveryPrice.part bank 66 65280 13260 = true := by kernel_check_true

private theorem part8_11 :
    LiftBatch.EveryPrice.part bank 66 65280 39270 = true := by kernel_check_true

private theorem part8_12 :
    LiftBatch.EveryPrice.part bank 66 65280 4080 = true := by kernel_check_true

private theorem part8_13 :
    LiftBatch.EveryPrice.part bank 66 65280 42330 = true := by kernel_check_true

private theorem part8_14 :
    LiftBatch.EveryPrice.part bank 66 65280 49980 = true := by kernel_check_true

private theorem part8_15 :
    LiftBatch.EveryPrice.part bank 66 65280 27030 = true := by kernel_check_true

theorem full8 : LiftBatch.EveryPrice.slice bank 66 65280 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part8_0, ⟨part8_1, ⟨part8_2, ⟨part8_3, ⟨part8_4, ⟨part8_5, ⟨part8_6, ⟨part8_7, ⟨part8_8, ⟨part8_9, ⟨part8_10, ⟨part8_11, ⟨part8_12, ⟨part8_13, ⟨part8_14, ⟨part8_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Fourth
