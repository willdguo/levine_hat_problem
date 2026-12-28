import Levine.ChartWalshData.StarBatch6_162
import Levine.ChartWalshData.StarBatch6_306
import Levine.OrderedGraphIndex

namespace Levine.Dec27LinuxConcreteSlot14Rank6
open MiddleRankIndex PhysicalChartRanks SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option exponentiation.threshold 8192

-- Frozen 8eb35bc public manifest slot 14: chart:52200884196:1
example : Checked (Archive.basis 6 162) := ChartWalshPrice.SignedPivot6_162.checked
example : Checked (Archive.basis 6 306) := ChartWalshPrice.SignedPivot6_306.checked
def index : Verified 6 := Verified.ordered [
  ⟨162, ChartWalshPrice.SignedPivot6_162.checked⟩,
  ⟨306, ChartWalshPrice.SignedPivot6_306.checked⟩]
theorem bits_eq : index.bits = 0x40000000000000000000000000000000000040000000000000000000000000000000000000000 := by decide +kernel
end Levine.Dec27LinuxConcreteSlot14Rank6

#print axioms Levine.Dec27LinuxConcreteSlot14Rank6.index
#print axioms Levine.Dec27LinuxConcreteSlot14Rank6.bits_eq
#print axioms Levine.ChartWalshPrice.SignedPivot6_162.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_162.index
#print axioms Levine.ChartWalshPrice.SignedPivot6_306.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_306.index
