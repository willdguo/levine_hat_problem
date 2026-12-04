import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile34816 : Holds moveTest 34816 34848 :=
  @tile moveTest 34816 32 (by kernel_check_true)

private theorem tile34848 : Holds moveTest 34848 34880 :=
  @tile moveTest 34848 32 (by kernel_check_true)

private theorem tile34880 : Holds moveTest 34880 34912 :=
  @tile moveTest 34880 32 (by kernel_check_true)

private theorem tile34912 : Holds moveTest 34912 34944 :=
  @tile moveTest 34912 32 (by kernel_check_true)

private theorem tile34944 : Holds moveTest 34944 34976 :=
  @tile moveTest 34944 32 (by kernel_check_true)

private theorem tile34976 : Holds moveTest 34976 35008 :=
  @tile moveTest 34976 32 (by kernel_check_true)

private theorem tile35008 : Holds moveTest 35008 35040 :=
  @tile moveTest 35008 32 (by kernel_check_true)

private theorem tile35040 : Holds moveTest 35040 35072 :=
  @tile moveTest 35040 32 (by kernel_check_true)

private theorem tile35072 : Holds moveTest 35072 35104 :=
  @tile moveTest 35072 32 (by kernel_check_true)

private theorem tile35104 : Holds moveTest 35104 35136 :=
  @tile moveTest 35104 32 (by kernel_check_true)

private theorem tile35136 : Holds moveTest 35136 35168 :=
  @tile moveTest 35136 32 (by kernel_check_true)

private theorem tile35168 : Holds moveTest 35168 35200 :=
  @tile moveTest 35168 32 (by kernel_check_true)

private theorem tile35200 : Holds moveTest 35200 35232 :=
  @tile moveTest 35200 32 (by kernel_check_true)

private theorem tile35232 : Holds moveTest 35232 35264 :=
  @tile moveTest 35232 32 (by kernel_check_true)

private theorem tile35264 : Holds moveTest 35264 35296 :=
  @tile moveTest 35264 32 (by kernel_check_true)

private theorem tile35296 : Holds moveTest 35296 35328 :=
  @tile moveTest 35296 32 (by kernel_check_true)

private theorem tile35328 : Holds moveTest 35328 35360 :=
  @tile moveTest 35328 32 (by kernel_check_true)

private theorem tile35360 : Holds moveTest 35360 35392 :=
  @tile moveTest 35360 32 (by kernel_check_true)

private theorem tile35392 : Holds moveTest 35392 35424 :=
  @tile moveTest 35392 32 (by kernel_check_true)

private theorem tile35424 : Holds moveTest 35424 35456 :=
  @tile moveTest 35424 32 (by kernel_check_true)

private theorem tile35456 : Holds moveTest 35456 35488 :=
  @tile moveTest 35456 32 (by kernel_check_true)

private theorem tile35488 : Holds moveTest 35488 35520 :=
  @tile moveTest 35488 32 (by kernel_check_true)

private theorem tile35520 : Holds moveTest 35520 35552 :=
  @tile moveTest 35520 32 (by kernel_check_true)

private theorem tile35552 : Holds moveTest 35552 35584 :=
  @tile moveTest 35552 32 (by kernel_check_true)

private theorem tile35584 : Holds moveTest 35584 35616 :=
  @tile moveTest 35584 32 (by kernel_check_true)

private theorem tile35616 : Holds moveTest 35616 35648 :=
  @tile moveTest 35616 32 (by kernel_check_true)

private theorem tile35648 : Holds moveTest 35648 35680 :=
  @tile moveTest 35648 32 (by kernel_check_true)

private theorem tile35680 : Holds moveTest 35680 35712 :=
  @tile moveTest 35680 32 (by kernel_check_true)

private theorem tile35712 : Holds moveTest 35712 35744 :=
  @tile moveTest 35712 32 (by kernel_check_true)

private theorem tile35744 : Holds moveTest 35744 35776 :=
  @tile moveTest 35744 32 (by kernel_check_true)

private theorem tile35776 : Holds moveTest 35776 35808 :=
  @tile moveTest 35776 32 (by kernel_check_true)

private theorem tile35808 : Holds moveTest 35808 35840 :=
  @tile moveTest 35808 32 (by kernel_check_true)

private theorem tile35840 : Holds moveTest 35840 35872 :=
  @tile moveTest 35840 32 (by kernel_check_true)

private theorem tile35872 : Holds moveTest 35872 35904 :=
  @tile moveTest 35872 32 (by kernel_check_true)

private theorem tile35904 : Holds moveTest 35904 35936 :=
  @tile moveTest 35904 32 (by kernel_check_true)

private theorem tile35936 : Holds moveTest 35936 35968 :=
  @tile moveTest 35936 32 (by kernel_check_true)

private theorem tile35968 : Holds moveTest 35968 36000 :=
  @tile moveTest 35968 32 (by kernel_check_true)

private theorem tile36000 : Holds moveTest 36000 36032 :=
  @tile moveTest 36000 32 (by kernel_check_true)

private theorem tile36032 : Holds moveTest 36032 36064 :=
  @tile moveTest 36032 32 (by kernel_check_true)

private theorem tile36064 : Holds moveTest 36064 36096 :=
  @tile moveTest 36064 32 (by kernel_check_true)

private theorem tile36096 : Holds moveTest 36096 36128 :=
  @tile moveTest 36096 32 (by kernel_check_true)

private theorem tile36128 : Holds moveTest 36128 36160 :=
  @tile moveTest 36128 32 (by kernel_check_true)

private theorem tile36160 : Holds moveTest 36160 36192 :=
  @tile moveTest 36160 32 (by kernel_check_true)

private theorem tile36192 : Holds moveTest 36192 36224 :=
  @tile moveTest 36192 32 (by kernel_check_true)

private theorem tile36224 : Holds moveTest 36224 36256 :=
  @tile moveTest 36224 32 (by kernel_check_true)

private theorem tile36256 : Holds moveTest 36256 36288 :=
  @tile moveTest 36256 32 (by kernel_check_true)

private theorem tile36288 : Holds moveTest 36288 36320 :=
  @tile moveTest 36288 32 (by kernel_check_true)

private theorem tile36320 : Holds moveTest 36320 36352 :=
  @tile moveTest 36320 32 (by kernel_check_true)

private theorem tile36352 : Holds moveTest 36352 36384 :=
  @tile moveTest 36352 32 (by kernel_check_true)

private theorem tile36384 : Holds moveTest 36384 36416 :=
  @tile moveTest 36384 32 (by kernel_check_true)

private theorem tile36416 : Holds moveTest 36416 36448 :=
  @tile moveTest 36416 32 (by kernel_check_true)

private theorem tile36448 : Holds moveTest 36448 36480 :=
  @tile moveTest 36448 32 (by kernel_check_true)

private theorem tile36480 : Holds moveTest 36480 36512 :=
  @tile moveTest 36480 32 (by kernel_check_true)

private theorem tile36512 : Holds moveTest 36512 36544 :=
  @tile moveTest 36512 32 (by kernel_check_true)

private theorem tile36544 : Holds moveTest 36544 36576 :=
  @tile moveTest 36544 32 (by kernel_check_true)

private theorem tile36576 : Holds moveTest 36576 36608 :=
  @tile moveTest 36576 32 (by kernel_check_true)

private theorem tile36608 : Holds moveTest 36608 36640 :=
  @tile moveTest 36608 32 (by kernel_check_true)

private theorem tile36640 : Holds moveTest 36640 36672 :=
  @tile moveTest 36640 32 (by kernel_check_true)

private theorem tile36672 : Holds moveTest 36672 36704 :=
  @tile moveTest 36672 32 (by kernel_check_true)

private theorem tile36704 : Holds moveTest 36704 36736 :=
  @tile moveTest 36704 32 (by kernel_check_true)

private theorem tile36736 : Holds moveTest 36736 36768 :=
  @tile moveTest 36736 32 (by kernel_check_true)

private theorem tile36768 : Holds moveTest 36768 36800 :=
  @tile moveTest 36768 32 (by kernel_check_true)

private theorem tile36800 : Holds moveTest 36800 36832 :=
  @tile moveTest 36800 32 (by kernel_check_true)

private theorem tile36832 : Holds moveTest 36832 36864 :=
  @tile moveTest 36832 32 (by kernel_check_true)

theorem rows34816 : Holds moveTest 34816 36864 :=
  (join (join (join (join (join (join tile34816 tile34848) (join tile34880 tile34912)) (join (join tile34944 tile34976) (join tile35008 tile35040))) (join (join (join tile35072 tile35104) (join tile35136 tile35168)) (join (join tile35200 tile35232) (join tile35264 tile35296)))) (join (join (join (join tile35328 tile35360) (join tile35392 tile35424)) (join (join tile35456 tile35488) (join tile35520 tile35552))) (join (join (join tile35584 tile35616) (join tile35648 tile35680)) (join (join tile35712 tile35744) (join tile35776 tile35808))))) (join (join (join (join (join tile35840 tile35872) (join tile35904 tile35936)) (join (join tile35968 tile36000) (join tile36032 tile36064))) (join (join (join tile36096 tile36128) (join tile36160 tile36192)) (join (join tile36224 tile36256) (join tile36288 tile36320)))) (join (join (join (join tile36352 tile36384) (join tile36416 tile36448)) (join (join tile36480 tile36512) (join tile36544 tile36576))) (join (join (join tile36608 tile36640) (join tile36672 tile36704)) (join (join tile36736 tile36768) (join tile36800 tile36832))))))

end Levine.RankThreeLowData
