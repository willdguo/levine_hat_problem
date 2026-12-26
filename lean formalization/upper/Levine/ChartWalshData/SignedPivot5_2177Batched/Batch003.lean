import Levine.ChartWalshData.SignedPivot5_2177Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2177 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2177 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2177 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x1a701a701a701a7019b01b500ba0191], 3, ![
    ⟨extendPacket1 0x300030003000300f30002004e0002, extendPacket1 0x33333333333333332667666660be6666⟩,
    ⟨extendPacket1 0xf600f600f600f60121009d00a000d8, extendPacket1 0xb4a0b4a0b4a0b4a3505468914706a84⟩,
    ⟨extendPacket1 0xb800b800b800b8003501f000340017, extendPacket1 0x6bf46bf46bf46bf42d797554782c4b4f⟩], [
    ⟨8, [
      ⟨extendPacket1 0xf500f500f500f500f30002004e0017, extendPacket1 0x30003000300030001000100010004, extendPacket1 0x18181818181818180606660060184209⟩,
      ⟨extendPacket1 0xb800b800b800b800c601f0009400cd, extendPacket1 0x40004000400040005000400060007, extendPacket1 0x2a802a802a802a800a14444460184209⟩,
      ⟨extendPacket1 0x4e004e004e004e01e7016d004e0017, extendPacket1 0x60006000600060007000600010004, extendPacket1 0x60186018601860180c12224400000000⟩,
      ⟨extendPacket1 0x4d004d004d004d00f30002004e0017, extendPacket1 0x70007000700070001000100010004, extendPacket1 0x52805280528052800000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x469846984698469860531e006b3c5a0e⟩,
      ⟨0, 2, extendPacket1 0x5898589858985898628360016529388d⟩,
      ⟨1, 2, extendPacket1 0x38993899389938992c572e460137240f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2177 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2177 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2177 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177
