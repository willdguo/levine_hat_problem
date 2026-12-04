import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile92160 : Holds moveTest 92160 92192 :=
  @tile moveTest 92160 32 (by kernel_check_true)

private theorem tile92192 : Holds moveTest 92192 92224 :=
  @tile moveTest 92192 32 (by kernel_check_true)

private theorem tile92224 : Holds moveTest 92224 92256 :=
  @tile moveTest 92224 32 (by kernel_check_true)

private theorem tile92256 : Holds moveTest 92256 92288 :=
  @tile moveTest 92256 32 (by kernel_check_true)

private theorem tile92288 : Holds moveTest 92288 92320 :=
  @tile moveTest 92288 32 (by kernel_check_true)

private theorem tile92320 : Holds moveTest 92320 92352 :=
  @tile moveTest 92320 32 (by kernel_check_true)

private theorem tile92352 : Holds moveTest 92352 92384 :=
  @tile moveTest 92352 32 (by kernel_check_true)

private theorem tile92384 : Holds moveTest 92384 92416 :=
  @tile moveTest 92384 32 (by kernel_check_true)

private theorem tile92416 : Holds moveTest 92416 92448 :=
  @tile moveTest 92416 32 (by kernel_check_true)

private theorem tile92448 : Holds moveTest 92448 92480 :=
  @tile moveTest 92448 32 (by kernel_check_true)

private theorem tile92480 : Holds moveTest 92480 92512 :=
  @tile moveTest 92480 32 (by kernel_check_true)

private theorem tile92512 : Holds moveTest 92512 92544 :=
  @tile moveTest 92512 32 (by kernel_check_true)

private theorem tile92544 : Holds moveTest 92544 92576 :=
  @tile moveTest 92544 32 (by kernel_check_true)

private theorem tile92576 : Holds moveTest 92576 92608 :=
  @tile moveTest 92576 32 (by kernel_check_true)

private theorem tile92608 : Holds moveTest 92608 92640 :=
  @tile moveTest 92608 32 (by kernel_check_true)

private theorem tile92640 : Holds moveTest 92640 92672 :=
  @tile moveTest 92640 32 (by kernel_check_true)

private theorem tile92672 : Holds moveTest 92672 92704 :=
  @tile moveTest 92672 32 (by kernel_check_true)

private theorem tile92704 : Holds moveTest 92704 92736 :=
  @tile moveTest 92704 32 (by kernel_check_true)

private theorem tile92736 : Holds moveTest 92736 92768 :=
  @tile moveTest 92736 32 (by kernel_check_true)

private theorem tile92768 : Holds moveTest 92768 92800 :=
  @tile moveTest 92768 32 (by kernel_check_true)

private theorem tile92800 : Holds moveTest 92800 92832 :=
  @tile moveTest 92800 32 (by kernel_check_true)

private theorem tile92832 : Holds moveTest 92832 92864 :=
  @tile moveTest 92832 32 (by kernel_check_true)

private theorem tile92864 : Holds moveTest 92864 92896 :=
  @tile moveTest 92864 32 (by kernel_check_true)

private theorem tile92896 : Holds moveTest 92896 92928 :=
  @tile moveTest 92896 32 (by kernel_check_true)

private theorem tile92928 : Holds moveTest 92928 92960 :=
  @tile moveTest 92928 32 (by kernel_check_true)

private theorem tile92960 : Holds moveTest 92960 92992 :=
  @tile moveTest 92960 32 (by kernel_check_true)

private theorem tile92992 : Holds moveTest 92992 93024 :=
  @tile moveTest 92992 32 (by kernel_check_true)

private theorem tile93024 : Holds moveTest 93024 93056 :=
  @tile moveTest 93024 32 (by kernel_check_true)

private theorem tile93056 : Holds moveTest 93056 93088 :=
  @tile moveTest 93056 32 (by kernel_check_true)

private theorem tile93088 : Holds moveTest 93088 93120 :=
  @tile moveTest 93088 32 (by kernel_check_true)

private theorem tile93120 : Holds moveTest 93120 93152 :=
  @tile moveTest 93120 32 (by kernel_check_true)

private theorem tile93152 : Holds moveTest 93152 93184 :=
  @tile moveTest 93152 32 (by kernel_check_true)

private theorem tile93184 : Holds moveTest 93184 93216 :=
  @tile moveTest 93184 32 (by kernel_check_true)

private theorem tile93216 : Holds moveTest 93216 93248 :=
  @tile moveTest 93216 32 (by kernel_check_true)

private theorem tile93248 : Holds moveTest 93248 93280 :=
  @tile moveTest 93248 32 (by kernel_check_true)

private theorem tile93280 : Holds moveTest 93280 93312 :=
  @tile moveTest 93280 32 (by kernel_check_true)

private theorem tile93312 : Holds moveTest 93312 93344 :=
  @tile moveTest 93312 32 (by kernel_check_true)

private theorem tile93344 : Holds moveTest 93344 93376 :=
  @tile moveTest 93344 32 (by kernel_check_true)

private theorem tile93376 : Holds moveTest 93376 93408 :=
  @tile moveTest 93376 32 (by kernel_check_true)

private theorem tile93408 : Holds moveTest 93408 93440 :=
  @tile moveTest 93408 32 (by kernel_check_true)

private theorem tile93440 : Holds moveTest 93440 93472 :=
  @tile moveTest 93440 32 (by kernel_check_true)

private theorem tile93472 : Holds moveTest 93472 93504 :=
  @tile moveTest 93472 32 (by kernel_check_true)

private theorem tile93504 : Holds moveTest 93504 93536 :=
  @tile moveTest 93504 32 (by kernel_check_true)

private theorem tile93536 : Holds moveTest 93536 93568 :=
  @tile moveTest 93536 32 (by kernel_check_true)

private theorem tile93568 : Holds moveTest 93568 93600 :=
  @tile moveTest 93568 32 (by kernel_check_true)

private theorem tile93600 : Holds moveTest 93600 93632 :=
  @tile moveTest 93600 32 (by kernel_check_true)

private theorem tile93632 : Holds moveTest 93632 93664 :=
  @tile moveTest 93632 32 (by kernel_check_true)

private theorem tile93664 : Holds moveTest 93664 93696 :=
  @tile moveTest 93664 32 (by kernel_check_true)

private theorem tile93696 : Holds moveTest 93696 93728 :=
  @tile moveTest 93696 32 (by kernel_check_true)

private theorem tile93728 : Holds moveTest 93728 93760 :=
  @tile moveTest 93728 32 (by kernel_check_true)

private theorem tile93760 : Holds moveTest 93760 93792 :=
  @tile moveTest 93760 32 (by kernel_check_true)

private theorem tile93792 : Holds moveTest 93792 93824 :=
  @tile moveTest 93792 32 (by kernel_check_true)

private theorem tile93824 : Holds moveTest 93824 93856 :=
  @tile moveTest 93824 32 (by kernel_check_true)

private theorem tile93856 : Holds moveTest 93856 93888 :=
  @tile moveTest 93856 32 (by kernel_check_true)

private theorem tile93888 : Holds moveTest 93888 93920 :=
  @tile moveTest 93888 32 (by kernel_check_true)

private theorem tile93920 : Holds moveTest 93920 93952 :=
  @tile moveTest 93920 32 (by kernel_check_true)

private theorem tile93952 : Holds moveTest 93952 93984 :=
  @tile moveTest 93952 32 (by kernel_check_true)

private theorem tile93984 : Holds moveTest 93984 94016 :=
  @tile moveTest 93984 32 (by kernel_check_true)

private theorem tile94016 : Holds moveTest 94016 94048 :=
  @tile moveTest 94016 32 (by kernel_check_true)

private theorem tile94048 : Holds moveTest 94048 94080 :=
  @tile moveTest 94048 32 (by kernel_check_true)

private theorem tile94080 : Holds moveTest 94080 94112 :=
  @tile moveTest 94080 32 (by kernel_check_true)

private theorem tile94112 : Holds moveTest 94112 94144 :=
  @tile moveTest 94112 32 (by kernel_check_true)

private theorem tile94144 : Holds moveTest 94144 94176 :=
  @tile moveTest 94144 32 (by kernel_check_true)

private theorem tile94176 : Holds moveTest 94176 94208 :=
  @tile moveTest 94176 32 (by kernel_check_true)

theorem rows92160 : Holds moveTest 92160 94208 :=
  (join (join (join (join (join (join tile92160 tile92192) (join tile92224 tile92256)) (join (join tile92288 tile92320) (join tile92352 tile92384))) (join (join (join tile92416 tile92448) (join tile92480 tile92512)) (join (join tile92544 tile92576) (join tile92608 tile92640)))) (join (join (join (join tile92672 tile92704) (join tile92736 tile92768)) (join (join tile92800 tile92832) (join tile92864 tile92896))) (join (join (join tile92928 tile92960) (join tile92992 tile93024)) (join (join tile93056 tile93088) (join tile93120 tile93152))))) (join (join (join (join (join tile93184 tile93216) (join tile93248 tile93280)) (join (join tile93312 tile93344) (join tile93376 tile93408))) (join (join (join tile93440 tile93472) (join tile93504 tile93536)) (join (join tile93568 tile93600) (join tile93632 tile93664)))) (join (join (join (join tile93696 tile93728) (join tile93760 tile93792)) (join (join tile93824 tile93856) (join tile93888 tile93920))) (join (join (join tile93952 tile93984) (join tile94016 tile94048)) (join (join tile94080 tile94112) (join tile94144 tile94176))))))

end Levine.RankThreeLowData
