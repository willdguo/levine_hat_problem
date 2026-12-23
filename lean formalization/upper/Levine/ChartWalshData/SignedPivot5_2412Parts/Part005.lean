import Levine.ChartWalshData.SignedPivot5_2412Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2412 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2412


namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2412 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xd1, 0x34, 0x1ba], 6, ![
    ⟨extendPacket0 0x7a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x124, extendPacket0 0x1608⟩,
    ⟨extendPacket0 0x178, extendPacket0 0x10c4⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x7710⟩,
    ⟨extendPacket0 0x108, extendPacket0 0x11a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x115, extendPacket0 0x6, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x149, extendPacket0 0xa, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x26, extendPacket0 0xd, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x17, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x4bf⟩,
      ⟨0, 2, extendPacket0 0x218⟩,
      ⟨0, 3, extendPacket0 0x44⟩,
      ⟨1, 2, extendPacket0 0x4610⟩,
      ⟨1, 3, extendPacket0 0x40b7⟩,
      ⟨2, 3, extendPacket0 0x25c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x2, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x139, extendPacket0 0x22, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x24, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x26, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x1480⟩,
      ⟨0, 2, extendPacket0 0x1480⟩,
      ⟨1, 2, extendPacket0 0x419⟩,
      ⟨1, 5, extendPacket0 0x55a0⟩,
      ⟨2, 5, extendPacket0 0x131⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2412


namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2412 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2412 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2412


namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2412 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2412
