import Levine.ChartWalshData.StarBatch6_416
import Levine.ChartWalshData.StarBatch6_449
import Levine.OrderedGraphIndex

namespace Levine.Dec27LinuxConcreteSlot13Rank6
open MiddleRankIndex PhysicalChartRanks SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option exponentiation.threshold 8192

-- Frozen 8eb35bc public manifest slot 13: chart:52200884196:0
example : Checked (Archive.basis 6 416) := ChartWalshPrice.SignedPivot6_416.checked
example : Checked (Archive.basis 6 449) := ChartWalshPrice.SignedPivot6_449.checked
def index : Verified 6 := Verified.ordered [
  ⟨416, ChartWalshPrice.SignedPivot6_416.checked⟩,
  ⟨449, ChartWalshPrice.SignedPivot6_449.checked⟩]
theorem bits_eq : index.bits = 0x20000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 := by decide +kernel
end Levine.Dec27LinuxConcreteSlot13Rank6

#print axioms Levine.Dec27LinuxConcreteSlot13Rank6.index
#print axioms Levine.Dec27LinuxConcreteSlot13Rank6.bits_eq
#print axioms Levine.ChartWalshPrice.SignedPivot6_416.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_416.index
#print axioms Levine.ChartWalshPrice.SignedPivot6_449.checked
#print axioms Levine.ChartWalshPrice.StarBatch6_449.index
