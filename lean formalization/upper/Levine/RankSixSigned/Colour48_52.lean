import Levine.RankSixSigned.Ledger48

namespace Levine.RankSixSigned.Colours

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

private theorem slot0 : price48.test (hubMask 52) 0 = true := by
  kernel_check_true

private theorem slot2 : price48.test (hubMask 52) 2 = true := by
  kernel_check_true

private theorem slot4 : price48.test (hubMask 52) 4 = true := by
  kernel_check_true

private theorem slot6 : price48.test (hubMask 52) 6 = true := by
  kernel_check_true

theorem resolved48_52 : price48.resolves (hubMask 52) := by
  right
  intro u hu
  simp only [free,List.mem_cons,List.not_mem_nil,or_false] at hu
  rcases hu with rfl|rfl|rfl|rfl
  · exact slot0
  · exact slot2
  · exact slot4
  · exact slot6

end Levine.RankSixSigned.Colours
