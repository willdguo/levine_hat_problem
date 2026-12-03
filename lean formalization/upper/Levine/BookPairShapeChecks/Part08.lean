import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row80 : (shape 80).valid=true := by decide +kernel
theorem row81 : (shape 81).valid=true := by decide +kernel
theorem row82 : (shape 82).valid=true := by decide +kernel
theorem row83 : (shape 83).valid=true := by decide +kernel
theorem row84 : (shape 84).valid=true := by decide +kernel
theorem row85 : (shape 85).valid=true := by decide +kernel
theorem row86 : (shape 86).valid=true := by decide +kernel
theorem row87 : (shape 87).valid=true := by decide +kernel
theorem row88 : (shape 88).valid=true := by decide +kernel
theorem row89 : (shape 89).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
