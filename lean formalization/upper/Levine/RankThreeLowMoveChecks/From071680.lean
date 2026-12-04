import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile71680 : Holds moveTest 71680 71712 :=
  @tile moveTest 71680 32 (by kernel_check_true)

private theorem tile71712 : Holds moveTest 71712 71744 :=
  @tile moveTest 71712 32 (by kernel_check_true)

private theorem tile71744 : Holds moveTest 71744 71776 :=
  @tile moveTest 71744 32 (by kernel_check_true)

private theorem tile71776 : Holds moveTest 71776 71808 :=
  @tile moveTest 71776 32 (by kernel_check_true)

private theorem tile71808 : Holds moveTest 71808 71840 :=
  @tile moveTest 71808 32 (by kernel_check_true)

private theorem tile71840 : Holds moveTest 71840 71872 :=
  @tile moveTest 71840 32 (by kernel_check_true)

private theorem tile71872 : Holds moveTest 71872 71904 :=
  @tile moveTest 71872 32 (by kernel_check_true)

private theorem tile71904 : Holds moveTest 71904 71936 :=
  @tile moveTest 71904 32 (by kernel_check_true)

private theorem tile71936 : Holds moveTest 71936 71968 :=
  @tile moveTest 71936 32 (by kernel_check_true)

private theorem tile71968 : Holds moveTest 71968 72000 :=
  @tile moveTest 71968 32 (by kernel_check_true)

private theorem tile72000 : Holds moveTest 72000 72032 :=
  @tile moveTest 72000 32 (by kernel_check_true)

private theorem tile72032 : Holds moveTest 72032 72064 :=
  @tile moveTest 72032 32 (by kernel_check_true)

private theorem tile72064 : Holds moveTest 72064 72096 :=
  @tile moveTest 72064 32 (by kernel_check_true)

private theorem tile72096 : Holds moveTest 72096 72128 :=
  @tile moveTest 72096 32 (by kernel_check_true)

private theorem tile72128 : Holds moveTest 72128 72160 :=
  @tile moveTest 72128 32 (by kernel_check_true)

private theorem tile72160 : Holds moveTest 72160 72192 :=
  @tile moveTest 72160 32 (by kernel_check_true)

private theorem tile72192 : Holds moveTest 72192 72224 :=
  @tile moveTest 72192 32 (by kernel_check_true)

private theorem tile72224 : Holds moveTest 72224 72256 :=
  @tile moveTest 72224 32 (by kernel_check_true)

private theorem tile72256 : Holds moveTest 72256 72288 :=
  @tile moveTest 72256 32 (by kernel_check_true)

private theorem tile72288 : Holds moveTest 72288 72320 :=
  @tile moveTest 72288 32 (by kernel_check_true)

private theorem tile72320 : Holds moveTest 72320 72352 :=
  @tile moveTest 72320 32 (by kernel_check_true)

private theorem tile72352 : Holds moveTest 72352 72384 :=
  @tile moveTest 72352 32 (by kernel_check_true)

private theorem tile72384 : Holds moveTest 72384 72416 :=
  @tile moveTest 72384 32 (by kernel_check_true)

private theorem tile72416 : Holds moveTest 72416 72448 :=
  @tile moveTest 72416 32 (by kernel_check_true)

private theorem tile72448 : Holds moveTest 72448 72480 :=
  @tile moveTest 72448 32 (by kernel_check_true)

private theorem tile72480 : Holds moveTest 72480 72512 :=
  @tile moveTest 72480 32 (by kernel_check_true)

private theorem tile72512 : Holds moveTest 72512 72544 :=
  @tile moveTest 72512 32 (by kernel_check_true)

private theorem tile72544 : Holds moveTest 72544 72576 :=
  @tile moveTest 72544 32 (by kernel_check_true)

private theorem tile72576 : Holds moveTest 72576 72608 :=
  @tile moveTest 72576 32 (by kernel_check_true)

private theorem tile72608 : Holds moveTest 72608 72640 :=
  @tile moveTest 72608 32 (by kernel_check_true)

private theorem tile72640 : Holds moveTest 72640 72672 :=
  @tile moveTest 72640 32 (by kernel_check_true)

private theorem tile72672 : Holds moveTest 72672 72704 :=
  @tile moveTest 72672 32 (by kernel_check_true)

private theorem tile72704 : Holds moveTest 72704 72736 :=
  @tile moveTest 72704 32 (by kernel_check_true)

private theorem tile72736 : Holds moveTest 72736 72768 :=
  @tile moveTest 72736 32 (by kernel_check_true)

private theorem tile72768 : Holds moveTest 72768 72800 :=
  @tile moveTest 72768 32 (by kernel_check_true)

private theorem tile72800 : Holds moveTest 72800 72832 :=
  @tile moveTest 72800 32 (by kernel_check_true)

private theorem tile72832 : Holds moveTest 72832 72864 :=
  @tile moveTest 72832 32 (by kernel_check_true)

private theorem tile72864 : Holds moveTest 72864 72896 :=
  @tile moveTest 72864 32 (by kernel_check_true)

private theorem tile72896 : Holds moveTest 72896 72928 :=
  @tile moveTest 72896 32 (by kernel_check_true)

private theorem tile72928 : Holds moveTest 72928 72960 :=
  @tile moveTest 72928 32 (by kernel_check_true)

private theorem tile72960 : Holds moveTest 72960 72992 :=
  @tile moveTest 72960 32 (by kernel_check_true)

private theorem tile72992 : Holds moveTest 72992 73024 :=
  @tile moveTest 72992 32 (by kernel_check_true)

private theorem tile73024 : Holds moveTest 73024 73056 :=
  @tile moveTest 73024 32 (by kernel_check_true)

private theorem tile73056 : Holds moveTest 73056 73088 :=
  @tile moveTest 73056 32 (by kernel_check_true)

private theorem tile73088 : Holds moveTest 73088 73120 :=
  @tile moveTest 73088 32 (by kernel_check_true)

private theorem tile73120 : Holds moveTest 73120 73152 :=
  @tile moveTest 73120 32 (by kernel_check_true)

private theorem tile73152 : Holds moveTest 73152 73184 :=
  @tile moveTest 73152 32 (by kernel_check_true)

private theorem tile73184 : Holds moveTest 73184 73216 :=
  @tile moveTest 73184 32 (by kernel_check_true)

private theorem tile73216 : Holds moveTest 73216 73248 :=
  @tile moveTest 73216 32 (by kernel_check_true)

private theorem tile73248 : Holds moveTest 73248 73280 :=
  @tile moveTest 73248 32 (by kernel_check_true)

private theorem tile73280 : Holds moveTest 73280 73312 :=
  @tile moveTest 73280 32 (by kernel_check_true)

private theorem tile73312 : Holds moveTest 73312 73344 :=
  @tile moveTest 73312 32 (by kernel_check_true)

private theorem tile73344 : Holds moveTest 73344 73376 :=
  @tile moveTest 73344 32 (by kernel_check_true)

private theorem tile73376 : Holds moveTest 73376 73408 :=
  @tile moveTest 73376 32 (by kernel_check_true)

private theorem tile73408 : Holds moveTest 73408 73440 :=
  @tile moveTest 73408 32 (by kernel_check_true)

private theorem tile73440 : Holds moveTest 73440 73472 :=
  @tile moveTest 73440 32 (by kernel_check_true)

private theorem tile73472 : Holds moveTest 73472 73504 :=
  @tile moveTest 73472 32 (by kernel_check_true)

private theorem tile73504 : Holds moveTest 73504 73536 :=
  @tile moveTest 73504 32 (by kernel_check_true)

private theorem tile73536 : Holds moveTest 73536 73568 :=
  @tile moveTest 73536 32 (by kernel_check_true)

private theorem tile73568 : Holds moveTest 73568 73600 :=
  @tile moveTest 73568 32 (by kernel_check_true)

private theorem tile73600 : Holds moveTest 73600 73632 :=
  @tile moveTest 73600 32 (by kernel_check_true)

private theorem tile73632 : Holds moveTest 73632 73664 :=
  @tile moveTest 73632 32 (by kernel_check_true)

private theorem tile73664 : Holds moveTest 73664 73696 :=
  @tile moveTest 73664 32 (by kernel_check_true)

private theorem tile73696 : Holds moveTest 73696 73728 :=
  @tile moveTest 73696 32 (by kernel_check_true)

theorem rows71680 : Holds moveTest 71680 73728 :=
  (join (join (join (join (join (join tile71680 tile71712) (join tile71744 tile71776)) (join (join tile71808 tile71840) (join tile71872 tile71904))) (join (join (join tile71936 tile71968) (join tile72000 tile72032)) (join (join tile72064 tile72096) (join tile72128 tile72160)))) (join (join (join (join tile72192 tile72224) (join tile72256 tile72288)) (join (join tile72320 tile72352) (join tile72384 tile72416))) (join (join (join tile72448 tile72480) (join tile72512 tile72544)) (join (join tile72576 tile72608) (join tile72640 tile72672))))) (join (join (join (join (join tile72704 tile72736) (join tile72768 tile72800)) (join (join tile72832 tile72864) (join tile72896 tile72928))) (join (join (join tile72960 tile72992) (join tile73024 tile73056)) (join (join tile73088 tile73120) (join tile73152 tile73184)))) (join (join (join (join tile73216 tile73248) (join tile73280 tile73312)) (join (join tile73344 tile73376) (join tile73408 tile73440))) (join (join (join tile73472 tile73504) (join tile73536 tile73568)) (join (join tile73600 tile73632) (join tile73664 tile73696))))))

end Levine.RankThreeLowData
