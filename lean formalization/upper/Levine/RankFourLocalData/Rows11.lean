import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows11 : List (ℕ × Certificate) := [
  ⟨5889, ⟨.star (WeightedStarData.ticket 0x1041041041042001041040100), [.marked 7, .star (WeightedStarData.ticket 0x1041041041042001041040100)]⟩⟩,
  ⟨5909, ⟨.star (WeightedStarData.ticket 0x41040082042000042041100), [.marked 7, .marked 10, .star (WeightedStarData.ticket 0x40820411011050440410c2280), .star (WeightedStarData.ticket 0x41040082042000042041100)]⟩⟩,
  ⟨5911, ⟨.star (WeightedStarData.ticket 0x1041041041042042042040100), [.marked 7, .marked 3, .star (WeightedStarData.ticket 0x41041001042041041040100)]⟩⟩,
  ⟨5917, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x1081040042001040041040100)]⟩⟩,
  ⟨5920, ⟨.marked 5, [.marked 5, .marked 13, .star (WeightedStarData.ticket 0x2082041082042041082180)]⟩⟩,
  ⟨5923, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1042041001041041042100)]⟩⟩,
  ⟨5924, ⟨.star (WeightedStarData.ticket 0x82001082042041083041180), [.marked 3, .star (WeightedStarData.ticket 0x82001082042041083041180), .star (WeightedStarData.ticket 0x41041040041081041002100)]⟩⟩,
  ⟨5926, ⟨.star (WeightedStarData.ticket 0x10830c1042043081044081200), [.marked 3, .star (WeightedStarData.ticket 0x10830c1042043081044081200), .star (WeightedStarData.ticket 0x1041041041041042001100)]⟩⟩,
  ⟨5929, ⟨.marked 15, [.marked 15, .star (WeightedStarData.ticket 0x1002041001081041040001100), .star (WeightedStarData.ticket 0x2080042002082080082041180)]⟩⟩,
  ⟨5935, ⟨.marked 1, [.marked 1, .star (WeightedStarData.ticket 0x2041042041040040081100)]⟩⟩,
  ⟨5941, ⟨.marked 9, [.marked 9, .marked 1, .star (WeightedStarData.ticket 0x81041081001000041041100)]⟩⟩,
  ⟨5947, ⟨.marked 5, [.marked 5, .marked 6, .star (WeightedStarData.ticket 0x1082081042043002040080180)]⟩⟩]

theorem rows11_checked : rows11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
