import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p0 : Holds accept 0 61 := @tile accept 0 61 (by kernel_check_true)
private theorem p61 : Holds accept 61 68 := @tile accept 61 7 (by kernel_check_true)
private theorem p68 : Holds accept 68 145 := @tile accept 68 77 (by kernel_check_true)
private theorem p145 : Holds accept 145 150 := @tile accept 145 5 (by kernel_check_true)
private theorem p150 : Holds accept 150 166 := @tile accept 150 16 (by kernel_check_true)
private theorem p166 : Holds accept 166 189 := @tile accept 166 23 (by kernel_check_true)
private theorem p189 : Holds accept 189 249 := @tile accept 189 60 (by kernel_check_true)
private theorem p249 : Holds accept 249 258 := @tile accept 249 9 (by kernel_check_true)
private theorem p258 : Holds accept 258 263 := @tile accept 258 5 (by kernel_check_true)
private theorem p263 : Holds accept 263 265 := @tile accept 263 2 (by kernel_check_true)
private theorem p265 : Holds accept 265 273 := @tile accept 265 8 (by kernel_check_true)
private theorem p273 : Holds accept 273 291 := @tile accept 273 18 (by kernel_check_true)
private theorem p291 : Holds accept 291 294 := @tile accept 291 3 (by kernel_check_true)
private theorem p294 : Holds accept 294 296 := @tile accept 294 2 (by kernel_check_true)
private theorem p296 : Holds accept 296 297 := @tile accept 296 1 (by kernel_check_true)

theorem rows0 : Holds accept 0 297 :=
  (join (join (join p0 (join p61 p68)) (join (join p145 p150) (join p166 p189))) (join (join (join p249 p258) (join p263 p265)) (join (join p273 p291) (join p294 p296))))

end Levine.RankFiveDoubleMarked
