import Levine.FiveHatJointBlocks.Group05

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_12 : block 12 := by decide +kernel
theorem block_13 : block 13 := by decide +kernel

theorem model_6 : support 6 := by decide +kernel

end Levine.FiveHats.Joint.Checked
