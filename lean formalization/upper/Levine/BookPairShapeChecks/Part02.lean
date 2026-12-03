import Levine.BookPairShapes

namespace Levine.BookPair.ShapeChecks
set_option maxRecDepth 65536
set_option maxHeartbeats 220000000

theorem row20 : (shape 20).valid=true := by decide +kernel
theorem row21 : (shape 21).valid=true := by decide +kernel
theorem row22 : (shape 22).valid=true := by decide +kernel
theorem row23 : (shape 23).valid=true := by decide +kernel
theorem row24 : (shape 24).valid=true := by decide +kernel
theorem row25 : (shape 25).valid=true := by decide +kernel
theorem row26 : (shape 26).valid=true := by decide +kernel
theorem row27 : (shape 27).valid=true := by decide +kernel
theorem row28 : (shape 28).valid=true := by decide +kernel
theorem row29 : (shape 29).valid=true := by decide +kernel

end Levine.BookPair.ShapeChecks
