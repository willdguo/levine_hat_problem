import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows7 : List (ℕ × Certificate) := [
  ⟨4845, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x4042043082043104045042280), .star (WeightedStarData.ticket 0x1001001041041041041040100)]⟩⟩,
  ⟨4866, ⟨.star (WeightedStarData.ticket 0x1041041041041002042041100), [.marked 5, .marked 3]⟩⟩,
  ⟨4877, ⟨.star (WeightedStarData.ticket 0x1001082001041042002042100), [.marked 3, .star (WeightedStarData.ticket 0x41001041041002042080100), .star (WeightedStarData.ticket 0x1041040081041041042000100), .star (WeightedStarData.ticket 0x1020430810430c2043041200)]⟩⟩,
  ⟨4958, ⟨.star (WeightedStarData.ticket 0x1001002041081002042042100), [.marked 7, .marked 1]⟩⟩,
  ⟨5017, ⟨.marked 9, [.marked 9, .marked 7, .star (WeightedStarData.ticket 0x1081082042043041041041180)]⟩⟩,
  ⟨5026, ⟨.marked 4, [.marked 4, .marked 9, .star (WeightedStarData.ticket 0x10810430c3084083083082280)]⟩⟩,
  ⟨5042, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x41082042041043043040180)]⟩⟩,
  ⟨5057, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x41041082001001041001100)]⟩⟩,
  ⟨5221, ⟨.star (WeightedStarData.ticket 0x2041041042040042082000100), [.marked 0, .star (WeightedStarData.ticket 0x20c0103041082083083082280)]⟩⟩,
  ⟨5276, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x2084003083105002042101280)]⟩⟩,
  ⟨5281, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x1041001001042041041040100)]⟩⟩,
  ⟨5290, ⟨.marked 2, [.marked 2, .marked 5, .star (WeightedStarData.ticket 0x1041041042001041040041100)]⟩⟩,
  ⟨5292, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x1041041042041000041041100)]⟩⟩,
  ⟨5305, ⟨.marked 4, [.marked 4, .marked 0, .star (WeightedStarData.ticket 0x2041081041041041082041180)]⟩⟩,
  ⟨5311, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x1041001041042000041081100)]⟩⟩,
  ⟨5318, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x30830810830830820c4041280)]⟩⟩]

theorem rows7_checked : rows7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
