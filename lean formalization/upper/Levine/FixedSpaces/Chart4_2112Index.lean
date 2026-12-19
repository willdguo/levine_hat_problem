import Levine.FixedSpaceRoutes
import Levine.FixedSpaces.Chart4_2112Local000

namespace Levine.FixedSpaces.Chart4_2112
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

private def destinations : Array Destination := #[
  dest0]

def select (i : Nat) := destinations[i]?.getD (dest0)

end Levine.FixedSpaces.Chart4_2112
