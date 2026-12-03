import Levine.LowUnsignedPriceChecks.Part000

namespace Levine.LowUnsigned
theorem priceAt_all : Covers priceAt 0 45 :=
  priceAtPart000

set_option maxRecDepth 65536 in
set_option maxHeartbeats 64000000 in
/-- Exactly this many of the 5,732 representatives use an unsigned price. -/
theorem paid_count : ((List.finRange 5732).filter paid).length=5062 := by decide +kernel

end Levine.LowUnsigned
