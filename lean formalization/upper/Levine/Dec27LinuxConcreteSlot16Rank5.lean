import Levine.ChartWalshData.StarBatch5_428
import Levine.ChartWalshData.StarBatch5_1574
import Levine.OrderedGraphIndex

namespace Levine.Dec27LinuxConcreteSlot16Rank5
open MiddleRankIndex PhysicalChartRanks SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option exponentiation.threshold 8192

-- Frozen 8eb35bc public manifest slot 16: chart:52200884196:3
example : Checked (Archive.basis 5 428) := ChartWalshPrice.SignedPivot5_428.checked
example : Checked (Archive.basis 5 1574) := ChartWalshPrice.SignedPivot5_1574.checked
def index : Verified 5 := Verified.ordered [
  ⟨428, ChartWalshPrice.SignedPivot5_428.checked⟩,
  ⟨1574, ChartWalshPrice.SignedPivot5_1574.checked⟩]
theorem bits_eq : index.bits = 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 := by decide +kernel
end Levine.Dec27LinuxConcreteSlot16Rank5

#print axioms Levine.Dec27LinuxConcreteSlot16Rank5.index
#print axioms Levine.Dec27LinuxConcreteSlot16Rank5.bits_eq
#print axioms Levine.ChartWalshPrice.SignedPivot5_428.checked
#print axioms Levine.ChartWalshPrice.StarBatch5_428.index
#print axioms Levine.ChartWalshPrice.SignedPivot5_1574.checked
#print axioms Levine.ChartWalshPrice.StarBatch5_1574.index
