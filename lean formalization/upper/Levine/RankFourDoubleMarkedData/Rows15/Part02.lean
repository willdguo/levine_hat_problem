import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1948 : Holds accept 1948 2054 := @tile accept 1948 106 (by kernel_check_true)
private theorem p2054 : Holds accept 2054 2061 := @tile accept 2054 7 (by kernel_check_true)
private theorem p2061 : Holds accept 2061 2063 := @tile accept 2061 2 (by kernel_check_true)

theorem rows15Shard2 : Holds accept 1948 2063 :=
  (join p1948 (join p2054 p2061))

end Levine.RankFourDoubleMarked
