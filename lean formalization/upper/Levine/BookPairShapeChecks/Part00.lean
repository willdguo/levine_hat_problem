import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row00 : (shape 0).valid=true := by decide +kernel
theorem row01 : (shape 1).valid=true := by decide +kernel
theorem row02 : (shape 2).valid=true := by decide +kernel
theorem row03 : (shape 3).valid=true := by decide +kernel
theorem row04 : (shape 4).valid=true := by decide +kernel
theorem row05 : (shape 5).valid=true := by decide +kernel
theorem row06 : (shape 6).valid=true := by decide +kernel
theorem row07 : (shape 7).valid=true := by decide +kernel
theorem row08 : (shape 8).valid=true := by decide +kernel
theorem row09 : (shape 9).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
