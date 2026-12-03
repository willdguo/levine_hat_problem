import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row10 : (shape 10).valid=true := by decide +kernel
theorem row11 : (shape 11).valid=true := by decide +kernel
theorem row12 : (shape 12).valid=true := by decide +kernel
theorem row13 : (shape 13).valid=true := by decide +kernel
theorem row14 : (shape 14).valid=true := by decide +kernel
theorem row15 : (shape 15).valid=true := by decide +kernel
theorem row16 : (shape 16).valid=true := by decide +kernel
theorem row17 : (shape 17).valid=true := by decide +kernel
theorem row18 : (shape 18).valid=true := by decide +kernel
theorem row19 : (shape 19).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
