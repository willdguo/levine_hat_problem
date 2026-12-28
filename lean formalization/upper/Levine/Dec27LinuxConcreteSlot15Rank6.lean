import Levine.ChartWalshData.StarBatch6_582
import Levine.OrderedGraphIndex

namespace Levine.Dec27LinuxConcreteSlot15Rank6
open MiddleRankIndex PhysicalChartRanks SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option exponentiation.threshold 8192

-- Frozen 8eb35bc public manifest slot 15: chart:52200884196:2
example : Checked (Archive.basis 6 582) := ChartWalshPrice.SignedPivot6_582.checked
def index : Verified 6 := Verified.ordered [
  ⟨582, ChartWalshPrice.SignedPivot6_582.checked⟩]
theorem bits_eq : index.bits = 0x40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 := by decide +kernel
end Levine.Dec27LinuxConcreteSlot15Rank6

#print axioms Levine.Dec27LinuxConcreteSlot15Rank6.index
#print axioms Levine.Dec27LinuxConcreteSlot15Rank6.bits_eq
#print axioms Levine.ChartWalshPrice.SignedPivot6_582.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_582.index
