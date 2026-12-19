import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.EveryPrice

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem part13_0 :
    LiftBatch.EveryPrice.part bank 66 42330 0 = true := by kernel_check_true

private theorem part13_1 :
    LiftBatch.EveryPrice.part bank 66 42330 43690 = true := by kernel_check_true

private theorem part13_2 :
    LiftBatch.EveryPrice.part bank 66 42330 52428 = true := by kernel_check_true

private theorem part13_3 :
    LiftBatch.EveryPrice.part bank 66 42330 26214 = true := by kernel_check_true

private theorem part13_4 :
    LiftBatch.EveryPrice.part bank 66 42330 61680 = true := by kernel_check_true

private theorem part13_5 :
    LiftBatch.EveryPrice.part bank 66 42330 23130 = true := by kernel_check_true

private theorem part13_6 :
    LiftBatch.EveryPrice.part bank 66 42330 15420 = true := by kernel_check_true

private theorem part13_7 :
    LiftBatch.EveryPrice.part bank 66 42330 38550 = true := by kernel_check_true

private theorem part13_8 :
    LiftBatch.EveryPrice.part bank 66 42330 65280 = true := by kernel_check_true

private theorem part13_9 :
    LiftBatch.EveryPrice.part bank 66 42330 21930 = true := by kernel_check_true

private theorem part13_10 :
    LiftBatch.EveryPrice.part bank 66 42330 13260 = true := by kernel_check_true

private theorem part13_11 :
    LiftBatch.EveryPrice.part bank 66 42330 39270 = true := by kernel_check_true

private theorem part13_12 :
    LiftBatch.EveryPrice.part bank 66 42330 4080 = true := by kernel_check_true

private theorem part13_13 :
    LiftBatch.EveryPrice.part bank 66 42330 42330 = true := by kernel_check_true

private theorem part13_14 :
    LiftBatch.EveryPrice.part bank 66 42330 49980 = true := by kernel_check_true

private theorem part13_15 :
    LiftBatch.EveryPrice.part bank 66 42330 27030 = true := by kernel_check_true

theorem full13 : LiftBatch.EveryPrice.slice bank 66 42330 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part13_0, ⟨part13_1, ⟨part13_2, ⟨part13_3, ⟨part13_4, ⟨part13_5, ⟨part13_6, ⟨part13_7, ⟨part13_8, ⟨part13_9, ⟨part13_10, ⟨part13_11, ⟨part13_12, ⟨part13_13, ⟨part13_14, ⟨part13_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part14_0 :
    LiftBatch.EveryPrice.part bank 66 49980 0 = true := by kernel_check_true

private theorem part14_1 :
    LiftBatch.EveryPrice.part bank 66 49980 43690 = true := by kernel_check_true

private theorem part14_2 :
    LiftBatch.EveryPrice.part bank 66 49980 52428 = true := by kernel_check_true

private theorem part14_3 :
    LiftBatch.EveryPrice.part bank 66 49980 26214 = true := by kernel_check_true

private theorem part14_4 :
    LiftBatch.EveryPrice.part bank 66 49980 61680 = true := by kernel_check_true

private theorem part14_5 :
    LiftBatch.EveryPrice.part bank 66 49980 23130 = true := by kernel_check_true

private theorem part14_6 :
    LiftBatch.EveryPrice.part bank 66 49980 15420 = true := by kernel_check_true

private theorem part14_7 :
    LiftBatch.EveryPrice.part bank 66 49980 38550 = true := by kernel_check_true

private theorem part14_8 :
    LiftBatch.EveryPrice.part bank 66 49980 65280 = true := by kernel_check_true

private theorem part14_9 :
    LiftBatch.EveryPrice.part bank 66 49980 21930 = true := by kernel_check_true

private theorem part14_10 :
    LiftBatch.EveryPrice.part bank 66 49980 13260 = true := by kernel_check_true

private theorem part14_11 :
    LiftBatch.EveryPrice.part bank 66 49980 39270 = true := by kernel_check_true

private theorem part14_12 :
    LiftBatch.EveryPrice.part bank 66 49980 4080 = true := by kernel_check_true

private theorem part14_13 :
    LiftBatch.EveryPrice.part bank 66 49980 42330 = true := by kernel_check_true

private theorem part14_14 :
    LiftBatch.EveryPrice.part bank 66 49980 49980 = true := by kernel_check_true

private theorem part14_15 :
    LiftBatch.EveryPrice.part bank 66 49980 27030 = true := by kernel_check_true

theorem full14 : LiftBatch.EveryPrice.slice bank 66 49980 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part14_0, ⟨part14_1, ⟨part14_2, ⟨part14_3, ⟨part14_4, ⟨part14_5, ⟨part14_6, ⟨part14_7, ⟨part14_8, ⟨part14_9, ⟨part14_10, ⟨part14_11, ⟨part14_12, ⟨part14_13, ⟨part14_14, ⟨part14_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private theorem part15_0 :
    LiftBatch.EveryPrice.part bank 66 27030 0 = true := by kernel_check_true

private theorem part15_1 :
    LiftBatch.EveryPrice.part bank 66 27030 43690 = true := by kernel_check_true

private theorem part15_2 :
    LiftBatch.EveryPrice.part bank 66 27030 52428 = true := by kernel_check_true

private theorem part15_3 :
    LiftBatch.EveryPrice.part bank 66 27030 26214 = true := by kernel_check_true

private theorem part15_4 :
    LiftBatch.EveryPrice.part bank 66 27030 61680 = true := by kernel_check_true

private theorem part15_5 :
    LiftBatch.EveryPrice.part bank 66 27030 23130 = true := by kernel_check_true

private theorem part15_6 :
    LiftBatch.EveryPrice.part bank 66 27030 15420 = true := by kernel_check_true

private theorem part15_7 :
    LiftBatch.EveryPrice.part bank 66 27030 38550 = true := by kernel_check_true

private theorem part15_8 :
    LiftBatch.EveryPrice.part bank 66 27030 65280 = true := by kernel_check_true

private theorem part15_9 :
    LiftBatch.EveryPrice.part bank 66 27030 21930 = true := by kernel_check_true

private theorem part15_10 :
    LiftBatch.EveryPrice.part bank 66 27030 13260 = true := by kernel_check_true

private theorem part15_11 :
    LiftBatch.EveryPrice.part bank 66 27030 39270 = true := by kernel_check_true

private theorem part15_12 :
    LiftBatch.EveryPrice.part bank 66 27030 4080 = true := by kernel_check_true

private theorem part15_13 :
    LiftBatch.EveryPrice.part bank 66 27030 42330 = true := by kernel_check_true

private theorem part15_14 :
    LiftBatch.EveryPrice.part bank 66 27030 49980 = true := by kernel_check_true

private theorem part15_15 :
    LiftBatch.EveryPrice.part bank 66 27030 27030 = true := by kernel_check_true

theorem full15 : LiftBatch.EveryPrice.slice bank 66 27030 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part15_0, ⟨part15_1, ⟨part15_2, ⟨part15_3, ⟨part15_4, ⟨part15_5, ⟨part15_6, ⟨part15_7, ⟨part15_8, ⟨part15_9, ⟨part15_10, ⟨part15_11, ⟨part15_12, ⟨part15_13, ⟨part15_14, ⟨part15_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Fourth
