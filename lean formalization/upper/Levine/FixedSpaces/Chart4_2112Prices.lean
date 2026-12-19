import Levine.LowSignedMatrixProfile
import Levine.Quotient.CensusBoolean

namespace Levine.FixedSpaces.Chart4_2112
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

open LowSigned

private def price0 : MatrixProfile :=
  ⟨⟨0x1000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000, 0x10000000200000003000000000000000000000003000000020000000100000000000000030000000200000001000000010000000200000003⟩, by kernel_check_true⟩

private def prices : Array MatrixProfile := #[price0]

def orientationCost (i : Nat) := prices[i]?.getD price0

end Levine.FixedSpaces.Chart4_2112
