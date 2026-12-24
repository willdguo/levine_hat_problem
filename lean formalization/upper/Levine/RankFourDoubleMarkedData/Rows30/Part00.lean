import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2503 : Holds accept 2503 2509 := @tile accept 2503 6 (by kernel_check_true)
private theorem p2509 : Holds accept 2509 2623 := @tile accept 2509 114 (by kernel_check_true)
private theorem p2623 : Holds accept 2623 2639 := @tile accept 2623 16 (by kernel_check_true)

theorem rows30Shard0 : Holds accept 2503 2639 :=
  (join p2503 (join p2509 p2623))

end Levine.RankFourDoubleMarked
