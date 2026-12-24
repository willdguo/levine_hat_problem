import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3627 : Holds accept 3627 4076 := @tile accept 3627 449 (by kernel_check_true)
private theorem p4076 : Holds accept 4076 4079 := @tile accept 4076 3 (by kernel_check_true)
private theorem p4079 : Holds accept 4079 4096 := @tile accept 4079 17 (by kernel_check_true)

theorem rows45Shard2 : Holds accept 3627 4096 :=
  (join p3627 (join p4076 p4079))

end Levine.RankFourDoubleMarked
