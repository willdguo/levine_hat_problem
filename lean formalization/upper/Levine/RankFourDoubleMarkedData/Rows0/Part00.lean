import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p0 : Holds accept 0 298 := @tile accept 0 298 (by kernel_check_true)
private theorem p298 : Holds accept 298 489 := @tile accept 298 191 (by kernel_check_true)
private theorem p489 : Holds accept 489 502 := @tile accept 489 13 (by kernel_check_true)

theorem rows0Shard0 : Holds accept 0 502 :=
  (join p0 (join p298 p489))

end Levine.RankFourDoubleMarked
