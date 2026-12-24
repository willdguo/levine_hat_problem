import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p919 : Holds accept 919 920 := @tile accept 919 1 (by kernel_check_true)
private theorem p920 : Holds accept 920 921 := @tile accept 920 1 (by kernel_check_true)
private theorem p921 : Holds accept 921 968 := @tile accept 921 47 (by kernel_check_true)

theorem rows0Shard2 : Holds accept 919 968 :=
  (join p919 (join p920 p921))

end Levine.RankFourDoubleMarked
