import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile51200 : Holds moveTest 51200 51232 :=
  @tile moveTest 51200 32 (by kernel_check_true)

private theorem tile51232 : Holds moveTest 51232 51264 :=
  @tile moveTest 51232 32 (by kernel_check_true)

private theorem tile51264 : Holds moveTest 51264 51296 :=
  @tile moveTest 51264 32 (by kernel_check_true)

private theorem tile51296 : Holds moveTest 51296 51328 :=
  @tile moveTest 51296 32 (by kernel_check_true)

private theorem tile51328 : Holds moveTest 51328 51360 :=
  @tile moveTest 51328 32 (by kernel_check_true)

private theorem tile51360 : Holds moveTest 51360 51392 :=
  @tile moveTest 51360 32 (by kernel_check_true)

private theorem tile51392 : Holds moveTest 51392 51424 :=
  @tile moveTest 51392 32 (by kernel_check_true)

private theorem tile51424 : Holds moveTest 51424 51456 :=
  @tile moveTest 51424 32 (by kernel_check_true)

private theorem tile51456 : Holds moveTest 51456 51488 :=
  @tile moveTest 51456 32 (by kernel_check_true)

private theorem tile51488 : Holds moveTest 51488 51520 :=
  @tile moveTest 51488 32 (by kernel_check_true)

private theorem tile51520 : Holds moveTest 51520 51552 :=
  @tile moveTest 51520 32 (by kernel_check_true)

private theorem tile51552 : Holds moveTest 51552 51584 :=
  @tile moveTest 51552 32 (by kernel_check_true)

private theorem tile51584 : Holds moveTest 51584 51616 :=
  @tile moveTest 51584 32 (by kernel_check_true)

private theorem tile51616 : Holds moveTest 51616 51648 :=
  @tile moveTest 51616 32 (by kernel_check_true)

private theorem tile51648 : Holds moveTest 51648 51680 :=
  @tile moveTest 51648 32 (by kernel_check_true)

private theorem tile51680 : Holds moveTest 51680 51712 :=
  @tile moveTest 51680 32 (by kernel_check_true)

private theorem tile51712 : Holds moveTest 51712 51744 :=
  @tile moveTest 51712 32 (by kernel_check_true)

private theorem tile51744 : Holds moveTest 51744 51776 :=
  @tile moveTest 51744 32 (by kernel_check_true)

private theorem tile51776 : Holds moveTest 51776 51808 :=
  @tile moveTest 51776 32 (by kernel_check_true)

private theorem tile51808 : Holds moveTest 51808 51840 :=
  @tile moveTest 51808 32 (by kernel_check_true)

private theorem tile51840 : Holds moveTest 51840 51872 :=
  @tile moveTest 51840 32 (by kernel_check_true)

private theorem tile51872 : Holds moveTest 51872 51904 :=
  @tile moveTest 51872 32 (by kernel_check_true)

private theorem tile51904 : Holds moveTest 51904 51936 :=
  @tile moveTest 51904 32 (by kernel_check_true)

private theorem tile51936 : Holds moveTest 51936 51968 :=
  @tile moveTest 51936 32 (by kernel_check_true)

private theorem tile51968 : Holds moveTest 51968 52000 :=
  @tile moveTest 51968 32 (by kernel_check_true)

private theorem tile52000 : Holds moveTest 52000 52032 :=
  @tile moveTest 52000 32 (by kernel_check_true)

private theorem tile52032 : Holds moveTest 52032 52064 :=
  @tile moveTest 52032 32 (by kernel_check_true)

private theorem tile52064 : Holds moveTest 52064 52096 :=
  @tile moveTest 52064 32 (by kernel_check_true)

private theorem tile52096 : Holds moveTest 52096 52128 :=
  @tile moveTest 52096 32 (by kernel_check_true)

private theorem tile52128 : Holds moveTest 52128 52160 :=
  @tile moveTest 52128 32 (by kernel_check_true)

private theorem tile52160 : Holds moveTest 52160 52192 :=
  @tile moveTest 52160 32 (by kernel_check_true)

private theorem tile52192 : Holds moveTest 52192 52224 :=
  @tile moveTest 52192 32 (by kernel_check_true)

private theorem tile52224 : Holds moveTest 52224 52256 :=
  @tile moveTest 52224 32 (by kernel_check_true)

private theorem tile52256 : Holds moveTest 52256 52288 :=
  @tile moveTest 52256 32 (by kernel_check_true)

private theorem tile52288 : Holds moveTest 52288 52320 :=
  @tile moveTest 52288 32 (by kernel_check_true)

private theorem tile52320 : Holds moveTest 52320 52352 :=
  @tile moveTest 52320 32 (by kernel_check_true)

private theorem tile52352 : Holds moveTest 52352 52384 :=
  @tile moveTest 52352 32 (by kernel_check_true)

private theorem tile52384 : Holds moveTest 52384 52416 :=
  @tile moveTest 52384 32 (by kernel_check_true)

private theorem tile52416 : Holds moveTest 52416 52448 :=
  @tile moveTest 52416 32 (by kernel_check_true)

private theorem tile52448 : Holds moveTest 52448 52480 :=
  @tile moveTest 52448 32 (by kernel_check_true)

private theorem tile52480 : Holds moveTest 52480 52512 :=
  @tile moveTest 52480 32 (by kernel_check_true)

private theorem tile52512 : Holds moveTest 52512 52544 :=
  @tile moveTest 52512 32 (by kernel_check_true)

private theorem tile52544 : Holds moveTest 52544 52576 :=
  @tile moveTest 52544 32 (by kernel_check_true)

private theorem tile52576 : Holds moveTest 52576 52608 :=
  @tile moveTest 52576 32 (by kernel_check_true)

private theorem tile52608 : Holds moveTest 52608 52640 :=
  @tile moveTest 52608 32 (by kernel_check_true)

private theorem tile52640 : Holds moveTest 52640 52672 :=
  @tile moveTest 52640 32 (by kernel_check_true)

private theorem tile52672 : Holds moveTest 52672 52704 :=
  @tile moveTest 52672 32 (by kernel_check_true)

private theorem tile52704 : Holds moveTest 52704 52736 :=
  @tile moveTest 52704 32 (by kernel_check_true)

private theorem tile52736 : Holds moveTest 52736 52768 :=
  @tile moveTest 52736 32 (by kernel_check_true)

private theorem tile52768 : Holds moveTest 52768 52800 :=
  @tile moveTest 52768 32 (by kernel_check_true)

private theorem tile52800 : Holds moveTest 52800 52832 :=
  @tile moveTest 52800 32 (by kernel_check_true)

private theorem tile52832 : Holds moveTest 52832 52864 :=
  @tile moveTest 52832 32 (by kernel_check_true)

private theorem tile52864 : Holds moveTest 52864 52896 :=
  @tile moveTest 52864 32 (by kernel_check_true)

private theorem tile52896 : Holds moveTest 52896 52928 :=
  @tile moveTest 52896 32 (by kernel_check_true)

private theorem tile52928 : Holds moveTest 52928 52960 :=
  @tile moveTest 52928 32 (by kernel_check_true)

private theorem tile52960 : Holds moveTest 52960 52992 :=
  @tile moveTest 52960 32 (by kernel_check_true)

private theorem tile52992 : Holds moveTest 52992 53024 :=
  @tile moveTest 52992 32 (by kernel_check_true)

private theorem tile53024 : Holds moveTest 53024 53056 :=
  @tile moveTest 53024 32 (by kernel_check_true)

private theorem tile53056 : Holds moveTest 53056 53088 :=
  @tile moveTest 53056 32 (by kernel_check_true)

private theorem tile53088 : Holds moveTest 53088 53120 :=
  @tile moveTest 53088 32 (by kernel_check_true)

private theorem tile53120 : Holds moveTest 53120 53152 :=
  @tile moveTest 53120 32 (by kernel_check_true)

private theorem tile53152 : Holds moveTest 53152 53184 :=
  @tile moveTest 53152 32 (by kernel_check_true)

private theorem tile53184 : Holds moveTest 53184 53216 :=
  @tile moveTest 53184 32 (by kernel_check_true)

private theorem tile53216 : Holds moveTest 53216 53248 :=
  @tile moveTest 53216 32 (by kernel_check_true)

theorem rows51200 : Holds moveTest 51200 53248 :=
  (join (join (join (join (join (join tile51200 tile51232) (join tile51264 tile51296)) (join (join tile51328 tile51360) (join tile51392 tile51424))) (join (join (join tile51456 tile51488) (join tile51520 tile51552)) (join (join tile51584 tile51616) (join tile51648 tile51680)))) (join (join (join (join tile51712 tile51744) (join tile51776 tile51808)) (join (join tile51840 tile51872) (join tile51904 tile51936))) (join (join (join tile51968 tile52000) (join tile52032 tile52064)) (join (join tile52096 tile52128) (join tile52160 tile52192))))) (join (join (join (join (join tile52224 tile52256) (join tile52288 tile52320)) (join (join tile52352 tile52384) (join tile52416 tile52448))) (join (join (join tile52480 tile52512) (join tile52544 tile52576)) (join (join tile52608 tile52640) (join tile52672 tile52704)))) (join (join (join (join tile52736 tile52768) (join tile52800 tile52832)) (join (join tile52864 tile52896) (join tile52928 tile52960))) (join (join (join tile52992 tile53024) (join tile53056 tile53088)) (join (join tile53120 tile53152) (join tile53184 tile53216))))))

end Levine.RankThreeLowData
