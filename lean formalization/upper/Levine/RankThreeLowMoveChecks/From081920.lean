import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile81920 : Holds moveTest 81920 81952 :=
  @tile moveTest 81920 32 (by kernel_check_true)

private theorem tile81952 : Holds moveTest 81952 81984 :=
  @tile moveTest 81952 32 (by kernel_check_true)

private theorem tile81984 : Holds moveTest 81984 82016 :=
  @tile moveTest 81984 32 (by kernel_check_true)

private theorem tile82016 : Holds moveTest 82016 82048 :=
  @tile moveTest 82016 32 (by kernel_check_true)

private theorem tile82048 : Holds moveTest 82048 82080 :=
  @tile moveTest 82048 32 (by kernel_check_true)

private theorem tile82080 : Holds moveTest 82080 82112 :=
  @tile moveTest 82080 32 (by kernel_check_true)

private theorem tile82112 : Holds moveTest 82112 82144 :=
  @tile moveTest 82112 32 (by kernel_check_true)

private theorem tile82144 : Holds moveTest 82144 82176 :=
  @tile moveTest 82144 32 (by kernel_check_true)

private theorem tile82176 : Holds moveTest 82176 82208 :=
  @tile moveTest 82176 32 (by kernel_check_true)

private theorem tile82208 : Holds moveTest 82208 82240 :=
  @tile moveTest 82208 32 (by kernel_check_true)

private theorem tile82240 : Holds moveTest 82240 82272 :=
  @tile moveTest 82240 32 (by kernel_check_true)

private theorem tile82272 : Holds moveTest 82272 82304 :=
  @tile moveTest 82272 32 (by kernel_check_true)

private theorem tile82304 : Holds moveTest 82304 82336 :=
  @tile moveTest 82304 32 (by kernel_check_true)

private theorem tile82336 : Holds moveTest 82336 82368 :=
  @tile moveTest 82336 32 (by kernel_check_true)

private theorem tile82368 : Holds moveTest 82368 82400 :=
  @tile moveTest 82368 32 (by kernel_check_true)

private theorem tile82400 : Holds moveTest 82400 82432 :=
  @tile moveTest 82400 32 (by kernel_check_true)

private theorem tile82432 : Holds moveTest 82432 82464 :=
  @tile moveTest 82432 32 (by kernel_check_true)

private theorem tile82464 : Holds moveTest 82464 82496 :=
  @tile moveTest 82464 32 (by kernel_check_true)

private theorem tile82496 : Holds moveTest 82496 82528 :=
  @tile moveTest 82496 32 (by kernel_check_true)

private theorem tile82528 : Holds moveTest 82528 82560 :=
  @tile moveTest 82528 32 (by kernel_check_true)

private theorem tile82560 : Holds moveTest 82560 82592 :=
  @tile moveTest 82560 32 (by kernel_check_true)

private theorem tile82592 : Holds moveTest 82592 82624 :=
  @tile moveTest 82592 32 (by kernel_check_true)

private theorem tile82624 : Holds moveTest 82624 82656 :=
  @tile moveTest 82624 32 (by kernel_check_true)

private theorem tile82656 : Holds moveTest 82656 82688 :=
  @tile moveTest 82656 32 (by kernel_check_true)

private theorem tile82688 : Holds moveTest 82688 82720 :=
  @tile moveTest 82688 32 (by kernel_check_true)

private theorem tile82720 : Holds moveTest 82720 82752 :=
  @tile moveTest 82720 32 (by kernel_check_true)

private theorem tile82752 : Holds moveTest 82752 82784 :=
  @tile moveTest 82752 32 (by kernel_check_true)

private theorem tile82784 : Holds moveTest 82784 82816 :=
  @tile moveTest 82784 32 (by kernel_check_true)

private theorem tile82816 : Holds moveTest 82816 82848 :=
  @tile moveTest 82816 32 (by kernel_check_true)

private theorem tile82848 : Holds moveTest 82848 82880 :=
  @tile moveTest 82848 32 (by kernel_check_true)

private theorem tile82880 : Holds moveTest 82880 82912 :=
  @tile moveTest 82880 32 (by kernel_check_true)

private theorem tile82912 : Holds moveTest 82912 82944 :=
  @tile moveTest 82912 32 (by kernel_check_true)

private theorem tile82944 : Holds moveTest 82944 82976 :=
  @tile moveTest 82944 32 (by kernel_check_true)

private theorem tile82976 : Holds moveTest 82976 83008 :=
  @tile moveTest 82976 32 (by kernel_check_true)

private theorem tile83008 : Holds moveTest 83008 83040 :=
  @tile moveTest 83008 32 (by kernel_check_true)

private theorem tile83040 : Holds moveTest 83040 83072 :=
  @tile moveTest 83040 32 (by kernel_check_true)

private theorem tile83072 : Holds moveTest 83072 83104 :=
  @tile moveTest 83072 32 (by kernel_check_true)

private theorem tile83104 : Holds moveTest 83104 83136 :=
  @tile moveTest 83104 32 (by kernel_check_true)

private theorem tile83136 : Holds moveTest 83136 83168 :=
  @tile moveTest 83136 32 (by kernel_check_true)

private theorem tile83168 : Holds moveTest 83168 83200 :=
  @tile moveTest 83168 32 (by kernel_check_true)

private theorem tile83200 : Holds moveTest 83200 83232 :=
  @tile moveTest 83200 32 (by kernel_check_true)

private theorem tile83232 : Holds moveTest 83232 83264 :=
  @tile moveTest 83232 32 (by kernel_check_true)

private theorem tile83264 : Holds moveTest 83264 83296 :=
  @tile moveTest 83264 32 (by kernel_check_true)

private theorem tile83296 : Holds moveTest 83296 83328 :=
  @tile moveTest 83296 32 (by kernel_check_true)

private theorem tile83328 : Holds moveTest 83328 83360 :=
  @tile moveTest 83328 32 (by kernel_check_true)

private theorem tile83360 : Holds moveTest 83360 83392 :=
  @tile moveTest 83360 32 (by kernel_check_true)

private theorem tile83392 : Holds moveTest 83392 83424 :=
  @tile moveTest 83392 32 (by kernel_check_true)

private theorem tile83424 : Holds moveTest 83424 83456 :=
  @tile moveTest 83424 32 (by kernel_check_true)

private theorem tile83456 : Holds moveTest 83456 83488 :=
  @tile moveTest 83456 32 (by kernel_check_true)

private theorem tile83488 : Holds moveTest 83488 83520 :=
  @tile moveTest 83488 32 (by kernel_check_true)

private theorem tile83520 : Holds moveTest 83520 83552 :=
  @tile moveTest 83520 32 (by kernel_check_true)

private theorem tile83552 : Holds moveTest 83552 83584 :=
  @tile moveTest 83552 32 (by kernel_check_true)

private theorem tile83584 : Holds moveTest 83584 83616 :=
  @tile moveTest 83584 32 (by kernel_check_true)

private theorem tile83616 : Holds moveTest 83616 83648 :=
  @tile moveTest 83616 32 (by kernel_check_true)

private theorem tile83648 : Holds moveTest 83648 83680 :=
  @tile moveTest 83648 32 (by kernel_check_true)

private theorem tile83680 : Holds moveTest 83680 83712 :=
  @tile moveTest 83680 32 (by kernel_check_true)

private theorem tile83712 : Holds moveTest 83712 83744 :=
  @tile moveTest 83712 32 (by kernel_check_true)

private theorem tile83744 : Holds moveTest 83744 83776 :=
  @tile moveTest 83744 32 (by kernel_check_true)

private theorem tile83776 : Holds moveTest 83776 83808 :=
  @tile moveTest 83776 32 (by kernel_check_true)

private theorem tile83808 : Holds moveTest 83808 83840 :=
  @tile moveTest 83808 32 (by kernel_check_true)

private theorem tile83840 : Holds moveTest 83840 83872 :=
  @tile moveTest 83840 32 (by kernel_check_true)

private theorem tile83872 : Holds moveTest 83872 83904 :=
  @tile moveTest 83872 32 (by kernel_check_true)

private theorem tile83904 : Holds moveTest 83904 83936 :=
  @tile moveTest 83904 32 (by kernel_check_true)

private theorem tile83936 : Holds moveTest 83936 83968 :=
  @tile moveTest 83936 32 (by kernel_check_true)

theorem rows81920 : Holds moveTest 81920 83968 :=
  (join (join (join (join (join (join tile81920 tile81952) (join tile81984 tile82016)) (join (join tile82048 tile82080) (join tile82112 tile82144))) (join (join (join tile82176 tile82208) (join tile82240 tile82272)) (join (join tile82304 tile82336) (join tile82368 tile82400)))) (join (join (join (join tile82432 tile82464) (join tile82496 tile82528)) (join (join tile82560 tile82592) (join tile82624 tile82656))) (join (join (join tile82688 tile82720) (join tile82752 tile82784)) (join (join tile82816 tile82848) (join tile82880 tile82912))))) (join (join (join (join (join tile82944 tile82976) (join tile83008 tile83040)) (join (join tile83072 tile83104) (join tile83136 tile83168))) (join (join (join tile83200 tile83232) (join tile83264 tile83296)) (join (join tile83328 tile83360) (join tile83392 tile83424)))) (join (join (join (join tile83456 tile83488) (join tile83520 tile83552)) (join (join tile83584 tile83616) (join tile83648 tile83680))) (join (join (join tile83712 tile83744) (join tile83776 tile83808)) (join (join tile83840 tile83872) (join tile83904 tile83936))))))

end Levine.RankThreeLowData
