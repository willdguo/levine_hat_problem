import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows1 : List (ℕ × Certificate) := [
  ⟨1781, ⟨.star (WeightedStarData.ticket 0x1042042083001083040042180), [.marked 0, .star (WeightedStarData.ticket 0x1042042083001083040042180), .star (WeightedStarData.ticket 0x1001041042041001040001100), .star (WeightedStarData.ticket 0x10c4041084084044080041280), .star (WeightedStarData.ticket 0x10420410800420c2040041180)]⟩⟩,
  ⟨1791, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1000042001041040082041100)]⟩⟩,
  ⟨1798, ⟨.star (WeightedStarData.ticket 0x2040002041041042040002100), [.marked 0, .star (WeightedStarData.ticket 0x2040002041041042040002100), .star (WeightedStarData.ticket 0x30820810460431441400c5380)]⟩⟩,
  ⟨1834, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x30c3041101104084041100280)]⟩⟩,
  ⟨1861, ⟨.marked 6, [.marked 6, .marked 7, .star (WeightedStarData.ticket 0x1041082002041042042081180)]⟩⟩,
  ⟨1871, ⟨.star (WeightedStarData.ticket 0x1001080042041042080001100), [.marked 0, .star (WeightedStarData.ticket 0x1001080042041042080001100)]⟩⟩,
  ⟨1874, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0xc1041002082082042002180)]⟩⟩,
  ⟨1893, ⟨.star (WeightedStarData.ticket 0x2001041042002042040040100), [.marked 0, .star (WeightedStarData.ticket 0x2001041042002042040040100), .star (WeightedStarData.ticket 0x2001041041041002040040100)]⟩⟩,
  ⟨1894, ⟨.star (WeightedStarData.ticket 0x2041041041002041040080100), [.marked 0, .star (WeightedStarData.ticket 0x2041041041002041040080100), .star (WeightedStarData.ticket 0x1041041081080041000001100)]⟩⟩,
  ⟨1897, ⟨.star (WeightedStarData.ticket 0x40830410410440c3080042200), [.marked 0, .star (WeightedStarData.ticket 0x40830410410440c3080042200), .star (WeightedStarData.ticket 0x10c40850810851410c0042300), .star (WeightedStarData.ticket 0x2082042082042002040000180), .star (WeightedStarData.ticket 0x50c40810850411410c0082300), .star (WeightedStarData.ticket 0x1000001081001041040042100)]⟩⟩,
  ⟨1910, ⟨.marked 9, [.marked 9, .marked 11, .star (WeightedStarData.ticket 0x1042083000082081043001180), .star (WeightedStarData.ticket 0x1001081002002040041041100), .star (WeightedStarData.ticket 0x1041041041001041041040100)]⟩⟩,
  ⟨1940, ⟨.star (WeightedStarData.ticket 0x2081041040002042040040100), [.marked 0, .star (WeightedStarData.ticket 0x2081041040002042040040100), .star (WeightedStarData.ticket 0x2001041042000042040040100)]⟩⟩,
  ⟨1946, ⟨.marked 11, [.marked 11, .marked 0, .star (WeightedStarData.ticket 0x1081001000042040042041100)]⟩⟩,
  ⟨1950, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x2001041041041041041000100)]⟩⟩,
  ⟨1989, ⟨.marked 0, [.marked 0, .star (WeightedStarData.ticket 0x10810c20430c20c0083041200), .star (WeightedStarData.ticket 0x10830c20430420c0040042200), .star (WeightedStarData.ticket 0x1000042041001080040041100), .star (WeightedStarData.ticket 0x1042001041080040041100), .star (WeightedStarData.ticket 0x1041041002041000041001100), .star (WeightedStarData.ticket 0x1000042041001000042041100), .star (WeightedStarData.ticket 0x1042001041000042041100)]⟩⟩,
  ⟨2142, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2044042083044042042103280), .star (WeightedStarData.ticket 0x41001000041042041041100)]⟩⟩]

theorem rows1_checked : rows1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

end Levine.RankFourLocal
