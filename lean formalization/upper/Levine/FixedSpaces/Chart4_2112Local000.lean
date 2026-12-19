import Levine.FixedSpaceRoutes
import Levine.FixedSpaces.Chart4_2112Prices
import Levine.FixedSpaces.Chart4_2112Profiles
import Levine.Quotient.CensusBoolean
import Levine.RankFourSigned.Bank
import Levine.RankFourSigned.Prices
import Levine.SignedStarPairs

namespace Levine.FixedSpaces.Chart4_2112
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 32768
set_option Elab.async false

open SignedStarTerminal

private def row0 : Data :=
  ⟨⟨0, [1720, 6370, 10772, 21825, 24847], ⟨4, 0x321100301000213, 0x443232413124444⟩,
    #[0, 2112, 2312, 2394, 8192, 8193, 8194, 8195, 957, 934, 3102, 3039, 8199, 8198, 8197, 8196, 8196, 8197, 8198, 8199, 3039, 3102, 934, 957, 8195, 8194, 8193, 8192, 2394, 2312, 2112, 0], [(555, 0)], []⟩, []⟩

def dest0 : Destination :=
  destination (⟨row0, Data.checked (by kernel_check_true)⟩ : Certificate bank orientationCost)

end Levine.FixedSpaces.Chart4_2112
