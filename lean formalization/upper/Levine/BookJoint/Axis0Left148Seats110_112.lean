import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

theorem checked148_110 : run 0 148 110 = true := of_quick (by kernel_check_true)
theorem checked148_111 : run 0 148 111 = true := of_quick (by kernel_check_true)
theorem checked148_112 : run 0 148 112 = true := of_quick (by kernel_check_true)

end Levine.BookPair.Joint
