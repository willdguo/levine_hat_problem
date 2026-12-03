import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row50 : (shape 50).valid=true := by decide +kernel
theorem row51 : (shape 51).valid=true := by decide +kernel
theorem row52 : (shape 52).valid=true := by decide +kernel
theorem row53 : (shape 53).valid=true := by decide +kernel
theorem row54 : (shape 54).valid=true := by decide +kernel
theorem row55 : (shape 55).valid=true := by decide +kernel
theorem row56 : (shape 56).valid=true := by decide +kernel
theorem row57 : (shape 57).valid=true := by decide +kernel
theorem row58 : (shape 58).valid=true := by decide +kernel
theorem row59 : (shape 59).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
