import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile55296 : Holds moveTest 55296 55328 :=
  @tile moveTest 55296 32 (by kernel_check_true)

private theorem tile55328 : Holds moveTest 55328 55360 :=
  @tile moveTest 55328 32 (by kernel_check_true)

private theorem tile55360 : Holds moveTest 55360 55392 :=
  @tile moveTest 55360 32 (by kernel_check_true)

private theorem tile55392 : Holds moveTest 55392 55424 :=
  @tile moveTest 55392 32 (by kernel_check_true)

private theorem tile55424 : Holds moveTest 55424 55456 :=
  @tile moveTest 55424 32 (by kernel_check_true)

private theorem tile55456 : Holds moveTest 55456 55488 :=
  @tile moveTest 55456 32 (by kernel_check_true)

private theorem tile55488 : Holds moveTest 55488 55520 :=
  @tile moveTest 55488 32 (by kernel_check_true)

private theorem tile55520 : Holds moveTest 55520 55552 :=
  @tile moveTest 55520 32 (by kernel_check_true)

private theorem tile55552 : Holds moveTest 55552 55584 :=
  @tile moveTest 55552 32 (by kernel_check_true)

private theorem tile55584 : Holds moveTest 55584 55616 :=
  @tile moveTest 55584 32 (by kernel_check_true)

private theorem tile55616 : Holds moveTest 55616 55648 :=
  @tile moveTest 55616 32 (by kernel_check_true)

private theorem tile55648 : Holds moveTest 55648 55680 :=
  @tile moveTest 55648 32 (by kernel_check_true)

private theorem tile55680 : Holds moveTest 55680 55712 :=
  @tile moveTest 55680 32 (by kernel_check_true)

private theorem tile55712 : Holds moveTest 55712 55744 :=
  @tile moveTest 55712 32 (by kernel_check_true)

private theorem tile55744 : Holds moveTest 55744 55776 :=
  @tile moveTest 55744 32 (by kernel_check_true)

private theorem tile55776 : Holds moveTest 55776 55808 :=
  @tile moveTest 55776 32 (by kernel_check_true)

private theorem tile55808 : Holds moveTest 55808 55840 :=
  @tile moveTest 55808 32 (by kernel_check_true)

private theorem tile55840 : Holds moveTest 55840 55872 :=
  @tile moveTest 55840 32 (by kernel_check_true)

private theorem tile55872 : Holds moveTest 55872 55904 :=
  @tile moveTest 55872 32 (by kernel_check_true)

private theorem tile55904 : Holds moveTest 55904 55936 :=
  @tile moveTest 55904 32 (by kernel_check_true)

private theorem tile55936 : Holds moveTest 55936 55968 :=
  @tile moveTest 55936 32 (by kernel_check_true)

private theorem tile55968 : Holds moveTest 55968 56000 :=
  @tile moveTest 55968 32 (by kernel_check_true)

private theorem tile56000 : Holds moveTest 56000 56032 :=
  @tile moveTest 56000 32 (by kernel_check_true)

private theorem tile56032 : Holds moveTest 56032 56064 :=
  @tile moveTest 56032 32 (by kernel_check_true)

private theorem tile56064 : Holds moveTest 56064 56096 :=
  @tile moveTest 56064 32 (by kernel_check_true)

private theorem tile56096 : Holds moveTest 56096 56128 :=
  @tile moveTest 56096 32 (by kernel_check_true)

private theorem tile56128 : Holds moveTest 56128 56160 :=
  @tile moveTest 56128 32 (by kernel_check_true)

private theorem tile56160 : Holds moveTest 56160 56192 :=
  @tile moveTest 56160 32 (by kernel_check_true)

private theorem tile56192 : Holds moveTest 56192 56224 :=
  @tile moveTest 56192 32 (by kernel_check_true)

private theorem tile56224 : Holds moveTest 56224 56256 :=
  @tile moveTest 56224 32 (by kernel_check_true)

private theorem tile56256 : Holds moveTest 56256 56288 :=
  @tile moveTest 56256 32 (by kernel_check_true)

private theorem tile56288 : Holds moveTest 56288 56320 :=
  @tile moveTest 56288 32 (by kernel_check_true)

private theorem tile56320 : Holds moveTest 56320 56352 :=
  @tile moveTest 56320 32 (by kernel_check_true)

private theorem tile56352 : Holds moveTest 56352 56384 :=
  @tile moveTest 56352 32 (by kernel_check_true)

private theorem tile56384 : Holds moveTest 56384 56416 :=
  @tile moveTest 56384 32 (by kernel_check_true)

private theorem tile56416 : Holds moveTest 56416 56448 :=
  @tile moveTest 56416 32 (by kernel_check_true)

private theorem tile56448 : Holds moveTest 56448 56480 :=
  @tile moveTest 56448 32 (by kernel_check_true)

private theorem tile56480 : Holds moveTest 56480 56512 :=
  @tile moveTest 56480 32 (by kernel_check_true)

private theorem tile56512 : Holds moveTest 56512 56544 :=
  @tile moveTest 56512 32 (by kernel_check_true)

private theorem tile56544 : Holds moveTest 56544 56576 :=
  @tile moveTest 56544 32 (by kernel_check_true)

private theorem tile56576 : Holds moveTest 56576 56608 :=
  @tile moveTest 56576 32 (by kernel_check_true)

private theorem tile56608 : Holds moveTest 56608 56640 :=
  @tile moveTest 56608 32 (by kernel_check_true)

private theorem tile56640 : Holds moveTest 56640 56672 :=
  @tile moveTest 56640 32 (by kernel_check_true)

private theorem tile56672 : Holds moveTest 56672 56704 :=
  @tile moveTest 56672 32 (by kernel_check_true)

private theorem tile56704 : Holds moveTest 56704 56736 :=
  @tile moveTest 56704 32 (by kernel_check_true)

private theorem tile56736 : Holds moveTest 56736 56768 :=
  @tile moveTest 56736 32 (by kernel_check_true)

private theorem tile56768 : Holds moveTest 56768 56800 :=
  @tile moveTest 56768 32 (by kernel_check_true)

private theorem tile56800 : Holds moveTest 56800 56832 :=
  @tile moveTest 56800 32 (by kernel_check_true)

private theorem tile56832 : Holds moveTest 56832 56864 :=
  @tile moveTest 56832 32 (by kernel_check_true)

private theorem tile56864 : Holds moveTest 56864 56896 :=
  @tile moveTest 56864 32 (by kernel_check_true)

private theorem tile56896 : Holds moveTest 56896 56928 :=
  @tile moveTest 56896 32 (by kernel_check_true)

private theorem tile56928 : Holds moveTest 56928 56960 :=
  @tile moveTest 56928 32 (by kernel_check_true)

private theorem tile56960 : Holds moveTest 56960 56992 :=
  @tile moveTest 56960 32 (by kernel_check_true)

private theorem tile56992 : Holds moveTest 56992 57024 :=
  @tile moveTest 56992 32 (by kernel_check_true)

private theorem tile57024 : Holds moveTest 57024 57056 :=
  @tile moveTest 57024 32 (by kernel_check_true)

private theorem tile57056 : Holds moveTest 57056 57088 :=
  @tile moveTest 57056 32 (by kernel_check_true)

private theorem tile57088 : Holds moveTest 57088 57120 :=
  @tile moveTest 57088 32 (by kernel_check_true)

private theorem tile57120 : Holds moveTest 57120 57152 :=
  @tile moveTest 57120 32 (by kernel_check_true)

private theorem tile57152 : Holds moveTest 57152 57184 :=
  @tile moveTest 57152 32 (by kernel_check_true)

private theorem tile57184 : Holds moveTest 57184 57216 :=
  @tile moveTest 57184 32 (by kernel_check_true)

private theorem tile57216 : Holds moveTest 57216 57248 :=
  @tile moveTest 57216 32 (by kernel_check_true)

private theorem tile57248 : Holds moveTest 57248 57280 :=
  @tile moveTest 57248 32 (by kernel_check_true)

private theorem tile57280 : Holds moveTest 57280 57312 :=
  @tile moveTest 57280 32 (by kernel_check_true)

private theorem tile57312 : Holds moveTest 57312 57344 :=
  @tile moveTest 57312 32 (by kernel_check_true)

theorem rows55296 : Holds moveTest 55296 57344 :=
  (join (join (join (join (join (join tile55296 tile55328) (join tile55360 tile55392)) (join (join tile55424 tile55456) (join tile55488 tile55520))) (join (join (join tile55552 tile55584) (join tile55616 tile55648)) (join (join tile55680 tile55712) (join tile55744 tile55776)))) (join (join (join (join tile55808 tile55840) (join tile55872 tile55904)) (join (join tile55936 tile55968) (join tile56000 tile56032))) (join (join (join tile56064 tile56096) (join tile56128 tile56160)) (join (join tile56192 tile56224) (join tile56256 tile56288))))) (join (join (join (join (join tile56320 tile56352) (join tile56384 tile56416)) (join (join tile56448 tile56480) (join tile56512 tile56544))) (join (join (join tile56576 tile56608) (join tile56640 tile56672)) (join (join tile56704 tile56736) (join tile56768 tile56800)))) (join (join (join (join tile56832 tile56864) (join tile56896 tile56928)) (join (join tile56960 tile56992) (join tile57024 tile57056))) (join (join (join tile57088 tile57120) (join tile57152 tile57184)) (join (join tile57216 tile57248) (join tile57280 tile57312))))))

end Levine.RankThreeLowData
