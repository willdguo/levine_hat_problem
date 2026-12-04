import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows8 : List (ℕ × Certificate) := [
  ⟨5320, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x1001041041042040001081100)]⟩⟩,
  ⟨5324, ⟨.star (WeightedStarData.ticket 0x3042041042042042082042180), [.marked 15, .marked 3]⟩⟩,
  ⟨5366, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x42082082002001082081180)]⟩⟩,
  ⟨5378, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x1041041042081081001000100), .star (WeightedStarData.ticket 0x1000041082040041001041100)]⟩⟩,
  ⟨5388, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x1040001042081001001081100), .star (WeightedStarData.ticket 0x42041002041041041040100)]⟩⟩,
  ⟨5402, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x1041082042002041082081180), .star (WeightedStarData.ticket 0x10420430410800c1043083200)]⟩⟩,
  ⟨5417, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x41041002081041001041100)]⟩⟩,
  ⟨5427, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x41041042041000041081100), .star (WeightedStarData.ticket 0x1081041001042041041000100)]⟩⟩,
  ⟨5464, ⟨.marked 4, [.marked 4, .marked 3, .star (WeightedStarData.ticket 0x1040041001042040041042100)]⟩⟩,
  ⟨5478, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x81041042002001041040100)]⟩⟩,
  ⟨5482, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x3105043106041142083081300)]⟩⟩,
  ⟨5486, ⟨.star (WeightedStarData.ticket 0x1041041042002001041041100), [.marked 0, .star (WeightedStarData.ticket 0x42041042001041041000100), .star (WeightedStarData.ticket 0x1040041080001042042041100), .star (WeightedStarData.ticket 0x30410c1144084041082084280), .star (WeightedStarData.ticket 0x1040041081040081040040100), .star (WeightedStarData.ticket 0x1040001081081001001042100), .star (WeightedStarData.ticket 0x1041041042002001041041100), .star (WeightedStarData.ticket 0x1041041002002041041040100)]⟩⟩,
  ⟨5488, ⟨.marked 14, [.marked 14, .star (WeightedStarData.ticket 0x41042042001041001040100)]⟩⟩,
  ⟨5494, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x41042001002041041040100)]⟩⟩,
  ⟨5498, ⟨.marked 7, [.marked 7, .marked 6, .star (WeightedStarData.ticket 0x42041041041040041041100)]⟩⟩,
  ⟨5511, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x3082043045101102041081280)]⟩⟩]

theorem rows8_checked : rows8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
