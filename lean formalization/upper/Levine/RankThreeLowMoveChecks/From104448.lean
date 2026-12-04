import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile104448 : Holds moveTest 104448 104480 :=
  @tile moveTest 104448 32 (by kernel_check_true)

private theorem tile104480 : Holds moveTest 104480 104512 :=
  @tile moveTest 104480 32 (by kernel_check_true)

private theorem tile104512 : Holds moveTest 104512 104544 :=
  @tile moveTest 104512 32 (by kernel_check_true)

private theorem tile104544 : Holds moveTest 104544 104576 :=
  @tile moveTest 104544 32 (by kernel_check_true)

private theorem tile104576 : Holds moveTest 104576 104608 :=
  @tile moveTest 104576 32 (by kernel_check_true)

private theorem tile104608 : Holds moveTest 104608 104640 :=
  @tile moveTest 104608 32 (by kernel_check_true)

private theorem tile104640 : Holds moveTest 104640 104672 :=
  @tile moveTest 104640 32 (by kernel_check_true)

private theorem tile104672 : Holds moveTest 104672 104704 :=
  @tile moveTest 104672 32 (by kernel_check_true)

private theorem tile104704 : Holds moveTest 104704 104736 :=
  @tile moveTest 104704 32 (by kernel_check_true)

private theorem tile104736 : Holds moveTest 104736 104768 :=
  @tile moveTest 104736 32 (by kernel_check_true)

private theorem tile104768 : Holds moveTest 104768 104800 :=
  @tile moveTest 104768 32 (by kernel_check_true)

private theorem tile104800 : Holds moveTest 104800 104832 :=
  @tile moveTest 104800 32 (by kernel_check_true)

private theorem tile104832 : Holds moveTest 104832 104864 :=
  @tile moveTest 104832 32 (by kernel_check_true)

private theorem tile104864 : Holds moveTest 104864 104896 :=
  @tile moveTest 104864 32 (by kernel_check_true)

private theorem tile104896 : Holds moveTest 104896 104928 :=
  @tile moveTest 104896 32 (by kernel_check_true)

private theorem tile104928 : Holds moveTest 104928 104960 :=
  @tile moveTest 104928 32 (by kernel_check_true)

private theorem tile104960 : Holds moveTest 104960 104992 :=
  @tile moveTest 104960 32 (by kernel_check_true)

private theorem tile104992 : Holds moveTest 104992 105024 :=
  @tile moveTest 104992 32 (by kernel_check_true)

private theorem tile105024 : Holds moveTest 105024 105056 :=
  @tile moveTest 105024 32 (by kernel_check_true)

private theorem tile105056 : Holds moveTest 105056 105088 :=
  @tile moveTest 105056 32 (by kernel_check_true)

private theorem tile105088 : Holds moveTest 105088 105120 :=
  @tile moveTest 105088 32 (by kernel_check_true)

private theorem tile105120 : Holds moveTest 105120 105152 :=
  @tile moveTest 105120 32 (by kernel_check_true)

private theorem tile105152 : Holds moveTest 105152 105184 :=
  @tile moveTest 105152 32 (by kernel_check_true)

private theorem tile105184 : Holds moveTest 105184 105216 :=
  @tile moveTest 105184 32 (by kernel_check_true)

private theorem tile105216 : Holds moveTest 105216 105248 :=
  @tile moveTest 105216 32 (by kernel_check_true)

private theorem tile105248 : Holds moveTest 105248 105280 :=
  @tile moveTest 105248 32 (by kernel_check_true)

private theorem tile105280 : Holds moveTest 105280 105312 :=
  @tile moveTest 105280 32 (by kernel_check_true)

private theorem tile105312 : Holds moveTest 105312 105344 :=
  @tile moveTest 105312 32 (by kernel_check_true)

private theorem tile105344 : Holds moveTest 105344 105376 :=
  @tile moveTest 105344 32 (by kernel_check_true)

private theorem tile105376 : Holds moveTest 105376 105408 :=
  @tile moveTest 105376 32 (by kernel_check_true)

private theorem tile105408 : Holds moveTest 105408 105440 :=
  @tile moveTest 105408 32 (by kernel_check_true)

private theorem tile105440 : Holds moveTest 105440 105472 :=
  @tile moveTest 105440 32 (by kernel_check_true)

private theorem tile105472 : Holds moveTest 105472 105504 :=
  @tile moveTest 105472 32 (by kernel_check_true)

private theorem tile105504 : Holds moveTest 105504 105536 :=
  @tile moveTest 105504 32 (by kernel_check_true)

private theorem tile105536 : Holds moveTest 105536 105568 :=
  @tile moveTest 105536 32 (by kernel_check_true)

private theorem tile105568 : Holds moveTest 105568 105600 :=
  @tile moveTest 105568 32 (by kernel_check_true)

private theorem tile105600 : Holds moveTest 105600 105632 :=
  @tile moveTest 105600 32 (by kernel_check_true)

private theorem tile105632 : Holds moveTest 105632 105664 :=
  @tile moveTest 105632 32 (by kernel_check_true)

private theorem tile105664 : Holds moveTest 105664 105696 :=
  @tile moveTest 105664 32 (by kernel_check_true)

private theorem tile105696 : Holds moveTest 105696 105728 :=
  @tile moveTest 105696 32 (by kernel_check_true)

private theorem tile105728 : Holds moveTest 105728 105760 :=
  @tile moveTest 105728 32 (by kernel_check_true)

private theorem tile105760 : Holds moveTest 105760 105792 :=
  @tile moveTest 105760 32 (by kernel_check_true)

private theorem tile105792 : Holds moveTest 105792 105824 :=
  @tile moveTest 105792 32 (by kernel_check_true)

private theorem tile105824 : Holds moveTest 105824 105856 :=
  @tile moveTest 105824 32 (by kernel_check_true)

private theorem tile105856 : Holds moveTest 105856 105888 :=
  @tile moveTest 105856 32 (by kernel_check_true)

private theorem tile105888 : Holds moveTest 105888 105920 :=
  @tile moveTest 105888 32 (by kernel_check_true)

private theorem tile105920 : Holds moveTest 105920 105952 :=
  @tile moveTest 105920 32 (by kernel_check_true)

private theorem tile105952 : Holds moveTest 105952 105984 :=
  @tile moveTest 105952 32 (by kernel_check_true)

private theorem tile105984 : Holds moveTest 105984 106016 :=
  @tile moveTest 105984 32 (by kernel_check_true)

private theorem tile106016 : Holds moveTest 106016 106048 :=
  @tile moveTest 106016 32 (by kernel_check_true)

private theorem tile106048 : Holds moveTest 106048 106080 :=
  @tile moveTest 106048 32 (by kernel_check_true)

private theorem tile106080 : Holds moveTest 106080 106112 :=
  @tile moveTest 106080 32 (by kernel_check_true)

private theorem tile106112 : Holds moveTest 106112 106144 :=
  @tile moveTest 106112 32 (by kernel_check_true)

private theorem tile106144 : Holds moveTest 106144 106176 :=
  @tile moveTest 106144 32 (by kernel_check_true)

private theorem tile106176 : Holds moveTest 106176 106208 :=
  @tile moveTest 106176 32 (by kernel_check_true)

private theorem tile106208 : Holds moveTest 106208 106240 :=
  @tile moveTest 106208 32 (by kernel_check_true)

private theorem tile106240 : Holds moveTest 106240 106272 :=
  @tile moveTest 106240 32 (by kernel_check_true)

private theorem tile106272 : Holds moveTest 106272 106304 :=
  @tile moveTest 106272 32 (by kernel_check_true)

private theorem tile106304 : Holds moveTest 106304 106336 :=
  @tile moveTest 106304 32 (by kernel_check_true)

private theorem tile106336 : Holds moveTest 106336 106368 :=
  @tile moveTest 106336 32 (by kernel_check_true)

private theorem tile106368 : Holds moveTest 106368 106400 :=
  @tile moveTest 106368 32 (by kernel_check_true)

private theorem tile106400 : Holds moveTest 106400 106432 :=
  @tile moveTest 106400 32 (by kernel_check_true)

private theorem tile106432 : Holds moveTest 106432 106464 :=
  @tile moveTest 106432 32 (by kernel_check_true)

private theorem tile106464 : Holds moveTest 106464 106496 :=
  @tile moveTest 106464 32 (by kernel_check_true)

theorem rows104448 : Holds moveTest 104448 106496 :=
  (join (join (join (join (join (join tile104448 tile104480) (join tile104512 tile104544)) (join (join tile104576 tile104608) (join tile104640 tile104672))) (join (join (join tile104704 tile104736) (join tile104768 tile104800)) (join (join tile104832 tile104864) (join tile104896 tile104928)))) (join (join (join (join tile104960 tile104992) (join tile105024 tile105056)) (join (join tile105088 tile105120) (join tile105152 tile105184))) (join (join (join tile105216 tile105248) (join tile105280 tile105312)) (join (join tile105344 tile105376) (join tile105408 tile105440))))) (join (join (join (join (join tile105472 tile105504) (join tile105536 tile105568)) (join (join tile105600 tile105632) (join tile105664 tile105696))) (join (join (join tile105728 tile105760) (join tile105792 tile105824)) (join (join tile105856 tile105888) (join tile105920 tile105952)))) (join (join (join (join tile105984 tile106016) (join tile106048 tile106080)) (join (join tile106112 tile106144) (join tile106176 tile106208))) (join (join (join tile106240 tile106272) (join tile106304 tile106336)) (join (join tile106368 tile106400) (join tile106432 tile106464))))))

end Levine.RankThreeLowData
