import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2754 : Holds accept 2754 2834 := @tile accept 2754 80 (by kernel_check_true)
private theorem p2834 : Holds accept 2834 2865 := @tile accept 2834 31 (by kernel_check_true)
private theorem p2865 : Holds accept 2865 2869 := @tile accept 2865 4 (by kernel_check_true)

theorem rows30Shard2 : Holds accept 2754 2869 :=
  (join p2754 (join p2834 p2865))

end Levine.RankFourDoubleMarked
