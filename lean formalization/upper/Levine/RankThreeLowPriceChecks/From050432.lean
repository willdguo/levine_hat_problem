import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile50432 : Holds test 50432 50436 :=
  @tile test 50432 4 (by kernel_check_true)

private theorem tile50436 : Holds test 50436 50440 :=
  @tile test 50436 4 (by kernel_check_true)

private theorem tile50440 : Holds test 50440 50444 :=
  @tile test 50440 4 (by kernel_check_true)

private theorem tile50444 : Holds test 50444 50448 :=
  @tile test 50444 4 (by kernel_check_true)

private theorem tile50448 : Holds test 50448 50452 :=
  @tile test 50448 4 (by kernel_check_true)

private theorem tile50452 : Holds test 50452 50456 :=
  @tile test 50452 4 (by kernel_check_true)

private theorem tile50456 : Holds test 50456 50460 :=
  @tile test 50456 4 (by kernel_check_true)

private theorem tile50460 : Holds test 50460 50464 :=
  @tile test 50460 4 (by kernel_check_true)

private theorem tile50464 : Holds test 50464 50468 :=
  @tile test 50464 4 (by kernel_check_true)

private theorem tile50468 : Holds test 50468 50472 :=
  @tile test 50468 4 (by kernel_check_true)

private theorem tile50472 : Holds test 50472 50476 :=
  @tile test 50472 4 (by kernel_check_true)

private theorem tile50476 : Holds test 50476 50480 :=
  @tile test 50476 4 (by kernel_check_true)

private theorem tile50480 : Holds test 50480 50484 :=
  @tile test 50480 4 (by kernel_check_true)

private theorem tile50484 : Holds test 50484 50488 :=
  @tile test 50484 4 (by kernel_check_true)

private theorem tile50488 : Holds test 50488 50489 :=
  @tile test 50488 1 (by kernel_check_true)

theorem rows50432 : Holds test 50432 50489 :=
  (join (join (join tile50432 (join tile50436 tile50440)) (join (join tile50444 tile50448) (join tile50452 tile50456))) (join (join (join tile50460 tile50464) (join tile50468 tile50472)) (join (join tile50476 tile50480) (join tile50484 tile50488))))

end Levine.RankThreeLowModel
