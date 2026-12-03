import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row30 : (shape 30).valid=true := by decide +kernel
theorem row31 : (shape 31).valid=true := by decide +kernel
theorem row32 : (shape 32).valid=true := by decide +kernel
theorem row33 : (shape 33).valid=true := by decide +kernel
theorem row34 : (shape 34).valid=true := by decide +kernel
theorem row35 : (shape 35).valid=true := by decide +kernel
theorem row36 : (shape 36).valid=true := by decide +kernel
theorem row37 : (shape 37).valid=true := by decide +kernel
theorem row38 : (shape 38).valid=true := by decide +kernel
theorem row39 : (shape 39).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
