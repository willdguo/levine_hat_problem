import Levine.ChartWalshData.SignedPivot4_4807Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4807 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4807 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4807 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4807 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf700f700260044, 0x5b005b001a0078], 6, ![
    ⟨extendPacket0 0xb100b1001900b1, extendPacket0 0x144114412ac11441⟩,
    ⟨extendPacket0 0x2a002a006a0082, extendPacket0 0x18a218a21cc22622⟩,
    ⟨extendPacket0 0x68006800800080, extendPacket0 0x7aa47aa440444044⟩,
    ⟨extendPacket0 0x380038007c0030, extendPacket0 0x7ed07ed002c80150⟩,
    ⟨extendPacket0 0xd400d4004000d4, extendPacket0 0x3c483c4804603c48⟩,
    ⟨extendPacket0 0xa000a0009800a8, extendPacket0 0x410041003fd03e80⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb100b100190002, extendPacket0 0x1000100010006, extendPacket0 0x144114410a410606⟩,
      ⟨extendPacket0 0x120012001600a8, extendPacket0 0xa000a000a0020, extendPacket0 0x66006600a0a1e00⟩,
      ⟨extendPacket0 0xd000d000f00aa, extendPacket0 0x150015000b0026, extendPacket0 0x12211221004b1806⟩], [
      ⟨0, 1, extendPacket0 0x1c181c1808131680⟩,
      ⟨0, 2, extendPacket0 0x26b026b00001402⟩,
      ⟨0, 3, extendPacket0 0x440044002190000⟩,
      ⟨0, 4, extendPacket0 0x1801180100000000⟩,
      ⟨0, 5, extendPacket0 0x654⟩,
      ⟨1, 2, extendPacket0 0x1039103900000609⟩,
      ⟨1, 3, extendPacket0 0x24d024d0a750000⟩,
      ⟨1, 5, extendPacket0 0xa0a⟩,
      ⟨2, 3, extendPacket0 0x26b026b00000000⟩,
      ⟨2, 4, extendPacket0 0x232023200000c03⟩,
      ⟨2, 5, extendPacket0 0x5d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807
