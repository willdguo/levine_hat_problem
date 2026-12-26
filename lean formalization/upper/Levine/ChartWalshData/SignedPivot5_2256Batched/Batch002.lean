import Levine.ChartWalshData.SignedPivot5_2256Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2256 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2256 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2256

namespace Levine.ChartWalshPrice.SignedPivot5_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2256

namespace Levine.ChartWalshPrice.SignedPivot5_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2256 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2256

namespace Levine.ChartWalshPrice.SignedPivot5_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2256 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0xfc00fc00fc01670077016500cc0075, 0x1fb00eb01f9000000e9], 3, ![
    ⟨extendPacket0 0x10001000100030003000200010002, extendPacket0 0x55555555555533333333666655556666⟩,
    ⟨extendPacket0 0x200020002000d0188008800020014, extendPacket0 0x66666666666652ad1fa057806666787c⟩,
    ⟨extendPacket0 0xc000c000c001501c901f1000c0021, extendPacket0 0x7f807f807f82d294bd5340107f85505⟩], [
    ⟨16, [
      ⟨extendPacket0 0x300030003000e00030002000e0014, extendPacket0 0x30003000300030001000100060002, extendPacket0 0x303030303030618030030660208a1818⟩,
      ⟨extendPacket0 0xc000c000c001600410088000f0016, extendPacket0 0x40004000400050006000200070003, extendPacket0 0x780078007801e0014410780208a1818⟩,
      ⟨extendPacket0 0xd000d000d00180042008a000e0014, extendPacket0 0x50005000500060007000300060002, extendPacket0 0x2a802a802a87f80244201e000000000⟩,
      ⟨extendPacket0 0xe000e000e000e00030002000e0014, extendPacket0 0x60006000600030001000100060002, extendPacket0 0x1980198019800000000000000000000⟩,
      ⟨extendPacket0 0xf000f000f000e00030002000e0014, extendPacket0 0x70007000700030001000100060002, extendPacket0 0x34803480348000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2d002d002d07ae8359b3bf027824d99⟩,
      ⟨0, 2, extendPacket0 0x1458145814582fa821c316886e887068⟩,
      ⟨1, 2, extendPacket0 0x2d782d782d786eb0311826045d006462⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2256

namespace Levine.ChartWalshPrice.SignedPivot5_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2256 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2256 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2256

namespace Levine.ChartWalshPrice.SignedPivot5_2256

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2256 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2256
