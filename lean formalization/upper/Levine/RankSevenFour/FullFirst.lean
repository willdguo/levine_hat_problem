import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.EveryPrice

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem part0_0 :
    LiftBatch.EveryPrice.part bank 66 0 0 = true := by kernel_check_true

private theorem part0_1 :
    LiftBatch.EveryPrice.part bank 66 0 43690 = true := by kernel_check_true

private theorem part0_2 :
    LiftBatch.EveryPrice.part bank 66 0 52428 = true := by kernel_check_true

private theorem part0_3 :
    LiftBatch.EveryPrice.part bank 66 0 26214 = true := by kernel_check_true

private theorem part0_4 :
    LiftBatch.EveryPrice.part bank 66 0 61680 = true := by kernel_check_true

private theorem part0_5 :
    LiftBatch.EveryPrice.part bank 66 0 23130 = true := by kernel_check_true

private theorem part0_6 :
    LiftBatch.EveryPrice.part bank 66 0 15420 = true := by kernel_check_true

private theorem part0_7 :
    LiftBatch.EveryPrice.part bank 66 0 38550 = true := by kernel_check_true

private theorem part0_8 :
    LiftBatch.EveryPrice.part bank 66 0 65280 = true := by kernel_check_true

private theorem part0_9 :
    LiftBatch.EveryPrice.part bank 66 0 21930 = true := by kernel_check_true

private theorem part0_10 :
    LiftBatch.EveryPrice.part bank 66 0 13260 = true := by kernel_check_true

private theorem part0_11 :
    LiftBatch.EveryPrice.part bank 66 0 39270 = true := by kernel_check_true

private theorem part0_12 :
    LiftBatch.EveryPrice.part bank 66 0 4080 = true := by kernel_check_true

private theorem part0_13 :
    LiftBatch.EveryPrice.part bank 66 0 42330 = true := by kernel_check_true

private theorem part0_14 :
    LiftBatch.EveryPrice.part bank 66 0 49980 = true := by kernel_check_true

private theorem part0_15 :
    LiftBatch.EveryPrice.part bank 66 0 27030 = true := by kernel_check_true

theorem first : LiftBatch.EveryPrice.slice bank 66 0 = true := by
  rw [LiftBatch.EveryPrice.slice, show ChartWalsh.choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨part0_0, ⟨part0_1, ⟨part0_2, ⟨part0_3, ⟨part0_4, ⟨part0_5, ⟨part0_6, ⟨part0_7, ⟨part0_8, ⟨part0_9, ⟨part0_10, ⟨part0_11, ⟨part0_12, ⟨part0_13, ⟨part0_14, ⟨part0_15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

end Levine.RankSeven.Fourth
