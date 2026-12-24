import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p502 : Holds accept 502 805 := @tile accept 502 303 (by kernel_check_true)
private theorem p805 : Holds accept 805 882 := @tile accept 805 77 (by kernel_check_true)
private theorem p882 : Holds accept 882 919 := @tile accept 882 37 (by kernel_check_true)

theorem rows0Shard1 : Holds accept 502 919 :=
  (join p502 (join p805 p882))

end Levine.RankFourDoubleMarked
