import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile6144 : Holds moveTest 6144 6176 :=
  @tile moveTest 6144 32 (by kernel_check_true)

private theorem tile6176 : Holds moveTest 6176 6208 :=
  @tile moveTest 6176 32 (by kernel_check_true)

private theorem tile6208 : Holds moveTest 6208 6240 :=
  @tile moveTest 6208 32 (by kernel_check_true)

private theorem tile6240 : Holds moveTest 6240 6272 :=
  @tile moveTest 6240 32 (by kernel_check_true)

private theorem tile6272 : Holds moveTest 6272 6304 :=
  @tile moveTest 6272 32 (by kernel_check_true)

private theorem tile6304 : Holds moveTest 6304 6336 :=
  @tile moveTest 6304 32 (by kernel_check_true)

private theorem tile6336 : Holds moveTest 6336 6368 :=
  @tile moveTest 6336 32 (by kernel_check_true)

private theorem tile6368 : Holds moveTest 6368 6400 :=
  @tile moveTest 6368 32 (by kernel_check_true)

private theorem tile6400 : Holds moveTest 6400 6432 :=
  @tile moveTest 6400 32 (by kernel_check_true)

private theorem tile6432 : Holds moveTest 6432 6464 :=
  @tile moveTest 6432 32 (by kernel_check_true)

private theorem tile6464 : Holds moveTest 6464 6496 :=
  @tile moveTest 6464 32 (by kernel_check_true)

private theorem tile6496 : Holds moveTest 6496 6528 :=
  @tile moveTest 6496 32 (by kernel_check_true)

private theorem tile6528 : Holds moveTest 6528 6560 :=
  @tile moveTest 6528 32 (by kernel_check_true)

private theorem tile6560 : Holds moveTest 6560 6592 :=
  @tile moveTest 6560 32 (by kernel_check_true)

private theorem tile6592 : Holds moveTest 6592 6624 :=
  @tile moveTest 6592 32 (by kernel_check_true)

private theorem tile6624 : Holds moveTest 6624 6656 :=
  @tile moveTest 6624 32 (by kernel_check_true)

private theorem tile6656 : Holds moveTest 6656 6688 :=
  @tile moveTest 6656 32 (by kernel_check_true)

private theorem tile6688 : Holds moveTest 6688 6720 :=
  @tile moveTest 6688 32 (by kernel_check_true)

private theorem tile6720 : Holds moveTest 6720 6752 :=
  @tile moveTest 6720 32 (by kernel_check_true)

private theorem tile6752 : Holds moveTest 6752 6784 :=
  @tile moveTest 6752 32 (by kernel_check_true)

private theorem tile6784 : Holds moveTest 6784 6816 :=
  @tile moveTest 6784 32 (by kernel_check_true)

private theorem tile6816 : Holds moveTest 6816 6848 :=
  @tile moveTest 6816 32 (by kernel_check_true)

private theorem tile6848 : Holds moveTest 6848 6880 :=
  @tile moveTest 6848 32 (by kernel_check_true)

private theorem tile6880 : Holds moveTest 6880 6912 :=
  @tile moveTest 6880 32 (by kernel_check_true)

private theorem tile6912 : Holds moveTest 6912 6944 :=
  @tile moveTest 6912 32 (by kernel_check_true)

private theorem tile6944 : Holds moveTest 6944 6976 :=
  @tile moveTest 6944 32 (by kernel_check_true)

private theorem tile6976 : Holds moveTest 6976 7008 :=
  @tile moveTest 6976 32 (by kernel_check_true)

private theorem tile7008 : Holds moveTest 7008 7040 :=
  @tile moveTest 7008 32 (by kernel_check_true)

private theorem tile7040 : Holds moveTest 7040 7072 :=
  @tile moveTest 7040 32 (by kernel_check_true)

private theorem tile7072 : Holds moveTest 7072 7104 :=
  @tile moveTest 7072 32 (by kernel_check_true)

private theorem tile7104 : Holds moveTest 7104 7136 :=
  @tile moveTest 7104 32 (by kernel_check_true)

private theorem tile7136 : Holds moveTest 7136 7168 :=
  @tile moveTest 7136 32 (by kernel_check_true)

private theorem tile7168 : Holds moveTest 7168 7200 :=
  @tile moveTest 7168 32 (by kernel_check_true)

private theorem tile7200 : Holds moveTest 7200 7232 :=
  @tile moveTest 7200 32 (by kernel_check_true)

private theorem tile7232 : Holds moveTest 7232 7264 :=
  @tile moveTest 7232 32 (by kernel_check_true)

private theorem tile7264 : Holds moveTest 7264 7296 :=
  @tile moveTest 7264 32 (by kernel_check_true)

private theorem tile7296 : Holds moveTest 7296 7328 :=
  @tile moveTest 7296 32 (by kernel_check_true)

private theorem tile7328 : Holds moveTest 7328 7360 :=
  @tile moveTest 7328 32 (by kernel_check_true)

private theorem tile7360 : Holds moveTest 7360 7392 :=
  @tile moveTest 7360 32 (by kernel_check_true)

private theorem tile7392 : Holds moveTest 7392 7424 :=
  @tile moveTest 7392 32 (by kernel_check_true)

private theorem tile7424 : Holds moveTest 7424 7456 :=
  @tile moveTest 7424 32 (by kernel_check_true)

private theorem tile7456 : Holds moveTest 7456 7488 :=
  @tile moveTest 7456 32 (by kernel_check_true)

private theorem tile7488 : Holds moveTest 7488 7520 :=
  @tile moveTest 7488 32 (by kernel_check_true)

private theorem tile7520 : Holds moveTest 7520 7552 :=
  @tile moveTest 7520 32 (by kernel_check_true)

private theorem tile7552 : Holds moveTest 7552 7584 :=
  @tile moveTest 7552 32 (by kernel_check_true)

private theorem tile7584 : Holds moveTest 7584 7616 :=
  @tile moveTest 7584 32 (by kernel_check_true)

private theorem tile7616 : Holds moveTest 7616 7648 :=
  @tile moveTest 7616 32 (by kernel_check_true)

private theorem tile7648 : Holds moveTest 7648 7680 :=
  @tile moveTest 7648 32 (by kernel_check_true)

private theorem tile7680 : Holds moveTest 7680 7712 :=
  @tile moveTest 7680 32 (by kernel_check_true)

private theorem tile7712 : Holds moveTest 7712 7744 :=
  @tile moveTest 7712 32 (by kernel_check_true)

private theorem tile7744 : Holds moveTest 7744 7776 :=
  @tile moveTest 7744 32 (by kernel_check_true)

private theorem tile7776 : Holds moveTest 7776 7808 :=
  @tile moveTest 7776 32 (by kernel_check_true)

private theorem tile7808 : Holds moveTest 7808 7840 :=
  @tile moveTest 7808 32 (by kernel_check_true)

private theorem tile7840 : Holds moveTest 7840 7872 :=
  @tile moveTest 7840 32 (by kernel_check_true)

private theorem tile7872 : Holds moveTest 7872 7904 :=
  @tile moveTest 7872 32 (by kernel_check_true)

private theorem tile7904 : Holds moveTest 7904 7936 :=
  @tile moveTest 7904 32 (by kernel_check_true)

private theorem tile7936 : Holds moveTest 7936 7968 :=
  @tile moveTest 7936 32 (by kernel_check_true)

private theorem tile7968 : Holds moveTest 7968 8000 :=
  @tile moveTest 7968 32 (by kernel_check_true)

private theorem tile8000 : Holds moveTest 8000 8032 :=
  @tile moveTest 8000 32 (by kernel_check_true)

private theorem tile8032 : Holds moveTest 8032 8064 :=
  @tile moveTest 8032 32 (by kernel_check_true)

private theorem tile8064 : Holds moveTest 8064 8096 :=
  @tile moveTest 8064 32 (by kernel_check_true)

private theorem tile8096 : Holds moveTest 8096 8128 :=
  @tile moveTest 8096 32 (by kernel_check_true)

private theorem tile8128 : Holds moveTest 8128 8160 :=
  @tile moveTest 8128 32 (by kernel_check_true)

private theorem tile8160 : Holds moveTest 8160 8192 :=
  @tile moveTest 8160 32 (by kernel_check_true)

theorem rows6144 : Holds moveTest 6144 8192 :=
  (join (join (join (join (join (join tile6144 tile6176) (join tile6208 tile6240)) (join (join tile6272 tile6304) (join tile6336 tile6368))) (join (join (join tile6400 tile6432) (join tile6464 tile6496)) (join (join tile6528 tile6560) (join tile6592 tile6624)))) (join (join (join (join tile6656 tile6688) (join tile6720 tile6752)) (join (join tile6784 tile6816) (join tile6848 tile6880))) (join (join (join tile6912 tile6944) (join tile6976 tile7008)) (join (join tile7040 tile7072) (join tile7104 tile7136))))) (join (join (join (join (join tile7168 tile7200) (join tile7232 tile7264)) (join (join tile7296 tile7328) (join tile7360 tile7392))) (join (join (join tile7424 tile7456) (join tile7488 tile7520)) (join (join tile7552 tile7584) (join tile7616 tile7648)))) (join (join (join (join tile7680 tile7712) (join tile7744 tile7776)) (join (join tile7808 tile7840) (join tile7872 tile7904))) (join (join (join tile7936 tile7968) (join tile8000 tile8032)) (join (join tile8064 tile8096) (join tile8128 tile8160))))))

end Levine.RankThreeLowData
