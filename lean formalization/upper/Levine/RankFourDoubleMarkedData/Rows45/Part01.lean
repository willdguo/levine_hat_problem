import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3490 : Holds accept 3490 3513 := @tile accept 3490 23 (by kernel_check_true)
private theorem p3513 : Holds accept 3513 3579 := @tile accept 3513 66 (by kernel_check_true)
private theorem p3579 : Holds accept 3579 3627 := @tile accept 3579 48 (by kernel_check_true)

theorem rows45Shard1 : Holds accept 3490 3627 :=
  (join p3490 (join p3513 p3579))

end Levine.RankFourDoubleMarked
