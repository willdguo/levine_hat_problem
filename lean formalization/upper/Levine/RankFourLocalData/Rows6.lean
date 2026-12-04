import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows6 : List (ℕ × Certificate) := [
  ⟨4535, ⟨.marked 7, [.marked 7, .marked 10, .star (WeightedStarData.ticket 0x41002041001041041041100)]⟩⟩,
  ⟨4539, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x81041041041001001080100)]⟩⟩,
  ⟨4566, ⟨.marked 5, [.marked 5, .marked 9, .star (WeightedStarData.ticket 0x2040041041041001001041100), .star (WeightedStarData.ticket 0x10420c30c10830010c3002200)]⟩⟩,
  ⟨4575, ⟨.marked 9, [.marked 9, .marked 15, .star (WeightedStarData.ticket 0x1001081000042040042041100)]⟩⟩,
  ⟨4598, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x81041040002001041042100), .star (WeightedStarData.ticket 0x10c2041083041001041042180)]⟩⟩,
  ⟨4600, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x2081082082042041041001180)]⟩⟩,
  ⟨4626, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x20820c40410430c3083082280)]⟩⟩,
  ⟨4627, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1081041000041041041040100)]⟩⟩,
  ⟨4632, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x20c3083001083101085082280), .star (WeightedStarData.ticket 0x2041041000002041041002100)]⟩⟩,
  ⟨4714, ⟨.marked 4, [.marked 4, .marked 15, .star (WeightedStarData.ticket 0x1001081001081001081001100)]⟩⟩,
  ⟨4726, ⟨.marked 8, [.marked 8, .marked 9, .star (WeightedStarData.ticket 0x1041001042042001001041100), .star (WeightedStarData.ticket 0x1041041002042001041001100)]⟩⟩,
  ⟨4765, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x41041001042042001041100)]⟩⟩,
  ⟨4770, ⟨.star (WeightedStarData.ticket 0x10000410410010410410410c0), [.marked 3, .star (WeightedStarData.ticket 0x40002042001041081041100), .star (WeightedStarData.ticket 0x1001001041041041041040100), .star (WeightedStarData.ticket 0x1001001041041042001041100), .star (WeightedStarData.ticket 0x820411030420c10c3042200)]⟩⟩,
  ⟨4781, ⟨.marked 3, [.marked 3, .marked 9, .star (WeightedStarData.ticket 0x1041001001042080041041100)]⟩⟩,
  ⟨4793, ⟨.marked 3, [.marked 3, .marked 9, .star (WeightedStarData.ticket 0x2080042043041082002080180), .star (WeightedStarData.ticket 0x10410c3081003002041081180)]⟩⟩,
  ⟨4834, ⟨.star (WeightedStarData.ticket 0x1041042081043082042042180), [.marked 9, .marked 11, .star (WeightedStarData.ticket 0x1041042081043082042042180)]⟩⟩]

theorem rows6_checked : rows6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
