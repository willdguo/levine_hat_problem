import Levine.RankSixSigned.Ledger48

namespace Levine.RankSixSigned.Colours

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

theorem resolved48_36 : price48.resolves (hubMask 36) := by
  exact Or.inl (by kernel_check_true)

end Levine.RankSixSigned.Colours
