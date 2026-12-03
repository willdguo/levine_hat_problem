import Levine.WeightedStarData.Checks3_0
import Levine.WeightedStarData.Checks3_192
import Levine.WeightedStarData.Range3_384
import Levine.WeightedStarData.Range3_1152
import Levine.WeightedStarData.Range4_0
import Levine.WeightedStarData.Range4_1152
import Levine.WeightedStarData.Range4_2304
import Levine.WeightedStarData.Range4_3456
import Levine.WeightedStarData.Range4_4608
import Levine.WeightedStarData.Range4_5760

namespace Levine.WeightedStarTests
open SpaceCensus SpaceCensus.CensusTable WeightedStarData
open private lookupCost lookup_eq from Levine.RankFiveMass
set_option maxRecDepth 65536

theorem rows3 : Holds (test 3) 0 (Archive.count 3) := (join (join (join segment3_0 segment3_192) (join segment3_384 segment3_576)) (join (join segment3_768 segment3_960) (join segment3_1152 segment3_1344)))
theorem rows4 : Holds (test 4) 0 (Archive.count 4) := (join (join (join (join segment4_0 (join segment4_192 segment4_384)) (join (join segment4_576 segment4_768) (join segment4_960 segment4_1152))) (join (join (join segment4_1344 segment4_1536) (join segment4_1728 segment4_1920)) (join (join segment4_2112 segment4_2304) (join segment4_2496 segment4_2688)))) (join (join (join (join segment4_2880 segment4_3072) (join segment4_3264 segment4_3456)) (join (join segment4_3648 segment4_3840) (join segment4_4032 segment4_4224))) (join (join (join segment4_4416 segment4_4608) (join segment4_4800 segment4_4992)) (join (join segment4_5184 segment4_5376) (join segment4_5568 segment4_5760)))))

end Levine.WeightedStarTests
