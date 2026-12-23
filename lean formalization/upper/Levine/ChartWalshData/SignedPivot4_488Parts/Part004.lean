import Levine.ChartWalshData.SignedPivot4_488Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 488 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 488 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 488 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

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

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xf30046, 0x1c005a], 6, ![
    ⟨extendPacket1 0xd90099, extendPacket1 0x38813b81⟩,
    ⟨extendPacket1 0x6c00fa, extendPacket1 0x4c80b82⟩,
    ⟨extendPacket1 0xba0018, extendPacket1 0x8827f84⟩,
    ⟨extendPacket1 0x580080, extendPacket1 0x7c841150⟩,
    ⟨extendPacket1 0xc0006c, extendPacket1 0x125004c8⟩,
    ⟨extendPacket1 0xa000a0, extendPacket1 0x11601160⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6c0018, extendPacket1 0x20004, extendPacket1 0x4c82d00⟩,
      ⟨extendPacket1 0xf0019, extendPacket1 0x70009, extendPacket1 0x10892850⟩,
      ⟨extendPacket1 0x580001, extendPacket1 0x8000d, extendPacket1 0x4c800550⟩,
      ⟨extendPacket1 0x190018, extendPacket1 0x110004, extendPacket1 0x8910000⟩,
      ⟨extendPacket1 0x410018, extendPacket1 0x190004, extendPacket1 0x50500000⟩], [
      ⟨0, 1, extendPacket1 0xc0b0000⟩,
      ⟨0, 2, extendPacket1 0x10352802⟩,
      ⟨0, 3, extendPacket1 0x5c3a29c2⟩,
      ⟨0, 4, extendPacket1 0x18c50474⟩,
      ⟨1, 2, extendPacket1 0x8880000⟩,
      ⟨1, 3, extendPacket1 0x4830000⟩,
      ⟨1, 4, extendPacket1 0x10c20000⟩,
      ⟨2, 3, extendPacket1 0x4fb⟩,
      ⟨3, 4, extendPacket1 0x40f30000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488
