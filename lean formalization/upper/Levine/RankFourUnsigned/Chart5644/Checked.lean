import Levine.RankFourUnsigned.Chart5644.Valid
import Levine.RankFourUnsigned.Chart5644.Range0
import Levine.RankFourUnsigned.Chart5644.Range16
import Levine.RankFourUnsigned.Chart5644.Range32
import Levine.RankFourUnsigned.Chart5644.Range48
import Levine.RankFourUnsigned.Chart5644.Range64
import Levine.RankFourUnsigned.Chart5644.Range80
import Levine.RankFourUnsigned.Chart5644.Range96
import Levine.RankFourUnsigned.Chart5644.Range112

namespace Levine.RankFourUnsigned.Chart5644
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
open SpaceCensus

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 5644) :=
  of_search (combine (combine (combine range0 range16) (combine range32 range48)) (combine (combine range64 range80) (combine range96 range112)))

end Levine.RankFourUnsigned.Chart5644
