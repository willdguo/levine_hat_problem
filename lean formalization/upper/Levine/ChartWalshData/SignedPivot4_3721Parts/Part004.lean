import Levine.ChartWalshData.SignedPivot4_3721Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3721 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3721 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xd200d200710061, 0x64007400d200d2], 6, ![
    ⟨extendPacket0 0x91005100b40074, extendPacket0 0x7d41504150087d08⟩,
    ⟨extendPacket0 0x8000800080008, extendPacket0 0x7f807f807f807f80⟩,
    ⟨extendPacket0 0x62006200910062, extendPacket0 0x630263027d416302⟩,
    ⟨extendPacket0 0xe000e000620051, extendPacket0 0x2d642d6463025041⟩,
    ⟨extendPacket0 0x70007400e00070, extendPacket0 0x5707d082d640570⟩,
    ⟨extendPacket0 0xb400b000b000e0, extendPacket0 0x5008287028702d64⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8008200470008, extendPacket0 0x2000c000d0002, extendPacket0 0x66000066004b1e00⟩,
      ⟨extendPacket0 0x71008a004f0016, extendPacket0 0x9000e000f0005, extendPacket0 0x50050066004b1e00⟩,
      ⟨extendPacket0 0x82008200470008, extendPacket0 0xc000c000d0002, extendPacket0 0x606000000000000⟩,
      ⟨extendPacket0 0x13008200470008, extendPacket0 0xd000c000d0002, extendPacket0 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket0 0x664e4150410c1d07⟩,
      ⟨0, 2, extendPacket0 0x37db518c00001f85⟩,
      ⟨0, 3, extendPacket0 0x650e000051850000⟩,
      ⟨1, 2, extendPacket0 0x31550020055031c⟩,
      ⟨1, 3, extendPacket0 0x340003450020000⟩,
      ⟨2, 3, extendPacket0 0x55000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8a000800820047, extendPacket0 0xe00020018000d, extendPacket0 0x1e01e000066004b⟩,
      ⟨extendPacket0 0x1b0016008a004f, extendPacket0 0xf0014001a000f, extendPacket0 0x40a11e000066004b⟩,
      ⟨extendPacket0 0x12000800820047, extendPacket0 0x1400020018000d, extendPacket0 0x4242000000000000⟩,
      ⟨extendPacket0 0x83000800820047, extendPacket0 0x1500020018000d, extendPacket0 0x303000000000000⟩], [
      ⟨0, 1, extendPacket0 0x408b00000000031c⟩,
      ⟨0, 2, extendPacket0 0x282000000000780⟩,
      ⟨0, 3, extendPacket0 0x5063000000000000⟩,
      ⟨0, 4, extendPacket0 0x4149000000000000⟩,
      ⟨1, 2, extendPacket0 0x1b1903500502⟩,
      ⟨1, 3, extendPacket0 0x114b000005020055⟩,
      ⟨1, 4, extendPacket0 0x1d1700340000⟩,
      ⟨2, 3, extendPacket0 0x7800000⟩,
      ⟨2, 4, extendPacket0 0x78000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3721 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3721 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721
