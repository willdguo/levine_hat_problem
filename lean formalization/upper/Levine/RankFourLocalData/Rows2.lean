import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows2 : List (ℕ × Certificate) := [
  ⟨3121, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2042043043042081043002200)]⟩⟩,
  ⟨3126, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x1001001041040042041002100)]⟩⟩,
  ⟨3165, ⟨.marked 5, [.marked 5, .marked 3, .star (WeightedStarData.ticket 0x1081041042041041001000100)]⟩⟩,
  ⟨3205, ⟨.marked 7, [.marked 7, .marked 6, .star (WeightedStarData.ticket 0x1081041042041041001000100)]⟩⟩,
  ⟨3238, ⟨.marked 2, [.marked 2, .marked 0, .star (WeightedStarData.ticket 0x10410410430440c31030c4280)]⟩⟩,
  ⟨3239, ⟨.star (WeightedStarData.ticket 0x1041041040002081041041100), [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x1041041040002081041041100)]⟩⟩,
  ⟨3264, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x30c20830c1041083144040280), .star (WeightedStarData.ticket 0x1041041041042080080100)]⟩⟩,
  ⟨3306, ⟨.marked 5, [.marked 5, .marked 3, .star (WeightedStarData.ticket 0x1081082082080082002040180)]⟩⟩,
  ⟨3318, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x2042041082042001041041180)]⟩⟩,
  ⟨3366, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x10400c10420c2081081040180)]⟩⟩,
  ⟨3451, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x30c20460851840c6041103380), .star (WeightedStarData.ticket 0x30c20460850440c6181103380)]⟩⟩,
  ⟨3471, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1001040042081041001041100)]⟩⟩,
  ⟨3510, ⟨.marked 11, [.marked 11, .marked 0, .star (WeightedStarData.ticket 0x40041001042081042040100), .star (WeightedStarData.ticket 0x1040041000042082041040100), .star (WeightedStarData.ticket 0x42041001041001001042100)]⟩⟩,
  ⟨3624, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x81001001041081041040100)]⟩⟩,
  ⟨3680, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x2042000042083081041081180)]⟩⟩,
  ⟨3682, ⟨.star (WeightedStarData.ticket 0x41041041002041041041100), [.marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩]

theorem rows2_checked : rows2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
