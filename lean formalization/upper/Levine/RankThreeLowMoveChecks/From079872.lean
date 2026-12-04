import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile79872 : Holds moveTest 79872 79904 :=
  @tile moveTest 79872 32 (by kernel_check_true)

private theorem tile79904 : Holds moveTest 79904 79936 :=
  @tile moveTest 79904 32 (by kernel_check_true)

private theorem tile79936 : Holds moveTest 79936 79968 :=
  @tile moveTest 79936 32 (by kernel_check_true)

private theorem tile79968 : Holds moveTest 79968 80000 :=
  @tile moveTest 79968 32 (by kernel_check_true)

private theorem tile80000 : Holds moveTest 80000 80032 :=
  @tile moveTest 80000 32 (by kernel_check_true)

private theorem tile80032 : Holds moveTest 80032 80064 :=
  @tile moveTest 80032 32 (by kernel_check_true)

private theorem tile80064 : Holds moveTest 80064 80096 :=
  @tile moveTest 80064 32 (by kernel_check_true)

private theorem tile80096 : Holds moveTest 80096 80128 :=
  @tile moveTest 80096 32 (by kernel_check_true)

private theorem tile80128 : Holds moveTest 80128 80160 :=
  @tile moveTest 80128 32 (by kernel_check_true)

private theorem tile80160 : Holds moveTest 80160 80192 :=
  @tile moveTest 80160 32 (by kernel_check_true)

private theorem tile80192 : Holds moveTest 80192 80224 :=
  @tile moveTest 80192 32 (by kernel_check_true)

private theorem tile80224 : Holds moveTest 80224 80256 :=
  @tile moveTest 80224 32 (by kernel_check_true)

private theorem tile80256 : Holds moveTest 80256 80288 :=
  @tile moveTest 80256 32 (by kernel_check_true)

private theorem tile80288 : Holds moveTest 80288 80320 :=
  @tile moveTest 80288 32 (by kernel_check_true)

private theorem tile80320 : Holds moveTest 80320 80352 :=
  @tile moveTest 80320 32 (by kernel_check_true)

private theorem tile80352 : Holds moveTest 80352 80384 :=
  @tile moveTest 80352 32 (by kernel_check_true)

private theorem tile80384 : Holds moveTest 80384 80416 :=
  @tile moveTest 80384 32 (by kernel_check_true)

private theorem tile80416 : Holds moveTest 80416 80448 :=
  @tile moveTest 80416 32 (by kernel_check_true)

private theorem tile80448 : Holds moveTest 80448 80480 :=
  @tile moveTest 80448 32 (by kernel_check_true)

private theorem tile80480 : Holds moveTest 80480 80512 :=
  @tile moveTest 80480 32 (by kernel_check_true)

private theorem tile80512 : Holds moveTest 80512 80544 :=
  @tile moveTest 80512 32 (by kernel_check_true)

private theorem tile80544 : Holds moveTest 80544 80576 :=
  @tile moveTest 80544 32 (by kernel_check_true)

private theorem tile80576 : Holds moveTest 80576 80608 :=
  @tile moveTest 80576 32 (by kernel_check_true)

private theorem tile80608 : Holds moveTest 80608 80640 :=
  @tile moveTest 80608 32 (by kernel_check_true)

private theorem tile80640 : Holds moveTest 80640 80672 :=
  @tile moveTest 80640 32 (by kernel_check_true)

private theorem tile80672 : Holds moveTest 80672 80704 :=
  @tile moveTest 80672 32 (by kernel_check_true)

private theorem tile80704 : Holds moveTest 80704 80736 :=
  @tile moveTest 80704 32 (by kernel_check_true)

private theorem tile80736 : Holds moveTest 80736 80768 :=
  @tile moveTest 80736 32 (by kernel_check_true)

private theorem tile80768 : Holds moveTest 80768 80800 :=
  @tile moveTest 80768 32 (by kernel_check_true)

private theorem tile80800 : Holds moveTest 80800 80832 :=
  @tile moveTest 80800 32 (by kernel_check_true)

private theorem tile80832 : Holds moveTest 80832 80864 :=
  @tile moveTest 80832 32 (by kernel_check_true)

private theorem tile80864 : Holds moveTest 80864 80896 :=
  @tile moveTest 80864 32 (by kernel_check_true)

private theorem tile80896 : Holds moveTest 80896 80928 :=
  @tile moveTest 80896 32 (by kernel_check_true)

private theorem tile80928 : Holds moveTest 80928 80960 :=
  @tile moveTest 80928 32 (by kernel_check_true)

private theorem tile80960 : Holds moveTest 80960 80992 :=
  @tile moveTest 80960 32 (by kernel_check_true)

private theorem tile80992 : Holds moveTest 80992 81024 :=
  @tile moveTest 80992 32 (by kernel_check_true)

private theorem tile81024 : Holds moveTest 81024 81056 :=
  @tile moveTest 81024 32 (by kernel_check_true)

private theorem tile81056 : Holds moveTest 81056 81088 :=
  @tile moveTest 81056 32 (by kernel_check_true)

private theorem tile81088 : Holds moveTest 81088 81120 :=
  @tile moveTest 81088 32 (by kernel_check_true)

private theorem tile81120 : Holds moveTest 81120 81152 :=
  @tile moveTest 81120 32 (by kernel_check_true)

private theorem tile81152 : Holds moveTest 81152 81184 :=
  @tile moveTest 81152 32 (by kernel_check_true)

private theorem tile81184 : Holds moveTest 81184 81216 :=
  @tile moveTest 81184 32 (by kernel_check_true)

private theorem tile81216 : Holds moveTest 81216 81248 :=
  @tile moveTest 81216 32 (by kernel_check_true)

private theorem tile81248 : Holds moveTest 81248 81280 :=
  @tile moveTest 81248 32 (by kernel_check_true)

private theorem tile81280 : Holds moveTest 81280 81312 :=
  @tile moveTest 81280 32 (by kernel_check_true)

private theorem tile81312 : Holds moveTest 81312 81344 :=
  @tile moveTest 81312 32 (by kernel_check_true)

private theorem tile81344 : Holds moveTest 81344 81376 :=
  @tile moveTest 81344 32 (by kernel_check_true)

private theorem tile81376 : Holds moveTest 81376 81408 :=
  @tile moveTest 81376 32 (by kernel_check_true)

private theorem tile81408 : Holds moveTest 81408 81440 :=
  @tile moveTest 81408 32 (by kernel_check_true)

private theorem tile81440 : Holds moveTest 81440 81472 :=
  @tile moveTest 81440 32 (by kernel_check_true)

private theorem tile81472 : Holds moveTest 81472 81504 :=
  @tile moveTest 81472 32 (by kernel_check_true)

private theorem tile81504 : Holds moveTest 81504 81536 :=
  @tile moveTest 81504 32 (by kernel_check_true)

private theorem tile81536 : Holds moveTest 81536 81568 :=
  @tile moveTest 81536 32 (by kernel_check_true)

private theorem tile81568 : Holds moveTest 81568 81600 :=
  @tile moveTest 81568 32 (by kernel_check_true)

private theorem tile81600 : Holds moveTest 81600 81632 :=
  @tile moveTest 81600 32 (by kernel_check_true)

private theorem tile81632 : Holds moveTest 81632 81664 :=
  @tile moveTest 81632 32 (by kernel_check_true)

private theorem tile81664 : Holds moveTest 81664 81696 :=
  @tile moveTest 81664 32 (by kernel_check_true)

private theorem tile81696 : Holds moveTest 81696 81728 :=
  @tile moveTest 81696 32 (by kernel_check_true)

private theorem tile81728 : Holds moveTest 81728 81760 :=
  @tile moveTest 81728 32 (by kernel_check_true)

private theorem tile81760 : Holds moveTest 81760 81792 :=
  @tile moveTest 81760 32 (by kernel_check_true)

private theorem tile81792 : Holds moveTest 81792 81824 :=
  @tile moveTest 81792 32 (by kernel_check_true)

private theorem tile81824 : Holds moveTest 81824 81856 :=
  @tile moveTest 81824 32 (by kernel_check_true)

private theorem tile81856 : Holds moveTest 81856 81888 :=
  @tile moveTest 81856 32 (by kernel_check_true)

private theorem tile81888 : Holds moveTest 81888 81920 :=
  @tile moveTest 81888 32 (by kernel_check_true)

theorem rows79872 : Holds moveTest 79872 81920 :=
  (join (join (join (join (join (join tile79872 tile79904) (join tile79936 tile79968)) (join (join tile80000 tile80032) (join tile80064 tile80096))) (join (join (join tile80128 tile80160) (join tile80192 tile80224)) (join (join tile80256 tile80288) (join tile80320 tile80352)))) (join (join (join (join tile80384 tile80416) (join tile80448 tile80480)) (join (join tile80512 tile80544) (join tile80576 tile80608))) (join (join (join tile80640 tile80672) (join tile80704 tile80736)) (join (join tile80768 tile80800) (join tile80832 tile80864))))) (join (join (join (join (join tile80896 tile80928) (join tile80960 tile80992)) (join (join tile81024 tile81056) (join tile81088 tile81120))) (join (join (join tile81152 tile81184) (join tile81216 tile81248)) (join (join tile81280 tile81312) (join tile81344 tile81376)))) (join (join (join (join tile81408 tile81440) (join tile81472 tile81504)) (join (join tile81536 tile81568) (join tile81600 tile81632))) (join (join (join tile81664 tile81696) (join tile81728 tile81760)) (join (join tile81792 tile81824) (join tile81856 tile81888))))))

end Levine.RankThreeLowData
