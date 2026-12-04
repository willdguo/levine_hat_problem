import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows5 : List (ℕ × Certificate) := [
  ⟨4061, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x10440820420c51010810c4280)]⟩⟩,
  ⟨4066, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x1001041040042041080041100)]⟩⟩,
  ⟨4067, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x1001041041001040081041100)]⟩⟩,
  ⟨4129, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x10c10c30410c3100080084280)]⟩⟩,
  ⟨4135, ⟨.star (WeightedStarData.ticket 0x20810440830440c1081080200), [.marked 0, .star (WeightedStarData.ticket 0x2041041001040040040002100), .star (WeightedStarData.ticket 0x20810440830440c1081080200), .star (WeightedStarData.ticket 0x2081044083041040080083200)]⟩⟩,
  ⟨4167, ⟨.star (WeightedStarData.ticket 0x30840c1144084041081042280), [.marked 0, .star (WeightedStarData.ticket 0x30840c1144084041081042280)]⟩⟩,
  ⟨4265, ⟨.star (WeightedStarData.ticket 0x1041001002002002042041100), [.marked 9, .star (WeightedStarData.ticket 0x1041001002002002042041100)]⟩⟩,
  ⟨4269, ⟨.marked 10, [.marked 10, .marked 2, .star (WeightedStarData.ticket 0x1001042041041041001040100)]⟩⟩,
  ⟨4281, ⟨.marked 14, [.marked 14, .marked 0, .star (WeightedStarData.ticket 0x1081082042043042001041180), .star (WeightedStarData.ticket 0x31431041860810410860c3380)]⟩⟩,
  ⟨4285, ⟨.star (WeightedStarData.ticket 0x1041081082002000040041100), [.marked 0, .star (WeightedStarData.ticket 0x1041081082002000040041100), .star (WeightedStarData.ticket 0x41081041042040000041100), .star (WeightedStarData.ticket 0x41042000042080040041100), .star (WeightedStarData.ticket 0x41042041002001001041100)]⟩⟩,
  ⟨4377, ⟨.marked 8, [.marked 8, .star (WeightedStarData.ticket 0x1040041041081041001040100)]⟩⟩,
  ⟨4396, ⟨.marked 2, [.marked 2, .marked 12, .star (WeightedStarData.ticket 0x2002082040083041042041180)]⟩⟩,
  ⟨4418, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x1001042041041041001040100)]⟩⟩,
  ⟨4447, ⟨.marked 11, [.marked 11, .marked 0, .star (WeightedStarData.ticket 0x1041041041041000040041100)]⟩⟩,
  ⟨4520, ⟨.marked 4, [.marked 4, .marked 0, .star (WeightedStarData.ticket 0x41080041001041041041100)]⟩⟩,
  ⟨4527, ⟨.marked 10, [.marked 10, .marked 11, .star (WeightedStarData.ticket 0x1001042041041041001040100)]⟩⟩]

theorem rows5_checked : rows5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
