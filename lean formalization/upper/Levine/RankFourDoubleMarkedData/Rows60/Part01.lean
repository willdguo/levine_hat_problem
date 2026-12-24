import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p5650 : Holds accept 5650 5689 := @tile accept 5650 39 (by kernel_check_true)
private theorem p5689 : Holds accept 5689 5952 := @tile accept 5689 263 (by kernel_check_true)

theorem rows60Shard1 : Holds accept 5650 5952 :=
  (join p5650 p5689)

end Levine.RankFourDoubleMarked
