import Levine.ChartWalshData.StarBatch6_113
import Levine.ChartWalshData.StarBatch6_182
import Levine.ChartWalshData.StarBatch6_523
import Levine.ChartWalshData.StarBatch6_525
import Levine.OrderedGraphIndex

namespace Levine.Dec27LinuxConcreteSlot16Rank6
open MiddleRankIndex PhysicalChartRanks SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option exponentiation.threshold 8192

-- Frozen 8eb35bc public manifest slot 16: chart:52200884196:3
example : Checked (Archive.basis 6 113) := ChartWalshPrice.SignedPivot6_113.checked
example : Checked (Archive.basis 6 182) := ChartWalshPrice.SignedPivot6_182.checked
example : Checked (Archive.basis 6 523) := ChartWalshPrice.SignedPivot6_523.checked
example : Checked (Archive.basis 6 525) := ChartWalshPrice.SignedPivot6_525.checked
def index : Verified 6 := Verified.ordered [
  ⟨113, ChartWalshPrice.SignedPivot6_113.checked⟩,
  ⟨182, ChartWalshPrice.SignedPivot6_182.checked⟩,
  ⟨523, ChartWalshPrice.SignedPivot6_523.checked⟩,
  ⟨525, ChartWalshPrice.SignedPivot6_525.checked⟩]
theorem bits_eq : index.bits = 0x280000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000020000000000000000000000000000 := by decide +kernel
end Levine.Dec27LinuxConcreteSlot16Rank6

#print axioms Levine.Dec27LinuxConcreteSlot16Rank6.index
#print axioms Levine.Dec27LinuxConcreteSlot16Rank6.bits_eq
#print axioms Levine.ChartWalshPrice.SignedPivot6_113.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_113.index
#print axioms Levine.ChartWalshPrice.SignedPivot6_182.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_182.index
#print axioms Levine.ChartWalshPrice.SignedPivot6_523.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_523.index
#print axioms Levine.ChartWalshPrice.SignedPivot6_525.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_525.index
