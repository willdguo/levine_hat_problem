import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p1355 : Holds accept 1355 1419 := @tile accept 1355 64 (by kernel_check_true)
private theorem p1419 : Holds accept 1419 1466 := @tile accept 1419 47 (by kernel_check_true)
private theorem p1466 : Holds accept 1466 1469 := @tile accept 1466 3 (by kernel_check_true)

theorem rows0Shard4 : Holds accept 1355 1469 :=
  (join p1355 (join p1419 p1466))

end Levine.RankFourDoubleMarked
