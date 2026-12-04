import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows3 : List (ℕ × Certificate) := [
  ⟨3685, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩,
  ⟨3687, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1042041042042081042081180)]⟩⟩,
  ⟨3690, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041001002002041041041100)]⟩⟩,
  ⟨3696, ⟨.star (WeightedStarData.ticket 0x41041041002041041041100), [.marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩,
  ⟨3699, ⟨.star (WeightedStarData.ticket 0x41041041002041041041100), [.marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩,
  ⟨3720, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1001041041002041041040100)]⟩⟩,
  ⟨3733, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1084042103043042143041280)]⟩⟩,
  ⟨3764, ⟨.marked 6, [.marked 6, .star (WeightedStarData.ticket 0x1082041042001081081041180)]⟩⟩,
  ⟨3802, ⟨.star (WeightedStarData.ticket 0x1042042082042082042081180), [.marked 5, .star (WeightedStarData.ticket 0x10420420800420410420c1180), .star (WeightedStarData.ticket 0x2001041041042043042081180), .star (WeightedStarData.ticket 0x10420420800030c2041081180)]⟩⟩,
  ⟨3806, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1001081001042041040041100)]⟩⟩,
  ⟨3808, ⟨.star (WeightedStarData.ticket 0x1042041001042002042041100), [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041041041041040041001100), .star (WeightedStarData.ticket 0x1042002083041080080002180), .star (WeightedStarData.ticket 0x1040041001042080042041100)]⟩⟩,
  ⟨3811, ⟨.star (WeightedStarData.ticket 0x1001042041041042042002100), [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x1041081001040041041040100), .star (WeightedStarData.ticket 0x2002001041041041041000100)]⟩⟩,
  ⟨3813, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1042041043083041042040180), .star (WeightedStarData.ticket 0x1040042002043042081082180)]⟩⟩,
  ⟨3816, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x10c30c11040420410c4041280), .star (WeightedStarData.ticket 0x20810c2042044081082042200)]⟩⟩,
  ⟨3819, ⟨.star (WeightedStarData.ticket 0x4101081084085101041043280), [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x4101081084085101041043280), .star (WeightedStarData.ticket 0x20400430410420400800c1180)]⟩⟩,
  ⟨3820, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x41041001041041042080100)]⟩⟩]

theorem rows3_checked : rows3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
