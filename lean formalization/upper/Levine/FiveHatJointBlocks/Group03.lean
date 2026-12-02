import Levine.FiveHatJointBlocks.Group02

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_6 : block 6 := by decide +kernel
theorem block_7 : block 7 := by decide +kernel

theorem model_3 : support 3 := by decide +kernel

end Levine.FiveHats.Joint.Checked
