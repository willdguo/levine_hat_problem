import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2869 : Holds accept 2869 2887 := @tile accept 2869 18 (by kernel_check_true)
private theorem p2887 : Holds accept 2887 2959 := @tile accept 2887 72 (by kernel_check_true)
private theorem p2959 : Holds accept 2959 3189 := @tile accept 2959 230 (by kernel_check_true)

theorem rows30Shard3 : Holds accept 2869 3189 :=
  (join p2869 (join p2887 p2959))

end Levine.RankFourDoubleMarked
