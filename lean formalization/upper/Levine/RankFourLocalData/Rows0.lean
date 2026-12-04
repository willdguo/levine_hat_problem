import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows0 : List (ℕ × Certificate) := [
  ⟨526, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x20410440421040410440c2280)]⟩⟩,
  ⟨995, ⟨.star (WeightedStarData.ticket 0x10810c2043043043080101200), [.marked 0, .star (WeightedStarData.ticket 0x10810c2043043043080101200)]⟩⟩,
  ⟨1096, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x2081002041041040041100)]⟩⟩,
  ⟨1111, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2041042082042042002001180)]⟩⟩,
  ⟨1124, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x41081042082040042082180)]⟩⟩,
  ⟨1156, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x1082041081001081082041180)]⟩⟩,
  ⟨1590, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x81081002043043041081180)]⟩⟩,
  ⟨1646, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x2103143041104041085082300)]⟩⟩,
  ⟨1656, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x31421031410420420c2045300)]⟩⟩,
  ⟨1673, ⟨.marked 5, [.marked 5, .marked 7, .star (WeightedStarData.ticket 0x1001041041002041001041100)]⟩⟩,
  ⟨1674, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1042082041041041081001180)]⟩⟩,
  ⟨1675, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1000041081041040041041100)]⟩⟩,
  ⟨1731, ⟨.star (WeightedStarData.ticket 0x20010410810830430400c1180), [.marked 0, .star (WeightedStarData.ticket 0x20010410810830430400c1180)]⟩⟩,
  ⟨1736, ⟨.star (WeightedStarData.ticket 0x1041042041002042040001100), [.marked 0, .star (WeightedStarData.ticket 0x1041042041002042040001100)]⟩⟩,
  ⟨1762, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x1041001041001042041041100), .star (WeightedStarData.ticket 0x20c3081186042082145084380), .star (WeightedStarData.ticket 0x41041041001041040040100)]⟩⟩,
  ⟨1776, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1001041041001041001041100)]⟩⟩]

theorem rows0_checked : rows0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
