import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row90 : (shape 90).valid=true := by decide +kernel
theorem row91 : (shape 91).valid=true := by decide +kernel
theorem row92 : (shape 92).valid=true := by decide +kernel
theorem row93 : (shape 93).valid=true := by decide +kernel
theorem row94 : (shape 94).valid=true := by decide +kernel
theorem row95 : (shape 95).valid=true := by decide +kernel
theorem row96 : (shape 96).valid=true := by decide +kernel
theorem row97 : (shape 97).valid=true := by decide +kernel
theorem row98 : (shape 98).valid=true := by decide +kernel
theorem row99 : (shape 99).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
