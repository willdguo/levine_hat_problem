import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row60 : (shape 60).valid=true := by decide +kernel
theorem row61 : (shape 61).valid=true := by decide +kernel
theorem row62 : (shape 62).valid=true := by decide +kernel
theorem row63 : (shape 63).valid=true := by decide +kernel
theorem row64 : (shape 64).valid=true := by decide +kernel
theorem row65 : (shape 65).valid=true := by decide +kernel
theorem row66 : (shape 66).valid=true := by decide +kernel
theorem row67 : (shape 67).valid=true := by decide +kernel
theorem row68 : (shape 68).valid=true := by decide +kernel
theorem row69 : (shape 69).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
