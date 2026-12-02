import Levine.FiveHatJointBlocks.Group11

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_24 : block 24 := by decide +kernel
theorem block_25 : block 25 := by decide +kernel

theorem model_12 : support 12 := by decide +kernel

end Levine.FiveHats.Joint.Checked
