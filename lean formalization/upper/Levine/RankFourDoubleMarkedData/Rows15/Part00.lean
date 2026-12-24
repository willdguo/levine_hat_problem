import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1469 : Holds accept 1469 1507 := @tile accept 1469 38 (by kernel_check_true)
private theorem p1507 : Holds accept 1507 1532 := @tile accept 1507 25 (by kernel_check_true)
private theorem p1532 : Holds accept 1532 1623 := @tile accept 1532 91 (by kernel_check_true)

theorem rows15Shard0 : Holds accept 1469 1623 :=
  (join p1469 (join p1507 p1532))

end Levine.RankFourDoubleMarked
