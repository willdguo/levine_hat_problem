import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile10240 : Holds moveTest 10240 10272 :=
  @tile moveTest 10240 32 (by kernel_check_true)

private theorem tile10272 : Holds moveTest 10272 10304 :=
  @tile moveTest 10272 32 (by kernel_check_true)

private theorem tile10304 : Holds moveTest 10304 10336 :=
  @tile moveTest 10304 32 (by kernel_check_true)

private theorem tile10336 : Holds moveTest 10336 10368 :=
  @tile moveTest 10336 32 (by kernel_check_true)

private theorem tile10368 : Holds moveTest 10368 10400 :=
  @tile moveTest 10368 32 (by kernel_check_true)

private theorem tile10400 : Holds moveTest 10400 10432 :=
  @tile moveTest 10400 32 (by kernel_check_true)

private theorem tile10432 : Holds moveTest 10432 10464 :=
  @tile moveTest 10432 32 (by kernel_check_true)

private theorem tile10464 : Holds moveTest 10464 10496 :=
  @tile moveTest 10464 32 (by kernel_check_true)

private theorem tile10496 : Holds moveTest 10496 10528 :=
  @tile moveTest 10496 32 (by kernel_check_true)

private theorem tile10528 : Holds moveTest 10528 10560 :=
  @tile moveTest 10528 32 (by kernel_check_true)

private theorem tile10560 : Holds moveTest 10560 10592 :=
  @tile moveTest 10560 32 (by kernel_check_true)

private theorem tile10592 : Holds moveTest 10592 10624 :=
  @tile moveTest 10592 32 (by kernel_check_true)

private theorem tile10624 : Holds moveTest 10624 10656 :=
  @tile moveTest 10624 32 (by kernel_check_true)

private theorem tile10656 : Holds moveTest 10656 10688 :=
  @tile moveTest 10656 32 (by kernel_check_true)

private theorem tile10688 : Holds moveTest 10688 10720 :=
  @tile moveTest 10688 32 (by kernel_check_true)

private theorem tile10720 : Holds moveTest 10720 10752 :=
  @tile moveTest 10720 32 (by kernel_check_true)

private theorem tile10752 : Holds moveTest 10752 10784 :=
  @tile moveTest 10752 32 (by kernel_check_true)

private theorem tile10784 : Holds moveTest 10784 10816 :=
  @tile moveTest 10784 32 (by kernel_check_true)

private theorem tile10816 : Holds moveTest 10816 10848 :=
  @tile moveTest 10816 32 (by kernel_check_true)

private theorem tile10848 : Holds moveTest 10848 10880 :=
  @tile moveTest 10848 32 (by kernel_check_true)

private theorem tile10880 : Holds moveTest 10880 10912 :=
  @tile moveTest 10880 32 (by kernel_check_true)

private theorem tile10912 : Holds moveTest 10912 10944 :=
  @tile moveTest 10912 32 (by kernel_check_true)

private theorem tile10944 : Holds moveTest 10944 10976 :=
  @tile moveTest 10944 32 (by kernel_check_true)

private theorem tile10976 : Holds moveTest 10976 11008 :=
  @tile moveTest 10976 32 (by kernel_check_true)

private theorem tile11008 : Holds moveTest 11008 11040 :=
  @tile moveTest 11008 32 (by kernel_check_true)

private theorem tile11040 : Holds moveTest 11040 11072 :=
  @tile moveTest 11040 32 (by kernel_check_true)

private theorem tile11072 : Holds moveTest 11072 11104 :=
  @tile moveTest 11072 32 (by kernel_check_true)

private theorem tile11104 : Holds moveTest 11104 11136 :=
  @tile moveTest 11104 32 (by kernel_check_true)

private theorem tile11136 : Holds moveTest 11136 11168 :=
  @tile moveTest 11136 32 (by kernel_check_true)

private theorem tile11168 : Holds moveTest 11168 11200 :=
  @tile moveTest 11168 32 (by kernel_check_true)

private theorem tile11200 : Holds moveTest 11200 11232 :=
  @tile moveTest 11200 32 (by kernel_check_true)

private theorem tile11232 : Holds moveTest 11232 11264 :=
  @tile moveTest 11232 32 (by kernel_check_true)

private theorem tile11264 : Holds moveTest 11264 11296 :=
  @tile moveTest 11264 32 (by kernel_check_true)

private theorem tile11296 : Holds moveTest 11296 11328 :=
  @tile moveTest 11296 32 (by kernel_check_true)

private theorem tile11328 : Holds moveTest 11328 11360 :=
  @tile moveTest 11328 32 (by kernel_check_true)

private theorem tile11360 : Holds moveTest 11360 11392 :=
  @tile moveTest 11360 32 (by kernel_check_true)

private theorem tile11392 : Holds moveTest 11392 11424 :=
  @tile moveTest 11392 32 (by kernel_check_true)

private theorem tile11424 : Holds moveTest 11424 11456 :=
  @tile moveTest 11424 32 (by kernel_check_true)

private theorem tile11456 : Holds moveTest 11456 11488 :=
  @tile moveTest 11456 32 (by kernel_check_true)

private theorem tile11488 : Holds moveTest 11488 11520 :=
  @tile moveTest 11488 32 (by kernel_check_true)

private theorem tile11520 : Holds moveTest 11520 11552 :=
  @tile moveTest 11520 32 (by kernel_check_true)

private theorem tile11552 : Holds moveTest 11552 11584 :=
  @tile moveTest 11552 32 (by kernel_check_true)

private theorem tile11584 : Holds moveTest 11584 11616 :=
  @tile moveTest 11584 32 (by kernel_check_true)

private theorem tile11616 : Holds moveTest 11616 11648 :=
  @tile moveTest 11616 32 (by kernel_check_true)

private theorem tile11648 : Holds moveTest 11648 11680 :=
  @tile moveTest 11648 32 (by kernel_check_true)

private theorem tile11680 : Holds moveTest 11680 11712 :=
  @tile moveTest 11680 32 (by kernel_check_true)

private theorem tile11712 : Holds moveTest 11712 11744 :=
  @tile moveTest 11712 32 (by kernel_check_true)

private theorem tile11744 : Holds moveTest 11744 11776 :=
  @tile moveTest 11744 32 (by kernel_check_true)

private theorem tile11776 : Holds moveTest 11776 11808 :=
  @tile moveTest 11776 32 (by kernel_check_true)

private theorem tile11808 : Holds moveTest 11808 11840 :=
  @tile moveTest 11808 32 (by kernel_check_true)

private theorem tile11840 : Holds moveTest 11840 11872 :=
  @tile moveTest 11840 32 (by kernel_check_true)

private theorem tile11872 : Holds moveTest 11872 11904 :=
  @tile moveTest 11872 32 (by kernel_check_true)

private theorem tile11904 : Holds moveTest 11904 11936 :=
  @tile moveTest 11904 32 (by kernel_check_true)

private theorem tile11936 : Holds moveTest 11936 11968 :=
  @tile moveTest 11936 32 (by kernel_check_true)

private theorem tile11968 : Holds moveTest 11968 12000 :=
  @tile moveTest 11968 32 (by kernel_check_true)

private theorem tile12000 : Holds moveTest 12000 12032 :=
  @tile moveTest 12000 32 (by kernel_check_true)

private theorem tile12032 : Holds moveTest 12032 12064 :=
  @tile moveTest 12032 32 (by kernel_check_true)

private theorem tile12064 : Holds moveTest 12064 12096 :=
  @tile moveTest 12064 32 (by kernel_check_true)

private theorem tile12096 : Holds moveTest 12096 12128 :=
  @tile moveTest 12096 32 (by kernel_check_true)

private theorem tile12128 : Holds moveTest 12128 12160 :=
  @tile moveTest 12128 32 (by kernel_check_true)

private theorem tile12160 : Holds moveTest 12160 12192 :=
  @tile moveTest 12160 32 (by kernel_check_true)

private theorem tile12192 : Holds moveTest 12192 12224 :=
  @tile moveTest 12192 32 (by kernel_check_true)

private theorem tile12224 : Holds moveTest 12224 12256 :=
  @tile moveTest 12224 32 (by kernel_check_true)

private theorem tile12256 : Holds moveTest 12256 12288 :=
  @tile moveTest 12256 32 (by kernel_check_true)

theorem rows10240 : Holds moveTest 10240 12288 :=
  (join (join (join (join (join (join tile10240 tile10272) (join tile10304 tile10336)) (join (join tile10368 tile10400) (join tile10432 tile10464))) (join (join (join tile10496 tile10528) (join tile10560 tile10592)) (join (join tile10624 tile10656) (join tile10688 tile10720)))) (join (join (join (join tile10752 tile10784) (join tile10816 tile10848)) (join (join tile10880 tile10912) (join tile10944 tile10976))) (join (join (join tile11008 tile11040) (join tile11072 tile11104)) (join (join tile11136 tile11168) (join tile11200 tile11232))))) (join (join (join (join (join tile11264 tile11296) (join tile11328 tile11360)) (join (join tile11392 tile11424) (join tile11456 tile11488))) (join (join (join tile11520 tile11552) (join tile11584 tile11616)) (join (join tile11648 tile11680) (join tile11712 tile11744)))) (join (join (join (join tile11776 tile11808) (join tile11840 tile11872)) (join (join tile11904 tile11936) (join tile11968 tile12000))) (join (join (join tile12032 tile12064) (join tile12096 tile12128)) (join (join tile12160 tile12192) (join tile12224 tile12256))))))

end Levine.RankThreeLowData
