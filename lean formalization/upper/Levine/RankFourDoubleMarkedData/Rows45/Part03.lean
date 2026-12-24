import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p4096 : Holds accept 4096 4111 := @tile accept 4096 15 (by kernel_check_true)
private theorem p4111 : Holds accept 4111 4160 := @tile accept 4111 49 (by kernel_check_true)
private theorem p4160 : Holds accept 4160 4914 := @tile accept 4160 754 (by kernel_check_true)

theorem rows45Shard3 : Holds accept 4096 4914 :=
  (join p4096 (join p4111 p4160))

end Levine.RankFourDoubleMarked
