import Levine.LowSignedMatrixProfile
import Levine.Quotient.CensusBoolean

namespace Levine.FixedSpaces.Chart4_16
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

open LowSigned

private def price0 : MatrixProfile :=
  ⟨⟨0xb400000000000000610000001d00000000000000000000000000000000000000000000000000000077000000c5000000000000000000000000, 0x126000001f0000001da0000013c000001480000007e000000940000013200000196000001ba000000e20000026e000000d8000000b40000018c⟩, by kernel_check_true⟩

private def price1 : MatrixProfile :=
  ⟨⟨0x100000000000000000000000000000000000000000000000100000000000000000000000000000000, 0x10000000100000000000000020000000200000000000000010000000100000000000000020000000100000001000000010000000100000002⟩, by kernel_check_true⟩

private def prices : Array MatrixProfile := #[price0, price1]

def orientationCost (i : Nat) := prices[i]?.getD price0

end Levine.FixedSpaces.Chart4_16
