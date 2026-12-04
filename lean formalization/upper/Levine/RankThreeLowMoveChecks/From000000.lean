import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile0 : Holds moveTest 0 32 :=
  @tile moveTest 0 32 (by kernel_check_true)

private theorem tile32 : Holds moveTest 32 64 :=
  @tile moveTest 32 32 (by kernel_check_true)

private theorem tile64 : Holds moveTest 64 96 :=
  @tile moveTest 64 32 (by kernel_check_true)

private theorem tile96 : Holds moveTest 96 128 :=
  @tile moveTest 96 32 (by kernel_check_true)

private theorem tile128 : Holds moveTest 128 160 :=
  @tile moveTest 128 32 (by kernel_check_true)

private theorem tile160 : Holds moveTest 160 192 :=
  @tile moveTest 160 32 (by kernel_check_true)

private theorem tile192 : Holds moveTest 192 224 :=
  @tile moveTest 192 32 (by kernel_check_true)

private theorem tile224 : Holds moveTest 224 256 :=
  @tile moveTest 224 32 (by kernel_check_true)

private theorem tile256 : Holds moveTest 256 288 :=
  @tile moveTest 256 32 (by kernel_check_true)

private theorem tile288 : Holds moveTest 288 320 :=
  @tile moveTest 288 32 (by kernel_check_true)

private theorem tile320 : Holds moveTest 320 352 :=
  @tile moveTest 320 32 (by kernel_check_true)

private theorem tile352 : Holds moveTest 352 384 :=
  @tile moveTest 352 32 (by kernel_check_true)

private theorem tile384 : Holds moveTest 384 416 :=
  @tile moveTest 384 32 (by kernel_check_true)

private theorem tile416 : Holds moveTest 416 448 :=
  @tile moveTest 416 32 (by kernel_check_true)

private theorem tile448 : Holds moveTest 448 480 :=
  @tile moveTest 448 32 (by kernel_check_true)

private theorem tile480 : Holds moveTest 480 512 :=
  @tile moveTest 480 32 (by kernel_check_true)

private theorem tile512 : Holds moveTest 512 544 :=
  @tile moveTest 512 32 (by kernel_check_true)

private theorem tile544 : Holds moveTest 544 576 :=
  @tile moveTest 544 32 (by kernel_check_true)

private theorem tile576 : Holds moveTest 576 608 :=
  @tile moveTest 576 32 (by kernel_check_true)

private theorem tile608 : Holds moveTest 608 640 :=
  @tile moveTest 608 32 (by kernel_check_true)

private theorem tile640 : Holds moveTest 640 672 :=
  @tile moveTest 640 32 (by kernel_check_true)

private theorem tile672 : Holds moveTest 672 704 :=
  @tile moveTest 672 32 (by kernel_check_true)

private theorem tile704 : Holds moveTest 704 736 :=
  @tile moveTest 704 32 (by kernel_check_true)

private theorem tile736 : Holds moveTest 736 768 :=
  @tile moveTest 736 32 (by kernel_check_true)

private theorem tile768 : Holds moveTest 768 800 :=
  @tile moveTest 768 32 (by kernel_check_true)

private theorem tile800 : Holds moveTest 800 832 :=
  @tile moveTest 800 32 (by kernel_check_true)

private theorem tile832 : Holds moveTest 832 864 :=
  @tile moveTest 832 32 (by kernel_check_true)

private theorem tile864 : Holds moveTest 864 896 :=
  @tile moveTest 864 32 (by kernel_check_true)

private theorem tile896 : Holds moveTest 896 928 :=
  @tile moveTest 896 32 (by kernel_check_true)

private theorem tile928 : Holds moveTest 928 960 :=
  @tile moveTest 928 32 (by kernel_check_true)

private theorem tile960 : Holds moveTest 960 992 :=
  @tile moveTest 960 32 (by kernel_check_true)

private theorem tile992 : Holds moveTest 992 1024 :=
  @tile moveTest 992 32 (by kernel_check_true)

private theorem tile1024 : Holds moveTest 1024 1056 :=
  @tile moveTest 1024 32 (by kernel_check_true)

private theorem tile1056 : Holds moveTest 1056 1088 :=
  @tile moveTest 1056 32 (by kernel_check_true)

private theorem tile1088 : Holds moveTest 1088 1120 :=
  @tile moveTest 1088 32 (by kernel_check_true)

private theorem tile1120 : Holds moveTest 1120 1152 :=
  @tile moveTest 1120 32 (by kernel_check_true)

private theorem tile1152 : Holds moveTest 1152 1184 :=
  @tile moveTest 1152 32 (by kernel_check_true)

private theorem tile1184 : Holds moveTest 1184 1216 :=
  @tile moveTest 1184 32 (by kernel_check_true)

private theorem tile1216 : Holds moveTest 1216 1248 :=
  @tile moveTest 1216 32 (by kernel_check_true)

private theorem tile1248 : Holds moveTest 1248 1280 :=
  @tile moveTest 1248 32 (by kernel_check_true)

private theorem tile1280 : Holds moveTest 1280 1312 :=
  @tile moveTest 1280 32 (by kernel_check_true)

private theorem tile1312 : Holds moveTest 1312 1344 :=
  @tile moveTest 1312 32 (by kernel_check_true)

private theorem tile1344 : Holds moveTest 1344 1376 :=
  @tile moveTest 1344 32 (by kernel_check_true)

private theorem tile1376 : Holds moveTest 1376 1408 :=
  @tile moveTest 1376 32 (by kernel_check_true)

private theorem tile1408 : Holds moveTest 1408 1440 :=
  @tile moveTest 1408 32 (by kernel_check_true)

private theorem tile1440 : Holds moveTest 1440 1472 :=
  @tile moveTest 1440 32 (by kernel_check_true)

private theorem tile1472 : Holds moveTest 1472 1504 :=
  @tile moveTest 1472 32 (by kernel_check_true)

private theorem tile1504 : Holds moveTest 1504 1536 :=
  @tile moveTest 1504 32 (by kernel_check_true)

private theorem tile1536 : Holds moveTest 1536 1568 :=
  @tile moveTest 1536 32 (by kernel_check_true)

private theorem tile1568 : Holds moveTest 1568 1600 :=
  @tile moveTest 1568 32 (by kernel_check_true)

private theorem tile1600 : Holds moveTest 1600 1632 :=
  @tile moveTest 1600 32 (by kernel_check_true)

private theorem tile1632 : Holds moveTest 1632 1664 :=
  @tile moveTest 1632 32 (by kernel_check_true)

private theorem tile1664 : Holds moveTest 1664 1696 :=
  @tile moveTest 1664 32 (by kernel_check_true)

private theorem tile1696 : Holds moveTest 1696 1728 :=
  @tile moveTest 1696 32 (by kernel_check_true)

private theorem tile1728 : Holds moveTest 1728 1760 :=
  @tile moveTest 1728 32 (by kernel_check_true)

private theorem tile1760 : Holds moveTest 1760 1792 :=
  @tile moveTest 1760 32 (by kernel_check_true)

private theorem tile1792 : Holds moveTest 1792 1824 :=
  @tile moveTest 1792 32 (by kernel_check_true)

private theorem tile1824 : Holds moveTest 1824 1856 :=
  @tile moveTest 1824 32 (by kernel_check_true)

private theorem tile1856 : Holds moveTest 1856 1888 :=
  @tile moveTest 1856 32 (by kernel_check_true)

private theorem tile1888 : Holds moveTest 1888 1920 :=
  @tile moveTest 1888 32 (by kernel_check_true)

private theorem tile1920 : Holds moveTest 1920 1952 :=
  @tile moveTest 1920 32 (by kernel_check_true)

private theorem tile1952 : Holds moveTest 1952 1984 :=
  @tile moveTest 1952 32 (by kernel_check_true)

private theorem tile1984 : Holds moveTest 1984 2016 :=
  @tile moveTest 1984 32 (by kernel_check_true)

private theorem tile2016 : Holds moveTest 2016 2048 :=
  @tile moveTest 2016 32 (by kernel_check_true)

theorem rows0 : Holds moveTest 0 2048 :=
  (join (join (join (join (join (join tile0 tile32) (join tile64 tile96)) (join (join tile128 tile160) (join tile192 tile224))) (join (join (join tile256 tile288) (join tile320 tile352)) (join (join tile384 tile416) (join tile448 tile480)))) (join (join (join (join tile512 tile544) (join tile576 tile608)) (join (join tile640 tile672) (join tile704 tile736))) (join (join (join tile768 tile800) (join tile832 tile864)) (join (join tile896 tile928) (join tile960 tile992))))) (join (join (join (join (join tile1024 tile1056) (join tile1088 tile1120)) (join (join tile1152 tile1184) (join tile1216 tile1248))) (join (join (join tile1280 tile1312) (join tile1344 tile1376)) (join (join tile1408 tile1440) (join tile1472 tile1504)))) (join (join (join (join tile1536 tile1568) (join tile1600 tile1632)) (join (join tile1664 tile1696) (join tile1728 tile1760))) (join (join (join tile1792 tile1824) (join tile1856 tile1888)) (join (join tile1920 tile1952) (join tile1984 tile2016))))))

end Levine.RankThreeLowData
