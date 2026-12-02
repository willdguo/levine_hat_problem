import Levine.FiveHatJointBlocks.Group09

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_20 : block 20 := by decide +kernel
theorem block_21 : block 21 := by decide +kernel

theorem model_10 : support 10 := by decide +kernel

end Levine.FiveHats.Joint.Checked
