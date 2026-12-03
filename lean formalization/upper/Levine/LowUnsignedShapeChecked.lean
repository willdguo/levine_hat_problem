import Levine.LowUnsignedShapeChecks.Part000
import Levine.LowUnsignedShapeChecks.Part001
import Levine.LowUnsignedShapeChecks.Part002

namespace Levine.LowUnsigned
theorem shapeAt_all : Covers shapeAt 0 5732 :=
  (covers_join shapeAtPart000 (covers_join shapeAtPart001 shapeAtPart002))
end Levine.LowUnsigned
