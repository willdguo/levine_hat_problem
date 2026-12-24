import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3189 : Holds accept 3189 3313 := @tile accept 3189 124 (by kernel_check_true)
private theorem p3313 : Holds accept 3313 3337 := @tile accept 3313 24 (by kernel_check_true)
private theorem p3337 : Holds accept 3337 3466 := @tile accept 3337 129 (by kernel_check_true)

theorem rows30Shard4 : Holds accept 3189 3466 :=
  (join p3189 (join p3313 p3337))

end Levine.RankFourDoubleMarked
