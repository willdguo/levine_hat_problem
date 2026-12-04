import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile114688 : Holds moveTest 114688 114720 :=
  @tile moveTest 114688 32 (by kernel_check_true)

private theorem tile114720 : Holds moveTest 114720 114752 :=
  @tile moveTest 114720 32 (by kernel_check_true)

private theorem tile114752 : Holds moveTest 114752 114784 :=
  @tile moveTest 114752 32 (by kernel_check_true)

private theorem tile114784 : Holds moveTest 114784 114816 :=
  @tile moveTest 114784 32 (by kernel_check_true)

private theorem tile114816 : Holds moveTest 114816 114848 :=
  @tile moveTest 114816 32 (by kernel_check_true)

private theorem tile114848 : Holds moveTest 114848 114880 :=
  @tile moveTest 114848 32 (by kernel_check_true)

private theorem tile114880 : Holds moveTest 114880 114912 :=
  @tile moveTest 114880 32 (by kernel_check_true)

private theorem tile114912 : Holds moveTest 114912 114944 :=
  @tile moveTest 114912 32 (by kernel_check_true)

private theorem tile114944 : Holds moveTest 114944 114976 :=
  @tile moveTest 114944 32 (by kernel_check_true)

private theorem tile114976 : Holds moveTest 114976 115008 :=
  @tile moveTest 114976 32 (by kernel_check_true)

private theorem tile115008 : Holds moveTest 115008 115040 :=
  @tile moveTest 115008 32 (by kernel_check_true)

private theorem tile115040 : Holds moveTest 115040 115072 :=
  @tile moveTest 115040 32 (by kernel_check_true)

private theorem tile115072 : Holds moveTest 115072 115104 :=
  @tile moveTest 115072 32 (by kernel_check_true)

private theorem tile115104 : Holds moveTest 115104 115136 :=
  @tile moveTest 115104 32 (by kernel_check_true)

private theorem tile115136 : Holds moveTest 115136 115168 :=
  @tile moveTest 115136 32 (by kernel_check_true)

private theorem tile115168 : Holds moveTest 115168 115200 :=
  @tile moveTest 115168 32 (by kernel_check_true)

private theorem tile115200 : Holds moveTest 115200 115232 :=
  @tile moveTest 115200 32 (by kernel_check_true)

private theorem tile115232 : Holds moveTest 115232 115264 :=
  @tile moveTest 115232 32 (by kernel_check_true)

private theorem tile115264 : Holds moveTest 115264 115296 :=
  @tile moveTest 115264 32 (by kernel_check_true)

private theorem tile115296 : Holds moveTest 115296 115328 :=
  @tile moveTest 115296 32 (by kernel_check_true)

private theorem tile115328 : Holds moveTest 115328 115360 :=
  @tile moveTest 115328 32 (by kernel_check_true)

private theorem tile115360 : Holds moveTest 115360 115392 :=
  @tile moveTest 115360 32 (by kernel_check_true)

private theorem tile115392 : Holds moveTest 115392 115424 :=
  @tile moveTest 115392 32 (by kernel_check_true)

private theorem tile115424 : Holds moveTest 115424 115456 :=
  @tile moveTest 115424 32 (by kernel_check_true)

private theorem tile115456 : Holds moveTest 115456 115488 :=
  @tile moveTest 115456 32 (by kernel_check_true)

private theorem tile115488 : Holds moveTest 115488 115520 :=
  @tile moveTest 115488 32 (by kernel_check_true)

private theorem tile115520 : Holds moveTest 115520 115552 :=
  @tile moveTest 115520 32 (by kernel_check_true)

private theorem tile115552 : Holds moveTest 115552 115584 :=
  @tile moveTest 115552 32 (by kernel_check_true)

private theorem tile115584 : Holds moveTest 115584 115616 :=
  @tile moveTest 115584 32 (by kernel_check_true)

private theorem tile115616 : Holds moveTest 115616 115648 :=
  @tile moveTest 115616 32 (by kernel_check_true)

private theorem tile115648 : Holds moveTest 115648 115680 :=
  @tile moveTest 115648 32 (by kernel_check_true)

private theorem tile115680 : Holds moveTest 115680 115712 :=
  @tile moveTest 115680 32 (by kernel_check_true)

private theorem tile115712 : Holds moveTest 115712 115744 :=
  @tile moveTest 115712 32 (by kernel_check_true)

private theorem tile115744 : Holds moveTest 115744 115776 :=
  @tile moveTest 115744 32 (by kernel_check_true)

private theorem tile115776 : Holds moveTest 115776 115808 :=
  @tile moveTest 115776 32 (by kernel_check_true)

private theorem tile115808 : Holds moveTest 115808 115840 :=
  @tile moveTest 115808 32 (by kernel_check_true)

private theorem tile115840 : Holds moveTest 115840 115872 :=
  @tile moveTest 115840 32 (by kernel_check_true)

private theorem tile115872 : Holds moveTest 115872 115904 :=
  @tile moveTest 115872 32 (by kernel_check_true)

private theorem tile115904 : Holds moveTest 115904 115936 :=
  @tile moveTest 115904 32 (by kernel_check_true)

private theorem tile115936 : Holds moveTest 115936 115968 :=
  @tile moveTest 115936 32 (by kernel_check_true)

private theorem tile115968 : Holds moveTest 115968 116000 :=
  @tile moveTest 115968 32 (by kernel_check_true)

private theorem tile116000 : Holds moveTest 116000 116032 :=
  @tile moveTest 116000 32 (by kernel_check_true)

private theorem tile116032 : Holds moveTest 116032 116064 :=
  @tile moveTest 116032 32 (by kernel_check_true)

private theorem tile116064 : Holds moveTest 116064 116067 :=
  @tile moveTest 116064 3 (by kernel_check_true)

theorem rows114688 : Holds moveTest 114688 116067 :=
  (join (join (join (join (join tile114688 tile114720) (join tile114752 (join tile114784 tile114816))) (join (join tile114848 (join tile114880 tile114912)) (join tile114944 (join tile114976 tile115008)))) (join (join (join tile115040 tile115072) (join tile115104 (join tile115136 tile115168))) (join (join tile115200 (join tile115232 tile115264)) (join tile115296 (join tile115328 tile115360))))) (join (join (join (join tile115392 tile115424) (join tile115456 (join tile115488 tile115520))) (join (join tile115552 (join tile115584 tile115616)) (join tile115648 (join tile115680 tile115712)))) (join (join (join tile115744 tile115776) (join tile115808 (join tile115840 tile115872))) (join (join tile115904 (join tile115936 tile115968)) (join tile116000 (join tile116032 tile116064))))))

end Levine.RankThreeLowData
