import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows10 : List (ℕ × Certificate) := [
  ⟨5693, ⟨.marked 13, [.marked 13, .marked 0, .star (WeightedStarData.ticket 0x30430420830c20810400c1200)]⟩⟩,
  ⟨5701, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x41001002041041041041100)]⟩⟩,
  ⟨5792, ⟨.star (WeightedStarData.ticket 0x1081041040041042041001100), [.marked 5, .star (WeightedStarData.ticket 0x31020430c1041104101042280), .star (WeightedStarData.ticket 0x1081041040041042041001100), .star (WeightedStarData.ticket 0x30c2041104102043044081280)]⟩⟩,
  ⟨5800, ⟨.star (WeightedStarData.ticket 0x2041040082041042041001100), [.marked 0, .star (WeightedStarData.ticket 0x20410c00c2082041042040180), .star (WeightedStarData.ticket 0x1041080082040041041040100), .star (WeightedStarData.ticket 0x1040041040041042041040100)]⟩⟩,
  ⟨5805, ⟨.star (WeightedStarData.ticket 0x30c20451420431420450c2300), [.marked 0, .star (WeightedStarData.ticket 0x42001001041041082080100), .star (WeightedStarData.ticket 0x1040041000002041042081100), .star (WeightedStarData.ticket 0x42041041002041041001100), .star (WeightedStarData.ticket 0x30c20451420431420450c2300), .star (WeightedStarData.ticket 0x41041041002041041040100), .star (WeightedStarData.ticket 0x40041081001041040082100)]⟩⟩,
  ⟨5807, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1041001041042041041000100)]⟩⟩,
  ⟨5818, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x41041041002040081040100)]⟩⟩,
  ⟨5820, ⟨.marked 3, [.marked 3, .marked 11, .star (WeightedStarData.ticket 0x1041001041041041041040100)]⟩⟩,
  ⟨5821, ⟨.marked 12, [.marked 12, .star (WeightedStarData.ticket 0x41041041081041001001100)]⟩⟩,
  ⟨5826, ⟨.marked 3, [.marked 3, .marked 10, .star (WeightedStarData.ticket 0x41082082002041081082180)]⟩⟩,
  ⟨5830, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x1042081042040041001100)]⟩⟩,
  ⟨5841, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1082081040043042002081180), .star (WeightedStarData.ticket 0x1001081001080081002041100), .star (WeightedStarData.ticket 0x1041001041001041081040100)]⟩⟩,
  ⟨5865, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x1040041041041041001041100)]⟩⟩,
  ⟨5868, ⟨.star (WeightedStarData.ticket 0x30c20411020840c1043042200), [.marked 7, .marked 10, .star (WeightedStarData.ticket 0x1041001041082042000040100)]⟩⟩,
  ⟨5885, ⟨.star (WeightedStarData.ticket 0x2081042082082002002001180), [.marked 7, .star (WeightedStarData.ticket 0x2081042082082002002001180)]⟩⟩,
  ⟨5887, ⟨.star (WeightedStarData.ticket 0x1082002083083082001042180), [.marked 7, .star (WeightedStarData.ticket 0x2041042042082043000081180), .star (WeightedStarData.ticket 0x1103041104084041084081280)]⟩⟩]

theorem rows10_checked : rows10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
