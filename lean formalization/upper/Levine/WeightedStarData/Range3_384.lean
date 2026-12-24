import Levine.WeightedStarData.Range3_384Part00
import Levine.WeightedStarData.Range3_384Part01
import Levine.WeightedStarData.Range3_384Part02
import Levine.WeightedStarData.Range3_384Part03
import Levine.WeightedStarData.Range3_384Part04
import Levine.WeightedStarData.Range3_384Part05
import Levine.WeightedStarData.Range3_384Part06
import Levine.WeightedStarData.Range3_384Part07
import Levine.WeightedStarData.Range3_384Part08
import Levine.WeightedStarData.Range3_384Part09
import Levine.WeightedStarData.Range3_384Part10
import Levine.WeightedStarData.Range3_384Part11
import Levine.WeightedStarData.Range3_384Part12
import Levine.WeightedStarData.Range3_384Part13
import Levine.WeightedStarData.Range3_384Part14
import Levine.WeightedStarData.Range3_384Part15

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem segment3_384 : Holds (test 3) 384 576 := (join (join (join (join w3_384 w3_396) (join w3_408 w3_420)) (join (join w3_432 w3_444) (join w3_456 w3_468))) (join (join (join w3_480 w3_492) (join w3_504 w3_516)) (join (join w3_528 w3_540) (join w3_552 w3_564))))

theorem segment3_576 : Holds (test 3) 576 768 := (join (join (join (join w3_576 w3_588) (join w3_600 w3_612)) (join (join w3_624 w3_636) (join w3_648 w3_660))) (join (join (join w3_672 w3_684) (join w3_696 w3_708)) (join (join w3_720 w3_732) (join w3_744 w3_756))))

theorem segment3_768 : Holds (test 3) 768 960 := (join (join (join (join w3_768 w3_780) (join w3_792 w3_804)) (join (join w3_816 w3_828) (join w3_840 w3_852))) (join (join (join w3_864 w3_876) (join w3_888 w3_900)) (join (join w3_912 w3_924) (join w3_936 w3_948))))

theorem segment3_960 : Holds (test 3) 960 1152 := (join (join (join (join w3_960 w3_972) (join w3_984 w3_996)) (join (join w3_1008 w3_1020) (join w3_1032 w3_1044))) (join (join (join w3_1056 w3_1068) (join w3_1080 w3_1092)) (join (join w3_1104 w3_1116) (join w3_1128 w3_1140))))

end Levine.WeightedStarTests
