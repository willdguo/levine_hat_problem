import Levine.SmallCutData.Checks4_0
import Levine.SmallCutData.Checks4_256
import Levine.SmallCutData.Range4_512
import Levine.SmallCutData.Range4_1536
import Levine.SmallCutData.Range4_3072

namespace Levine.SmallCutTests
open SpaceCensus SpaceCensus.CensusTable SmallCutData
open private lookupCost lookup_eq from Levine.RankFiveMass
set_option maxRecDepth 65536

theorem rows4 : Holds (test 4) 0 (Archive.count 4) := (join (join (join (join segment4_0 (join segment4_256 segment4_512)) (join segment4_768 (join segment4_1024 segment4_1280))) (join (join segment4_1536 (join segment4_1792 segment4_2048)) (join segment4_2304 (join segment4_2560 segment4_2816)))) (join (join (join segment4_3072 (join segment4_3328 segment4_3584)) (join segment4_3840 (join segment4_4096 segment4_4352))) (join (join segment4_4608 (join segment4_4864 segment4_5120)) (join segment4_5376 (join segment4_5632 segment4_5888)))))
theorem rows6 : Holds (test 6) 0 (Archive.count 6) := (join segment6_0 (join segment6_256 segment6_512))

end Levine.SmallCutTests
