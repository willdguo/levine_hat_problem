import Levine.WeightedStarData.Range4_0
import Levine.WeightedStarData.Range4_1152
import Levine.WeightedStarData.Range4_2304
import Levine.WeightedStarData.Range4_3456
import Levine.WeightedStarData.Range4_3648
import Levine.WeightedStarData.Range4_3840
import Levine.WeightedStarData.Range4_4032
import Levine.WeightedStarData.Range4_4224
import Levine.WeightedStarData.Range4_4416
import Levine.WeightedStarData.Range4_4608
import Levine.WeightedStarData.Range4_4800
import Levine.WeightedStarData.Range4_4992
import Levine.WeightedStarData.Range4_5184
import Levine.WeightedStarData.Range4_5376
import Levine.WeightedStarData.Range4_5568
import Levine.WeightedStarData.Range4_5760

/-! The numerical degree estimates hold for every selected index of rank four. -/
namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable

theorem four : Holds (test 4) 0 5952 :=
  (join (join (join (join segment4_0 (join segment4_192 segment4_384)) (join (join segment4_576 segment4_768) (join segment4_960 segment4_1152))) (join (join (join segment4_1344 segment4_1536) (join segment4_1728 segment4_1920)) (join (join segment4_2112 segment4_2304) (join segment4_2496 segment4_2688))))
    (join (join (join (join segment4_2880 segment4_3072) (join segment4_3264 segment4_3456)) (join (join segment4_3648 segment4_3840) (join segment4_4032 segment4_4224))) (join (join (join segment4_4416 segment4_4608) (join segment4_4800 segment4_4992)) (join (join segment4_5184 segment4_5376) (join segment4_5568 segment4_5760)))))

set_option maxHeartbeats 0 in
theorem selected_four :
    ((List.range 5952).filter (WeightedStarData.selected 4)).length = 1807 := by
  decide +kernel

end Levine.WeightedStarTests
