import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2380 : Holds accept 2380 2384 := @tile accept 2380 4 (by kernel_check_true)
private theorem p2384 : Holds accept 2384 2477 := @tile accept 2384 93 (by kernel_check_true)
private theorem p2477 : Holds accept 2477 2503 := @tile accept 2477 26 (by kernel_check_true)

theorem rows15Shard4 : Holds accept 2380 2503 :=
  (join p2380 (join p2384 p2477))

end Levine.RankFourDoubleMarked
