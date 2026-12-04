import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile26624 : Holds moveTest 26624 26656 :=
  @tile moveTest 26624 32 (by kernel_check_true)

private theorem tile26656 : Holds moveTest 26656 26688 :=
  @tile moveTest 26656 32 (by kernel_check_true)

private theorem tile26688 : Holds moveTest 26688 26720 :=
  @tile moveTest 26688 32 (by kernel_check_true)

private theorem tile26720 : Holds moveTest 26720 26752 :=
  @tile moveTest 26720 32 (by kernel_check_true)

private theorem tile26752 : Holds moveTest 26752 26784 :=
  @tile moveTest 26752 32 (by kernel_check_true)

private theorem tile26784 : Holds moveTest 26784 26816 :=
  @tile moveTest 26784 32 (by kernel_check_true)

private theorem tile26816 : Holds moveTest 26816 26848 :=
  @tile moveTest 26816 32 (by kernel_check_true)

private theorem tile26848 : Holds moveTest 26848 26880 :=
  @tile moveTest 26848 32 (by kernel_check_true)

private theorem tile26880 : Holds moveTest 26880 26912 :=
  @tile moveTest 26880 32 (by kernel_check_true)

private theorem tile26912 : Holds moveTest 26912 26944 :=
  @tile moveTest 26912 32 (by kernel_check_true)

private theorem tile26944 : Holds moveTest 26944 26976 :=
  @tile moveTest 26944 32 (by kernel_check_true)

private theorem tile26976 : Holds moveTest 26976 27008 :=
  @tile moveTest 26976 32 (by kernel_check_true)

private theorem tile27008 : Holds moveTest 27008 27040 :=
  @tile moveTest 27008 32 (by kernel_check_true)

private theorem tile27040 : Holds moveTest 27040 27072 :=
  @tile moveTest 27040 32 (by kernel_check_true)

private theorem tile27072 : Holds moveTest 27072 27104 :=
  @tile moveTest 27072 32 (by kernel_check_true)

private theorem tile27104 : Holds moveTest 27104 27136 :=
  @tile moveTest 27104 32 (by kernel_check_true)

private theorem tile27136 : Holds moveTest 27136 27168 :=
  @tile moveTest 27136 32 (by kernel_check_true)

private theorem tile27168 : Holds moveTest 27168 27200 :=
  @tile moveTest 27168 32 (by kernel_check_true)

private theorem tile27200 : Holds moveTest 27200 27232 :=
  @tile moveTest 27200 32 (by kernel_check_true)

private theorem tile27232 : Holds moveTest 27232 27264 :=
  @tile moveTest 27232 32 (by kernel_check_true)

private theorem tile27264 : Holds moveTest 27264 27296 :=
  @tile moveTest 27264 32 (by kernel_check_true)

private theorem tile27296 : Holds moveTest 27296 27328 :=
  @tile moveTest 27296 32 (by kernel_check_true)

private theorem tile27328 : Holds moveTest 27328 27360 :=
  @tile moveTest 27328 32 (by kernel_check_true)

private theorem tile27360 : Holds moveTest 27360 27392 :=
  @tile moveTest 27360 32 (by kernel_check_true)

private theorem tile27392 : Holds moveTest 27392 27424 :=
  @tile moveTest 27392 32 (by kernel_check_true)

private theorem tile27424 : Holds moveTest 27424 27456 :=
  @tile moveTest 27424 32 (by kernel_check_true)

private theorem tile27456 : Holds moveTest 27456 27488 :=
  @tile moveTest 27456 32 (by kernel_check_true)

private theorem tile27488 : Holds moveTest 27488 27520 :=
  @tile moveTest 27488 32 (by kernel_check_true)

private theorem tile27520 : Holds moveTest 27520 27552 :=
  @tile moveTest 27520 32 (by kernel_check_true)

private theorem tile27552 : Holds moveTest 27552 27584 :=
  @tile moveTest 27552 32 (by kernel_check_true)

private theorem tile27584 : Holds moveTest 27584 27616 :=
  @tile moveTest 27584 32 (by kernel_check_true)

private theorem tile27616 : Holds moveTest 27616 27648 :=
  @tile moveTest 27616 32 (by kernel_check_true)

private theorem tile27648 : Holds moveTest 27648 27680 :=
  @tile moveTest 27648 32 (by kernel_check_true)

private theorem tile27680 : Holds moveTest 27680 27712 :=
  @tile moveTest 27680 32 (by kernel_check_true)

private theorem tile27712 : Holds moveTest 27712 27744 :=
  @tile moveTest 27712 32 (by kernel_check_true)

private theorem tile27744 : Holds moveTest 27744 27776 :=
  @tile moveTest 27744 32 (by kernel_check_true)

private theorem tile27776 : Holds moveTest 27776 27808 :=
  @tile moveTest 27776 32 (by kernel_check_true)

private theorem tile27808 : Holds moveTest 27808 27840 :=
  @tile moveTest 27808 32 (by kernel_check_true)

private theorem tile27840 : Holds moveTest 27840 27872 :=
  @tile moveTest 27840 32 (by kernel_check_true)

private theorem tile27872 : Holds moveTest 27872 27904 :=
  @tile moveTest 27872 32 (by kernel_check_true)

private theorem tile27904 : Holds moveTest 27904 27936 :=
  @tile moveTest 27904 32 (by kernel_check_true)

private theorem tile27936 : Holds moveTest 27936 27968 :=
  @tile moveTest 27936 32 (by kernel_check_true)

private theorem tile27968 : Holds moveTest 27968 28000 :=
  @tile moveTest 27968 32 (by kernel_check_true)

private theorem tile28000 : Holds moveTest 28000 28032 :=
  @tile moveTest 28000 32 (by kernel_check_true)

private theorem tile28032 : Holds moveTest 28032 28064 :=
  @tile moveTest 28032 32 (by kernel_check_true)

private theorem tile28064 : Holds moveTest 28064 28096 :=
  @tile moveTest 28064 32 (by kernel_check_true)

private theorem tile28096 : Holds moveTest 28096 28128 :=
  @tile moveTest 28096 32 (by kernel_check_true)

private theorem tile28128 : Holds moveTest 28128 28160 :=
  @tile moveTest 28128 32 (by kernel_check_true)

private theorem tile28160 : Holds moveTest 28160 28192 :=
  @tile moveTest 28160 32 (by kernel_check_true)

private theorem tile28192 : Holds moveTest 28192 28224 :=
  @tile moveTest 28192 32 (by kernel_check_true)

private theorem tile28224 : Holds moveTest 28224 28256 :=
  @tile moveTest 28224 32 (by kernel_check_true)

private theorem tile28256 : Holds moveTest 28256 28288 :=
  @tile moveTest 28256 32 (by kernel_check_true)

private theorem tile28288 : Holds moveTest 28288 28320 :=
  @tile moveTest 28288 32 (by kernel_check_true)

private theorem tile28320 : Holds moveTest 28320 28352 :=
  @tile moveTest 28320 32 (by kernel_check_true)

private theorem tile28352 : Holds moveTest 28352 28384 :=
  @tile moveTest 28352 32 (by kernel_check_true)

private theorem tile28384 : Holds moveTest 28384 28416 :=
  @tile moveTest 28384 32 (by kernel_check_true)

private theorem tile28416 : Holds moveTest 28416 28448 :=
  @tile moveTest 28416 32 (by kernel_check_true)

private theorem tile28448 : Holds moveTest 28448 28480 :=
  @tile moveTest 28448 32 (by kernel_check_true)

private theorem tile28480 : Holds moveTest 28480 28512 :=
  @tile moveTest 28480 32 (by kernel_check_true)

private theorem tile28512 : Holds moveTest 28512 28544 :=
  @tile moveTest 28512 32 (by kernel_check_true)

private theorem tile28544 : Holds moveTest 28544 28576 :=
  @tile moveTest 28544 32 (by kernel_check_true)

private theorem tile28576 : Holds moveTest 28576 28608 :=
  @tile moveTest 28576 32 (by kernel_check_true)

private theorem tile28608 : Holds moveTest 28608 28640 :=
  @tile moveTest 28608 32 (by kernel_check_true)

private theorem tile28640 : Holds moveTest 28640 28672 :=
  @tile moveTest 28640 32 (by kernel_check_true)

theorem rows26624 : Holds moveTest 26624 28672 :=
  (join (join (join (join (join (join tile26624 tile26656) (join tile26688 tile26720)) (join (join tile26752 tile26784) (join tile26816 tile26848))) (join (join (join tile26880 tile26912) (join tile26944 tile26976)) (join (join tile27008 tile27040) (join tile27072 tile27104)))) (join (join (join (join tile27136 tile27168) (join tile27200 tile27232)) (join (join tile27264 tile27296) (join tile27328 tile27360))) (join (join (join tile27392 tile27424) (join tile27456 tile27488)) (join (join tile27520 tile27552) (join tile27584 tile27616))))) (join (join (join (join (join tile27648 tile27680) (join tile27712 tile27744)) (join (join tile27776 tile27808) (join tile27840 tile27872))) (join (join (join tile27904 tile27936) (join tile27968 tile28000)) (join (join tile28032 tile28064) (join tile28096 tile28128)))) (join (join (join (join tile28160 tile28192) (join tile28224 tile28256)) (join (join tile28288 tile28320) (join tile28352 tile28384))) (join (join (join tile28416 tile28448) (join tile28480 tile28512)) (join (join tile28544 tile28576) (join tile28608 tile28640))))))

end Levine.RankThreeLowData
