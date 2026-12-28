import Levine.Dec27LinuxConcreteSlot13Rank6
import Levine.Dec27LinuxConcreteSlot14Rank6
import Levine.Dec27LinuxConcreteSlot15Rank6
import Levine.Dec27LinuxConcreteSlot16Rank6

namespace Levine.Dec28LinuxConcreteRank6Slots13To16
open MiddleRankIndex PhysicalChartRanks SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option exponentiation.threshold 8192

/-! Partial union of already-certified public rank-six charts. -/
def index : Verified 6 := Verified.ofList [
  Dec27LinuxConcreteSlot13Rank6.index,
  Dec27LinuxConcreteSlot14Rank6.index,
  Dec27LinuxConcreteSlot15Rank6.index,
  Dec27LinuxConcreteSlot16Rank6.index]
theorem bits_eq : index.bits = 0x40000000000000280000000000000000020000000100000000000000000000000000040000000000000000000000000000004000040000000000020000000000000000000000000000 := by decide +kernel

end Levine.Dec28LinuxConcreteRank6Slots13To16
