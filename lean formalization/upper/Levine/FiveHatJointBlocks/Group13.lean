import Levine.FiveHatJointBlocks.Group12

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_26 : block 26 := by decide +kernel
theorem block_27 : block 27 := by decide +kernel

theorem model_13 : support 13 := by decide +kernel

end Levine.FiveHats.Joint.Checked
