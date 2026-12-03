import Levine.LowUnsignedCutChecks.Part000
import Levine.LowUnsignedCutChecks.Part001

namespace Levine.LowUnsigned
theorem cutAt_all : Covers cutAt 0 3616 :=
  (covers_join cutAtPart000 cutAtPart001)
end Levine.LowUnsigned
