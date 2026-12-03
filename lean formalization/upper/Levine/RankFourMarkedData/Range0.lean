import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p0 : Holds test 0 24 := @tile test 0 24 (by kernel_check_true)
private theorem p24 : Holds test 24 48 := @tile test 24 24 (by kernel_check_true)
private theorem p48 : Holds test 48 72 := @tile test 48 24 (by kernel_check_true)
private theorem p72 : Holds test 72 96 := @tile test 72 24 (by kernel_check_true)
private theorem p96 : Holds test 96 120 := @tile test 96 24 (by kernel_check_true)
private theorem p120 : Holds test 120 144 := @tile test 120 24 (by kernel_check_true)
private theorem p144 : Holds test 144 168 := @tile test 144 24 (by kernel_check_true)
private theorem p168 : Holds test 168 192 := @tile test 168 24 (by kernel_check_true)
private theorem p192 : Holds test 192 216 := @tile test 192 24 (by kernel_check_true)
private theorem p216 : Holds test 216 240 := @tile test 216 24 (by kernel_check_true)
private theorem p240 : Holds test 240 264 := @tile test 240 24 (by kernel_check_true)
private theorem p264 : Holds test 264 288 := @tile test 264 24 (by kernel_check_true)
private theorem p288 : Holds test 288 312 := @tile test 288 24 (by kernel_check_true)
private theorem p312 : Holds test 312 336 := @tile test 312 24 (by kernel_check_true)
private theorem p336 : Holds test 336 360 := @tile test 336 24 (by kernel_check_true)
private theorem p360 : Holds test 360 384 := @tile test 360 24 (by kernel_check_true)
private theorem p384 : Holds test 384 408 := @tile test 384 24 (by kernel_check_true)
private theorem p408 : Holds test 408 432 := @tile test 408 24 (by kernel_check_true)
private theorem p432 : Holds test 432 456 := @tile test 432 24 (by kernel_check_true)
private theorem p456 : Holds test 456 480 := @tile test 456 24 (by kernel_check_true)
private theorem p480 : Holds test 480 504 := @tile test 480 24 (by kernel_check_true)
private theorem p504 : Holds test 504 528 := @tile test 504 24 (by kernel_check_true)
private theorem p528 : Holds test 528 552 := @tile test 528 24 (by kernel_check_true)
private theorem p552 : Holds test 552 576 := @tile test 552 24 (by kernel_check_true)
private theorem p576 : Holds test 576 600 := @tile test 576 24 (by kernel_check_true)
private theorem p600 : Holds test 600 624 := @tile test 600 24 (by kernel_check_true)
private theorem p624 : Holds test 624 648 := @tile test 624 24 (by kernel_check_true)
private theorem p648 : Holds test 648 672 := @tile test 648 24 (by kernel_check_true)
private theorem p672 : Holds test 672 696 := @tile test 672 24 (by kernel_check_true)
private theorem p696 : Holds test 696 720 := @tile test 696 24 (by kernel_check_true)
private theorem p720 : Holds test 720 744 := @tile test 720 24 (by kernel_check_true)

theorem markedFrom0 : Holds test 0 744 :=
  (join (join (join (join p0 (join p24 p48)) (join (join p72 p96) (join p120 p144))) (join (join (join p168 p192) (join p216 p240)) (join (join p264 p288) (join p312 p336)))) (join (join (join (join p360 p384) (join p408 p432)) (join (join p456 p480) (join p504 p528))) (join (join (join p552 p576) (join p600 p624)) (join (join p648 p672) (join p696 p720)))))

end Levine.RankFourMarked
