import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p968 : Holds accept 968 983 := @tile accept 968 15 (by kernel_check_true)
private theorem p983 : Holds accept 983 1024 := @tile accept 983 41 (by kernel_check_true)
private theorem p1024 : Holds accept 1024 1355 := @tile accept 1024 331 (by kernel_check_true)

theorem rows0Shard3 : Holds accept 968 1355 :=
  (join p968 (join p983 p1024))

end Levine.RankFourDoubleMarked
