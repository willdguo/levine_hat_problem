import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p4914 : Holds accept 4914 5024 := @tile accept 4914 110 (by kernel_check_true)
private theorem p5024 : Holds accept 5024 5091 := @tile accept 5024 67 (by kernel_check_true)
private theorem p5091 : Holds accept 5091 5117 := @tile accept 5091 26 (by kernel_check_true)

theorem rows45Shard4 : Holds accept 4914 5117 :=
  (join p4914 (join p5024 p5091))

end Levine.RankFourDoubleMarked
