import Levine.ChartWalshData.SignedPivot4_858Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 858 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858


namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 858 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x61, 0x82, 0x34], 5, ![
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x164⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7918⟩,
    ⟨extendPacket0 0xf2, extendPacket0 0x922⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x1, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x14, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0xcb, extendPacket0 0x15, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x528⟩,
      ⟨0, 2, extendPacket0 0x4209⟩,
      ⟨0, 4, extendPacket0 0x4b2a⟩,
      ⟨1, 2, extendPacket0 0x528⟩,
      ⟨2, 4, extendPacket0 0x8ac⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x25, extendPacket0 0xe, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0xf, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x26⟩,
      ⟨0, 2, extendPacket0 0x905⟩,
      ⟨0, 3, extendPacket0 0x50e⟩,
      ⟨2, 3, extendPacket0 0xd84⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858


namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 858 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 858 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858


namespace Levine.ChartWalshPrice.SignedPivot4_858

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 858 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_858
