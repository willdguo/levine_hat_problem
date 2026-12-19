import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p5117 : Holds accept 5117 5188 := @tile accept 5117 71 (by kernel_check_true)
private theorem p5188 : Holds accept 5188 5396 := @tile accept 5188 208 (by kernel_check_true)
private theorem p5396 : Holds accept 5396 5650 := @tile accept 5396 254 (by kernel_check_true)
private theorem p5650 : Holds accept 5650 5689 := @tile accept 5650 39 (by kernel_check_true)
private theorem p5689 : Holds accept 5689 5952 := @tile accept 5689 263 (by kernel_check_true)

theorem rows60 : Holds accept 5117 5952 :=
  (join (join p5117 p5188) (join p5396 (join p5650 p5689)))

end Levine.RankFourDoubleMarked
