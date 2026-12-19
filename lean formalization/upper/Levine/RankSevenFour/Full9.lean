import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.EveryPrice

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem part9_0 :
    LiftBatch.EveryPrice.part bank 66 21930 0 = true := by kernel_check_true

private theorem part9_1 :
    LiftBatch.EveryPrice.part bank 66 21930 43690 = true := by kernel_check_true

private theorem part9_2 :
    LiftBatch.EveryPrice.part bank 66 21930 52428 = true := by kernel_check_true

private theorem part9_3 :
    LiftBatch.EveryPrice.part bank 66 21930 26214 = true := by kernel_check_true

private theorem part9_4 :
    LiftBatch.EveryPrice.part bank 66 21930 61680 = true := by kernel_check_true

private theorem part9_5 :
    LiftBatch.EveryPrice.part bank 66 21930 23130 = true := by kernel_check_true

private theorem part9_6 :
    LiftBatch.EveryPrice.part bank 66 21930 15420 = true := by kernel_check_true

private theorem part9_7 :
    LiftBatch.EveryPrice.part bank 66 21930 38550 = true := by kernel_check_true

private theorem part9_8 :
    LiftBatch.EveryPrice.part bank 66 21930 65280 = true := by kernel_check_true

private theorem part9_9 :
    LiftBatch.EveryPrice.part bank 66 21930 21930 = true := by kernel_check_true

private theorem part9_10 :
    LiftBatch.EveryPrice.part bank 66 21930 13260 = true := by kernel_check_true

private theorem part9_11 :
    LiftBatch.EveryPrice.part bank 66 21930 39270 = true := by kernel_check_true

private theorem part9_12 :
    LiftBatch.EveryPrice.part bank 66 21930 4080 = true := by kernel_check_true

private theorem part9_13 :
    LiftBatch.EveryPrice.part bank 66 21930 42330 = true := by kernel_check_true

private theorem part9_14 :
    LiftBatch.EveryPrice.part bank 66 21930 49980 = true := by kernel_check_true

private theorem part9_15 :
    LiftBatch.EveryPrice.part bank 66 21930 27030 = true := by kernel_check_true

theorem full9 : LiftBatch.EveryPrice.slice bank 66 21930 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part9_0, ⟨part9_1, ⟨part9_2, ⟨part9_3, ⟨part9_4, ⟨part9_5, ⟨part9_6, ⟨part9_7, ⟨part9_8, ⟨part9_9, ⟨part9_10, ⟨part9_11, ⟨part9_12, ⟨part9_13, ⟨part9_14, ⟨part9_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part10_0 :
    LiftBatch.EveryPrice.part bank 66 13260 0 = true := by kernel_check_true

private theorem part10_1 :
    LiftBatch.EveryPrice.part bank 66 13260 43690 = true := by kernel_check_true

private theorem part10_2 :
    LiftBatch.EveryPrice.part bank 66 13260 52428 = true := by kernel_check_true

private theorem part10_3 :
    LiftBatch.EveryPrice.part bank 66 13260 26214 = true := by kernel_check_true

private theorem part10_4 :
    LiftBatch.EveryPrice.part bank 66 13260 61680 = true := by kernel_check_true

private theorem part10_5 :
    LiftBatch.EveryPrice.part bank 66 13260 23130 = true := by kernel_check_true

private theorem part10_6 :
    LiftBatch.EveryPrice.part bank 66 13260 15420 = true := by kernel_check_true

private theorem part10_7 :
    LiftBatch.EveryPrice.part bank 66 13260 38550 = true := by kernel_check_true

private theorem part10_8 :
    LiftBatch.EveryPrice.part bank 66 13260 65280 = true := by kernel_check_true

private theorem part10_9 :
    LiftBatch.EveryPrice.part bank 66 13260 21930 = true := by kernel_check_true

private theorem part10_10 :
    LiftBatch.EveryPrice.part bank 66 13260 13260 = true := by kernel_check_true

private theorem part10_11 :
    LiftBatch.EveryPrice.part bank 66 13260 39270 = true := by kernel_check_true

private theorem part10_12 :
    LiftBatch.EveryPrice.part bank 66 13260 4080 = true := by kernel_check_true

private theorem part10_13 :
    LiftBatch.EveryPrice.part bank 66 13260 42330 = true := by kernel_check_true

private theorem part10_14 :
    LiftBatch.EveryPrice.part bank 66 13260 49980 = true := by kernel_check_true

private theorem part10_15 :
    LiftBatch.EveryPrice.part bank 66 13260 27030 = true := by kernel_check_true

theorem full10 : LiftBatch.EveryPrice.slice bank 66 13260 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part10_0, ⟨part10_1, ⟨part10_2, ⟨part10_3, ⟨part10_4, ⟨part10_5, ⟨part10_6, ⟨part10_7, ⟨part10_8, ⟨part10_9, ⟨part10_10, ⟨part10_11, ⟨part10_12, ⟨part10_13, ⟨part10_14, ⟨part10_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part11_0 :
    LiftBatch.EveryPrice.part bank 66 39270 0 = true := by kernel_check_true

private theorem part11_1 :
    LiftBatch.EveryPrice.part bank 66 39270 43690 = true := by kernel_check_true

private theorem part11_2 :
    LiftBatch.EveryPrice.part bank 66 39270 52428 = true := by kernel_check_true

private theorem part11_3 :
    LiftBatch.EveryPrice.part bank 66 39270 26214 = true := by kernel_check_true

private theorem part11_4 :
    LiftBatch.EveryPrice.part bank 66 39270 61680 = true := by kernel_check_true

private theorem part11_5 :
    LiftBatch.EveryPrice.part bank 66 39270 23130 = true := by kernel_check_true

private theorem part11_6 :
    LiftBatch.EveryPrice.part bank 66 39270 15420 = true := by kernel_check_true

private theorem part11_7 :
    LiftBatch.EveryPrice.part bank 66 39270 38550 = true := by kernel_check_true

private theorem part11_8 :
    LiftBatch.EveryPrice.part bank 66 39270 65280 = true := by kernel_check_true

private theorem part11_9 :
    LiftBatch.EveryPrice.part bank 66 39270 21930 = true := by kernel_check_true

private theorem part11_10 :
    LiftBatch.EveryPrice.part bank 66 39270 13260 = true := by kernel_check_true

private theorem part11_11 :
    LiftBatch.EveryPrice.part bank 66 39270 39270 = true := by kernel_check_true

private theorem part11_12 :
    LiftBatch.EveryPrice.part bank 66 39270 4080 = true := by kernel_check_true

private theorem part11_13 :
    LiftBatch.EveryPrice.part bank 66 39270 42330 = true := by kernel_check_true

private theorem part11_14 :
    LiftBatch.EveryPrice.part bank 66 39270 49980 = true := by kernel_check_true

private theorem part11_15 :
    LiftBatch.EveryPrice.part bank 66 39270 27030 = true := by kernel_check_true

theorem full11 : LiftBatch.EveryPrice.slice bank 66 39270 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part11_0, ⟨part11_1, ⟨part11_2, ⟨part11_3, ⟨part11_4, ⟨part11_5, ⟨part11_6, ⟨part11_7, ⟨part11_8, ⟨part11_9, ⟨part11_10, ⟨part11_11, ⟨part11_12, ⟨part11_13, ⟨part11_14, ⟨part11_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part12_0 :
    LiftBatch.EveryPrice.part bank 66 4080 0 = true := by kernel_check_true

private theorem part12_1 :
    LiftBatch.EveryPrice.part bank 66 4080 43690 = true := by kernel_check_true

private theorem part12_2 :
    LiftBatch.EveryPrice.part bank 66 4080 52428 = true := by kernel_check_true

private theorem part12_3 :
    LiftBatch.EveryPrice.part bank 66 4080 26214 = true := by kernel_check_true

private theorem part12_4 :
    LiftBatch.EveryPrice.part bank 66 4080 61680 = true := by kernel_check_true

private theorem part12_5 :
    LiftBatch.EveryPrice.part bank 66 4080 23130 = true := by kernel_check_true

private theorem part12_6 :
    LiftBatch.EveryPrice.part bank 66 4080 15420 = true := by kernel_check_true

private theorem part12_7 :
    LiftBatch.EveryPrice.part bank 66 4080 38550 = true := by kernel_check_true

private theorem part12_8 :
    LiftBatch.EveryPrice.part bank 66 4080 65280 = true := by kernel_check_true

private theorem part12_9 :
    LiftBatch.EveryPrice.part bank 66 4080 21930 = true := by kernel_check_true

private theorem part12_10 :
    LiftBatch.EveryPrice.part bank 66 4080 13260 = true := by kernel_check_true

private theorem part12_11 :
    LiftBatch.EveryPrice.part bank 66 4080 39270 = true := by kernel_check_true

private theorem part12_12 :
    LiftBatch.EveryPrice.part bank 66 4080 4080 = true := by kernel_check_true

private theorem part12_13 :
    LiftBatch.EveryPrice.part bank 66 4080 42330 = true := by kernel_check_true

private theorem part12_14 :
    LiftBatch.EveryPrice.part bank 66 4080 49980 = true := by kernel_check_true

private theorem part12_15 :
    LiftBatch.EveryPrice.part bank 66 4080 27030 = true := by kernel_check_true

theorem full12 : LiftBatch.EveryPrice.slice bank 66 4080 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part12_0, ⟨part12_1, ⟨part12_2, ⟨part12_3, ⟨part12_4, ⟨part12_5, ⟨part12_6, ⟨part12_7, ⟨part12_8, ⟨part12_9, ⟨part12_10, ⟨part12_11, ⟨part12_12, ⟨part12_13, ⟨part12_14, ⟨part12_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Fourth
