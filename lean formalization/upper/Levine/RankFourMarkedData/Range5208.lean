import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p5208 : Holds test 5208 5232 := @tile test 5208 24 (by kernel_check_true)
private theorem p5232 : Holds test 5232 5256 := @tile test 5232 24 (by kernel_check_true)
private theorem p5256 : Holds test 5256 5280 := @tile test 5256 24 (by kernel_check_true)
private theorem p5280 : Holds test 5280 5304 := @tile test 5280 24 (by kernel_check_true)
private theorem p5304 : Holds test 5304 5328 := @tile test 5304 24 (by kernel_check_true)
private theorem p5328 : Holds test 5328 5352 := @tile test 5328 24 (by kernel_check_true)
private theorem p5352 : Holds test 5352 5376 := @tile test 5352 24 (by kernel_check_true)
private theorem p5376 : Holds test 5376 5400 := @tile test 5376 24 (by kernel_check_true)
private theorem p5400 : Holds test 5400 5424 := @tile test 5400 24 (by kernel_check_true)
private theorem p5424 : Holds test 5424 5448 := @tile test 5424 24 (by kernel_check_true)
private theorem p5448 : Holds test 5448 5472 := @tile test 5448 24 (by kernel_check_true)
private theorem p5472 : Holds test 5472 5496 := @tile test 5472 24 (by kernel_check_true)
private theorem p5496 : Holds test 5496 5520 := @tile test 5496 24 (by kernel_check_true)
private theorem p5520 : Holds test 5520 5544 := @tile test 5520 24 (by kernel_check_true)
private theorem p5544 : Holds test 5544 5568 := @tile test 5544 24 (by kernel_check_true)
private theorem p5568 : Holds test 5568 5592 := @tile test 5568 24 (by kernel_check_true)
private theorem p5592 : Holds test 5592 5616 := @tile test 5592 24 (by kernel_check_true)
private theorem p5616 : Holds test 5616 5640 := @tile test 5616 24 (by kernel_check_true)
private theorem p5640 : Holds test 5640 5664 := @tile test 5640 24 (by kernel_check_true)
private theorem p5664 : Holds test 5664 5688 := @tile test 5664 24 (by kernel_check_true)
private theorem p5688 : Holds test 5688 5712 := @tile test 5688 24 (by kernel_check_true)
private theorem p5712 : Holds test 5712 5736 := @tile test 5712 24 (by kernel_check_true)
private theorem p5736 : Holds test 5736 5760 := @tile test 5736 24 (by kernel_check_true)
private theorem p5760 : Holds test 5760 5784 := @tile test 5760 24 (by kernel_check_true)
private theorem p5784 : Holds test 5784 5808 := @tile test 5784 24 (by kernel_check_true)
private theorem p5808 : Holds test 5808 5832 := @tile test 5808 24 (by kernel_check_true)
private theorem p5832 : Holds test 5832 5856 := @tile test 5832 24 (by kernel_check_true)
private theorem p5856 : Holds test 5856 5880 := @tile test 5856 24 (by kernel_check_true)
private theorem p5880 : Holds test 5880 5904 := @tile test 5880 24 (by kernel_check_true)
private theorem p5904 : Holds test 5904 5928 := @tile test 5904 24 (by kernel_check_true)
private theorem p5928 : Holds test 5928 5952 := @tile test 5928 24 (by kernel_check_true)

theorem markedFrom5208 : Holds test 5208 5952 :=
  (join (join (join (join p5208 (join p5232 p5256)) (join (join p5280 p5304) (join p5328 p5352))) (join (join (join p5376 p5400) (join p5424 p5448)) (join (join p5472 p5496) (join p5520 p5544)))) (join (join (join (join p5568 p5592) (join p5616 p5640)) (join (join p5664 p5688) (join p5712 p5736))) (join (join (join p5760 p5784) (join p5808 p5832)) (join (join p5856 p5880) (join p5904 p5928)))))

end Levine.RankFourMarked
