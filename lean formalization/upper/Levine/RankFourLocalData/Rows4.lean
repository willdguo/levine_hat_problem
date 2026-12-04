import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows4 : List (ℕ × Certificate) := [
  ⟨3827, ⟨.marked 1, [.marked 1, .marked 0, .star (WeightedStarData.ticket 0x1041081001041040041001100), .star (WeightedStarData.ticket 0x30011030420820c00c3041200)]⟩⟩,
  ⟨3832, ⟨.star (WeightedStarData.ticket 0x2040041041042002002042100), [.marked 15, .marked 7, .star (WeightedStarData.ticket 0x1041041040042080041001100)]⟩⟩,
  ⟨3833, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1081000042041040041001100), .star (WeightedStarData.ticket 0x42041041042041001040100)]⟩⟩,
  ⟨3841, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041041001082040041001100), .star (WeightedStarData.ticket 0x1040001002042041040042100), .star (WeightedStarData.ticket 0x1041001001041080041001100)]⟩⟩,
  ⟨3842, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041041041041040041001100)]⟩⟩,
  ⟨3861, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x40081040042041041041100)]⟩⟩,
  ⟨3872, ⟨.marked 4, [.marked 4, .marked 7, .star (WeightedStarData.ticket 0x1041041041042000002002100)]⟩⟩,
  ⟨3876, ⟨.marked 6, [.marked 6, .star (WeightedStarData.ticket 0x2043042082042102042041200)]⟩⟩,
  ⟨3891, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x41041040041040042041100)]⟩⟩,
  ⟨3897, ⟨.star (WeightedStarData.ticket 0x2002001041041042002081100), [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x41001041041041042040100), .star (WeightedStarData.ticket 0x1041041041040081002040100), .star (WeightedStarData.ticket 0x1041042001041042002000100)]⟩⟩,
  ⟨3957, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x40410840840820410c4041280), .star (WeightedStarData.ticket 0x11010820810c2041084103280), .star (WeightedStarData.ticket 0x10c1041043045083102104280)]⟩⟩,
  ⟨3968, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1001041040042041041041100)]⟩⟩,
  ⟨3980, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x10c10420c3084041083041200)]⟩⟩,
  ⟨4027, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x20810810440c11040850c1280)]⟩⟩,
  ⟨4043, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1081081081043041042040180)]⟩⟩,
  ⟨4046, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x2041041041081083042040180)]⟩⟩]

theorem rows4_checked : rows4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
