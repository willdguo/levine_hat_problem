import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile43008 : Holds moveTest 43008 43040 :=
  @tile moveTest 43008 32 (by kernel_check_true)

private theorem tile43040 : Holds moveTest 43040 43072 :=
  @tile moveTest 43040 32 (by kernel_check_true)

private theorem tile43072 : Holds moveTest 43072 43104 :=
  @tile moveTest 43072 32 (by kernel_check_true)

private theorem tile43104 : Holds moveTest 43104 43136 :=
  @tile moveTest 43104 32 (by kernel_check_true)

private theorem tile43136 : Holds moveTest 43136 43168 :=
  @tile moveTest 43136 32 (by kernel_check_true)

private theorem tile43168 : Holds moveTest 43168 43200 :=
  @tile moveTest 43168 32 (by kernel_check_true)

private theorem tile43200 : Holds moveTest 43200 43232 :=
  @tile moveTest 43200 32 (by kernel_check_true)

private theorem tile43232 : Holds moveTest 43232 43264 :=
  @tile moveTest 43232 32 (by kernel_check_true)

private theorem tile43264 : Holds moveTest 43264 43296 :=
  @tile moveTest 43264 32 (by kernel_check_true)

private theorem tile43296 : Holds moveTest 43296 43328 :=
  @tile moveTest 43296 32 (by kernel_check_true)

private theorem tile43328 : Holds moveTest 43328 43360 :=
  @tile moveTest 43328 32 (by kernel_check_true)

private theorem tile43360 : Holds moveTest 43360 43392 :=
  @tile moveTest 43360 32 (by kernel_check_true)

private theorem tile43392 : Holds moveTest 43392 43424 :=
  @tile moveTest 43392 32 (by kernel_check_true)

private theorem tile43424 : Holds moveTest 43424 43456 :=
  @tile moveTest 43424 32 (by kernel_check_true)

private theorem tile43456 : Holds moveTest 43456 43488 :=
  @tile moveTest 43456 32 (by kernel_check_true)

private theorem tile43488 : Holds moveTest 43488 43520 :=
  @tile moveTest 43488 32 (by kernel_check_true)

private theorem tile43520 : Holds moveTest 43520 43552 :=
  @tile moveTest 43520 32 (by kernel_check_true)

private theorem tile43552 : Holds moveTest 43552 43584 :=
  @tile moveTest 43552 32 (by kernel_check_true)

private theorem tile43584 : Holds moveTest 43584 43616 :=
  @tile moveTest 43584 32 (by kernel_check_true)

private theorem tile43616 : Holds moveTest 43616 43648 :=
  @tile moveTest 43616 32 (by kernel_check_true)

private theorem tile43648 : Holds moveTest 43648 43680 :=
  @tile moveTest 43648 32 (by kernel_check_true)

private theorem tile43680 : Holds moveTest 43680 43712 :=
  @tile moveTest 43680 32 (by kernel_check_true)

private theorem tile43712 : Holds moveTest 43712 43744 :=
  @tile moveTest 43712 32 (by kernel_check_true)

private theorem tile43744 : Holds moveTest 43744 43776 :=
  @tile moveTest 43744 32 (by kernel_check_true)

private theorem tile43776 : Holds moveTest 43776 43808 :=
  @tile moveTest 43776 32 (by kernel_check_true)

private theorem tile43808 : Holds moveTest 43808 43840 :=
  @tile moveTest 43808 32 (by kernel_check_true)

private theorem tile43840 : Holds moveTest 43840 43872 :=
  @tile moveTest 43840 32 (by kernel_check_true)

private theorem tile43872 : Holds moveTest 43872 43904 :=
  @tile moveTest 43872 32 (by kernel_check_true)

private theorem tile43904 : Holds moveTest 43904 43936 :=
  @tile moveTest 43904 32 (by kernel_check_true)

private theorem tile43936 : Holds moveTest 43936 43968 :=
  @tile moveTest 43936 32 (by kernel_check_true)

private theorem tile43968 : Holds moveTest 43968 44000 :=
  @tile moveTest 43968 32 (by kernel_check_true)

private theorem tile44000 : Holds moveTest 44000 44032 :=
  @tile moveTest 44000 32 (by kernel_check_true)

private theorem tile44032 : Holds moveTest 44032 44064 :=
  @tile moveTest 44032 32 (by kernel_check_true)

private theorem tile44064 : Holds moveTest 44064 44096 :=
  @tile moveTest 44064 32 (by kernel_check_true)

private theorem tile44096 : Holds moveTest 44096 44128 :=
  @tile moveTest 44096 32 (by kernel_check_true)

private theorem tile44128 : Holds moveTest 44128 44160 :=
  @tile moveTest 44128 32 (by kernel_check_true)

private theorem tile44160 : Holds moveTest 44160 44192 :=
  @tile moveTest 44160 32 (by kernel_check_true)

private theorem tile44192 : Holds moveTest 44192 44224 :=
  @tile moveTest 44192 32 (by kernel_check_true)

private theorem tile44224 : Holds moveTest 44224 44256 :=
  @tile moveTest 44224 32 (by kernel_check_true)

private theorem tile44256 : Holds moveTest 44256 44288 :=
  @tile moveTest 44256 32 (by kernel_check_true)

private theorem tile44288 : Holds moveTest 44288 44320 :=
  @tile moveTest 44288 32 (by kernel_check_true)

private theorem tile44320 : Holds moveTest 44320 44352 :=
  @tile moveTest 44320 32 (by kernel_check_true)

private theorem tile44352 : Holds moveTest 44352 44384 :=
  @tile moveTest 44352 32 (by kernel_check_true)

private theorem tile44384 : Holds moveTest 44384 44416 :=
  @tile moveTest 44384 32 (by kernel_check_true)

private theorem tile44416 : Holds moveTest 44416 44448 :=
  @tile moveTest 44416 32 (by kernel_check_true)

private theorem tile44448 : Holds moveTest 44448 44480 :=
  @tile moveTest 44448 32 (by kernel_check_true)

private theorem tile44480 : Holds moveTest 44480 44512 :=
  @tile moveTest 44480 32 (by kernel_check_true)

private theorem tile44512 : Holds moveTest 44512 44544 :=
  @tile moveTest 44512 32 (by kernel_check_true)

private theorem tile44544 : Holds moveTest 44544 44576 :=
  @tile moveTest 44544 32 (by kernel_check_true)

private theorem tile44576 : Holds moveTest 44576 44608 :=
  @tile moveTest 44576 32 (by kernel_check_true)

private theorem tile44608 : Holds moveTest 44608 44640 :=
  @tile moveTest 44608 32 (by kernel_check_true)

private theorem tile44640 : Holds moveTest 44640 44672 :=
  @tile moveTest 44640 32 (by kernel_check_true)

private theorem tile44672 : Holds moveTest 44672 44704 :=
  @tile moveTest 44672 32 (by kernel_check_true)

private theorem tile44704 : Holds moveTest 44704 44736 :=
  @tile moveTest 44704 32 (by kernel_check_true)

private theorem tile44736 : Holds moveTest 44736 44768 :=
  @tile moveTest 44736 32 (by kernel_check_true)

private theorem tile44768 : Holds moveTest 44768 44800 :=
  @tile moveTest 44768 32 (by kernel_check_true)

private theorem tile44800 : Holds moveTest 44800 44832 :=
  @tile moveTest 44800 32 (by kernel_check_true)

private theorem tile44832 : Holds moveTest 44832 44864 :=
  @tile moveTest 44832 32 (by kernel_check_true)

private theorem tile44864 : Holds moveTest 44864 44896 :=
  @tile moveTest 44864 32 (by kernel_check_true)

private theorem tile44896 : Holds moveTest 44896 44928 :=
  @tile moveTest 44896 32 (by kernel_check_true)

private theorem tile44928 : Holds moveTest 44928 44960 :=
  @tile moveTest 44928 32 (by kernel_check_true)

private theorem tile44960 : Holds moveTest 44960 44992 :=
  @tile moveTest 44960 32 (by kernel_check_true)

private theorem tile44992 : Holds moveTest 44992 45024 :=
  @tile moveTest 44992 32 (by kernel_check_true)

private theorem tile45024 : Holds moveTest 45024 45056 :=
  @tile moveTest 45024 32 (by kernel_check_true)

theorem rows43008 : Holds moveTest 43008 45056 :=
  (join (join (join (join (join (join tile43008 tile43040) (join tile43072 tile43104)) (join (join tile43136 tile43168) (join tile43200 tile43232))) (join (join (join tile43264 tile43296) (join tile43328 tile43360)) (join (join tile43392 tile43424) (join tile43456 tile43488)))) (join (join (join (join tile43520 tile43552) (join tile43584 tile43616)) (join (join tile43648 tile43680) (join tile43712 tile43744))) (join (join (join tile43776 tile43808) (join tile43840 tile43872)) (join (join tile43904 tile43936) (join tile43968 tile44000))))) (join (join (join (join (join tile44032 tile44064) (join tile44096 tile44128)) (join (join tile44160 tile44192) (join tile44224 tile44256))) (join (join (join tile44288 tile44320) (join tile44352 tile44384)) (join (join tile44416 tile44448) (join tile44480 tile44512)))) (join (join (join (join tile44544 tile44576) (join tile44608 tile44640)) (join (join tile44672 tile44704) (join tile44736 tile44768))) (join (join (join tile44800 tile44832) (join tile44864 tile44896)) (join (join tile44928 tile44960) (join tile44992 tile45024))))))

end Levine.RankThreeLowData
