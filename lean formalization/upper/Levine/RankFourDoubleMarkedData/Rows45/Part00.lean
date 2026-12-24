import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3466 : Holds accept 3466 3468 := @tile accept 3466 2 (by kernel_check_true)
private theorem p3468 : Holds accept 3468 3488 := @tile accept 3468 20 (by kernel_check_true)
private theorem p3488 : Holds accept 3488 3490 := @tile accept 3488 2 (by kernel_check_true)

theorem rows45Shard0 : Holds accept 3466 3490 :=
  (join p3466 (join p3468 p3488))

end Levine.RankFourDoubleMarked
