import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2639 : Holds accept 2639 2668 := @tile accept 2639 29 (by kernel_check_true)
private theorem p2668 : Holds accept 2668 2708 := @tile accept 2668 40 (by kernel_check_true)
private theorem p2708 : Holds accept 2708 2754 := @tile accept 2708 46 (by kernel_check_true)

theorem rows30Shard1 : Holds accept 2639 2754 :=
  (join p2639 (join p2668 p2708))

end Levine.RankFourDoubleMarked
