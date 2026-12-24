import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2063 : Holds accept 2063 2310 := @tile accept 2063 247 (by kernel_check_true)
private theorem p2310 : Holds accept 2310 2379 := @tile accept 2310 69 (by kernel_check_true)
private theorem p2379 : Holds accept 2379 2380 := @tile accept 2379 1 (by kernel_check_true)

theorem rows15Shard3 : Holds accept 2063 2380 :=
  (join p2063 (join p2310 p2379))

end Levine.RankFourDoubleMarked
