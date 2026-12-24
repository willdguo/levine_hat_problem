import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1623 : Holds accept 1623 1747 := @tile accept 1623 124 (by kernel_check_true)
private theorem p1747 : Holds accept 1747 1845 := @tile accept 1747 98 (by kernel_check_true)
private theorem p1845 : Holds accept 1845 1948 := @tile accept 1845 103 (by kernel_check_true)

theorem rows15Shard1 : Holds accept 1623 1948 :=
  (join p1623 (join p1747 p1845))

end Levine.RankFourDoubleMarked
