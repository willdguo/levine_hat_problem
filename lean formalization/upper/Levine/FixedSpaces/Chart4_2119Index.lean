import Levine.FixedSpaceRoutes
import Levine.FixedSpaces.Chart4_2119Local000
import Levine.FixedSpaces.Chart4_2119Local001
import Levine.RankFourSigned.Terminals19

namespace Levine.FixedSpaces.Chart4_2119
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

private def destinations : Array Destination := #[
  dest0,
  dest1,
  dest2,
  dest3,
  dest4,
  dest5,
  dest6,
  dest7,
  dest8,
  dest9,
  dest10,
  dest11,
  dest12,
  dest13,
  dest14,
  dest15,
  dest16,
  dest17,
  dest18,
  dest19,
  dest20,
  dest21,
  dest22,
  dest23,
  dest24,
  dest25,
  dest26,
  dest27,
  dest28,
  dest29,
  dest30,
  dest31,
  destination RankFourSigned.terminal322,
  destination RankFourSigned.terminal323,
  destination RankFourSigned.terminal324]

def select (i : Nat) := destinations[i]?.getD (dest0)

end Levine.FixedSpaces.Chart4_2119
