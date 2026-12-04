import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile75776 : Holds moveTest 75776 75808 :=
  @tile moveTest 75776 32 (by kernel_check_true)

private theorem tile75808 : Holds moveTest 75808 75840 :=
  @tile moveTest 75808 32 (by kernel_check_true)

private theorem tile75840 : Holds moveTest 75840 75872 :=
  @tile moveTest 75840 32 (by kernel_check_true)

private theorem tile75872 : Holds moveTest 75872 75904 :=
  @tile moveTest 75872 32 (by kernel_check_true)

private theorem tile75904 : Holds moveTest 75904 75936 :=
  @tile moveTest 75904 32 (by kernel_check_true)

private theorem tile75936 : Holds moveTest 75936 75968 :=
  @tile moveTest 75936 32 (by kernel_check_true)

private theorem tile75968 : Holds moveTest 75968 76000 :=
  @tile moveTest 75968 32 (by kernel_check_true)

private theorem tile76000 : Holds moveTest 76000 76032 :=
  @tile moveTest 76000 32 (by kernel_check_true)

private theorem tile76032 : Holds moveTest 76032 76064 :=
  @tile moveTest 76032 32 (by kernel_check_true)

private theorem tile76064 : Holds moveTest 76064 76096 :=
  @tile moveTest 76064 32 (by kernel_check_true)

private theorem tile76096 : Holds moveTest 76096 76128 :=
  @tile moveTest 76096 32 (by kernel_check_true)

private theorem tile76128 : Holds moveTest 76128 76160 :=
  @tile moveTest 76128 32 (by kernel_check_true)

private theorem tile76160 : Holds moveTest 76160 76192 :=
  @tile moveTest 76160 32 (by kernel_check_true)

private theorem tile76192 : Holds moveTest 76192 76224 :=
  @tile moveTest 76192 32 (by kernel_check_true)

private theorem tile76224 : Holds moveTest 76224 76256 :=
  @tile moveTest 76224 32 (by kernel_check_true)

private theorem tile76256 : Holds moveTest 76256 76288 :=
  @tile moveTest 76256 32 (by kernel_check_true)

private theorem tile76288 : Holds moveTest 76288 76320 :=
  @tile moveTest 76288 32 (by kernel_check_true)

private theorem tile76320 : Holds moveTest 76320 76352 :=
  @tile moveTest 76320 32 (by kernel_check_true)

private theorem tile76352 : Holds moveTest 76352 76384 :=
  @tile moveTest 76352 32 (by kernel_check_true)

private theorem tile76384 : Holds moveTest 76384 76416 :=
  @tile moveTest 76384 32 (by kernel_check_true)

private theorem tile76416 : Holds moveTest 76416 76448 :=
  @tile moveTest 76416 32 (by kernel_check_true)

private theorem tile76448 : Holds moveTest 76448 76480 :=
  @tile moveTest 76448 32 (by kernel_check_true)

private theorem tile76480 : Holds moveTest 76480 76512 :=
  @tile moveTest 76480 32 (by kernel_check_true)

private theorem tile76512 : Holds moveTest 76512 76544 :=
  @tile moveTest 76512 32 (by kernel_check_true)

private theorem tile76544 : Holds moveTest 76544 76576 :=
  @tile moveTest 76544 32 (by kernel_check_true)

private theorem tile76576 : Holds moveTest 76576 76608 :=
  @tile moveTest 76576 32 (by kernel_check_true)

private theorem tile76608 : Holds moveTest 76608 76640 :=
  @tile moveTest 76608 32 (by kernel_check_true)

private theorem tile76640 : Holds moveTest 76640 76672 :=
  @tile moveTest 76640 32 (by kernel_check_true)

private theorem tile76672 : Holds moveTest 76672 76704 :=
  @tile moveTest 76672 32 (by kernel_check_true)

private theorem tile76704 : Holds moveTest 76704 76736 :=
  @tile moveTest 76704 32 (by kernel_check_true)

private theorem tile76736 : Holds moveTest 76736 76768 :=
  @tile moveTest 76736 32 (by kernel_check_true)

private theorem tile76768 : Holds moveTest 76768 76800 :=
  @tile moveTest 76768 32 (by kernel_check_true)

private theorem tile76800 : Holds moveTest 76800 76832 :=
  @tile moveTest 76800 32 (by kernel_check_true)

private theorem tile76832 : Holds moveTest 76832 76864 :=
  @tile moveTest 76832 32 (by kernel_check_true)

private theorem tile76864 : Holds moveTest 76864 76896 :=
  @tile moveTest 76864 32 (by kernel_check_true)

private theorem tile76896 : Holds moveTest 76896 76928 :=
  @tile moveTest 76896 32 (by kernel_check_true)

private theorem tile76928 : Holds moveTest 76928 76960 :=
  @tile moveTest 76928 32 (by kernel_check_true)

private theorem tile76960 : Holds moveTest 76960 76992 :=
  @tile moveTest 76960 32 (by kernel_check_true)

private theorem tile76992 : Holds moveTest 76992 77024 :=
  @tile moveTest 76992 32 (by kernel_check_true)

private theorem tile77024 : Holds moveTest 77024 77056 :=
  @tile moveTest 77024 32 (by kernel_check_true)

private theorem tile77056 : Holds moveTest 77056 77088 :=
  @tile moveTest 77056 32 (by kernel_check_true)

private theorem tile77088 : Holds moveTest 77088 77120 :=
  @tile moveTest 77088 32 (by kernel_check_true)

private theorem tile77120 : Holds moveTest 77120 77152 :=
  @tile moveTest 77120 32 (by kernel_check_true)

private theorem tile77152 : Holds moveTest 77152 77184 :=
  @tile moveTest 77152 32 (by kernel_check_true)

private theorem tile77184 : Holds moveTest 77184 77216 :=
  @tile moveTest 77184 32 (by kernel_check_true)

private theorem tile77216 : Holds moveTest 77216 77248 :=
  @tile moveTest 77216 32 (by kernel_check_true)

private theorem tile77248 : Holds moveTest 77248 77280 :=
  @tile moveTest 77248 32 (by kernel_check_true)

private theorem tile77280 : Holds moveTest 77280 77312 :=
  @tile moveTest 77280 32 (by kernel_check_true)

private theorem tile77312 : Holds moveTest 77312 77344 :=
  @tile moveTest 77312 32 (by kernel_check_true)

private theorem tile77344 : Holds moveTest 77344 77376 :=
  @tile moveTest 77344 32 (by kernel_check_true)

private theorem tile77376 : Holds moveTest 77376 77408 :=
  @tile moveTest 77376 32 (by kernel_check_true)

private theorem tile77408 : Holds moveTest 77408 77440 :=
  @tile moveTest 77408 32 (by kernel_check_true)

private theorem tile77440 : Holds moveTest 77440 77472 :=
  @tile moveTest 77440 32 (by kernel_check_true)

private theorem tile77472 : Holds moveTest 77472 77504 :=
  @tile moveTest 77472 32 (by kernel_check_true)

private theorem tile77504 : Holds moveTest 77504 77536 :=
  @tile moveTest 77504 32 (by kernel_check_true)

private theorem tile77536 : Holds moveTest 77536 77568 :=
  @tile moveTest 77536 32 (by kernel_check_true)

private theorem tile77568 : Holds moveTest 77568 77600 :=
  @tile moveTest 77568 32 (by kernel_check_true)

private theorem tile77600 : Holds moveTest 77600 77632 :=
  @tile moveTest 77600 32 (by kernel_check_true)

private theorem tile77632 : Holds moveTest 77632 77664 :=
  @tile moveTest 77632 32 (by kernel_check_true)

private theorem tile77664 : Holds moveTest 77664 77696 :=
  @tile moveTest 77664 32 (by kernel_check_true)

private theorem tile77696 : Holds moveTest 77696 77728 :=
  @tile moveTest 77696 32 (by kernel_check_true)

private theorem tile77728 : Holds moveTest 77728 77760 :=
  @tile moveTest 77728 32 (by kernel_check_true)

private theorem tile77760 : Holds moveTest 77760 77792 :=
  @tile moveTest 77760 32 (by kernel_check_true)

private theorem tile77792 : Holds moveTest 77792 77824 :=
  @tile moveTest 77792 32 (by kernel_check_true)

theorem rows75776 : Holds moveTest 75776 77824 :=
  (join (join (join (join (join (join tile75776 tile75808) (join tile75840 tile75872)) (join (join tile75904 tile75936) (join tile75968 tile76000))) (join (join (join tile76032 tile76064) (join tile76096 tile76128)) (join (join tile76160 tile76192) (join tile76224 tile76256)))) (join (join (join (join tile76288 tile76320) (join tile76352 tile76384)) (join (join tile76416 tile76448) (join tile76480 tile76512))) (join (join (join tile76544 tile76576) (join tile76608 tile76640)) (join (join tile76672 tile76704) (join tile76736 tile76768))))) (join (join (join (join (join tile76800 tile76832) (join tile76864 tile76896)) (join (join tile76928 tile76960) (join tile76992 tile77024))) (join (join (join tile77056 tile77088) (join tile77120 tile77152)) (join (join tile77184 tile77216) (join tile77248 tile77280)))) (join (join (join (join tile77312 tile77344) (join tile77376 tile77408)) (join (join tile77440 tile77472) (join tile77504 tile77536))) (join (join (join tile77568 tile77600) (join tile77632 tile77664)) (join (join tile77696 tile77728) (join tile77760 tile77792))))))

end Levine.RankThreeLowData
