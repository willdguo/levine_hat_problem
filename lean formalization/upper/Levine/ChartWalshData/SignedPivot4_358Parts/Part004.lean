import Levine.ChartWalshData.SignedPivot4_358Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 358 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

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

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x550055, 0x3b003a], 6, ![
    ⟨extendPacket1 0x910099, extendPacket1 0x42413dc1⟩,
    ⟨extendPacket1 0x7a007a, extendPacket1 0x19821982⟩,
    ⟨extendPacket1 0xd800d8, extendPacket1 0x68c468c4⟩,
    ⟨extendPacket1 0x800080, extendPacket1 0x17101710⟩,
    ⟨extendPacket1 0xec00ec, extendPacket1 0x10881088⟩,
    ⟨extendPacket1 0xa800a8, extendPacket1 0x68a068a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x7a00e3, extendPacket1 0x20003, extendPacket1 0x19802442⟩,
      ⟨extendPacket1 0x11003b, extendPacket1 0x90007, extendPacket1 0x14410483⟩,
      ⟨extendPacket1 0x6b0019, extendPacket1 0xb0009, extendPacket1 0x48320c1⟩,
      ⟨extendPacket1 0x700e3, extendPacket1 0x130003, extendPacket1 0x9420000⟩], [
      ⟨0, 1, extendPacket1 0x19c52025⟩,
      ⟨0, 2, extendPacket1 0x411⟩,
      ⟨0, 3, extendPacket1 0x20cf⟩,
      ⟨1, 2, extendPacket1 0xea⟩,
      ⟨1, 3, extendPacket1 0x140a0000⟩,
      ⟨1, 4, extendPacket1 0x1120000⟩,
      ⟨2, 3, extendPacket1 0xeb0000⟩,
      ⟨2, 4, extendPacket1 0x8630000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358


namespace Levine.ChartWalshPrice.SignedPivot4_358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 358 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 358 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_358
