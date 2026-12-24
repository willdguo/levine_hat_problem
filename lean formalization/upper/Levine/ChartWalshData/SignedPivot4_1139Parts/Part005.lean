import Levine.ChartWalshData.SignedPivot4_1139Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1139 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1139 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x32, 0x29], 6, ![
    ⟨extendPacket0 0x84, extendPacket0 0x6348⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x52, extendPacket0 0x6342⟩,
    ⟨extendPacket0 0xf8, extendPacket0 0x61c4⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x520⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1e10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x2, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0xb5, extendPacket0 0x3, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0xd, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x14, extendPacket0 0x2442⟩], [
      ⟨0, 1, extendPacket0 0x750e⟩,
      ⟨0, 2, extendPacket0 0x604f⟩,
      ⟨0, 3, extendPacket0 0x433a⟩,
      ⟨0, 4, extendPacket0 0x2510⟩,
      ⟨1, 2, extendPacket0 0x550⟩,
      ⟨1, 4, extendPacket0 0x51e⟩,
      ⟨2, 3, extendPacket0 0x21a⟩,
      ⟨2, 4, extendPacket0 0x4e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f, extendPacket0 0xf, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x23, extendPacket0 0x16, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xb8, extendPacket0 0x18, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1b, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x3051⟩,
      ⟨0, 2, extendPacket0 0x200e⟩,
      ⟨0, 3, extendPacket0 0x2214⟩,
      ⟨0, 4, extendPacket0 0x47f⟩,
      ⟨1, 2, extendPacket0 0x431⟩,
      ⟨1, 3, extendPacket0 0x105f⟩,
      ⟨1, 4, extendPacket0 0x1420⟩,
      ⟨2, 3, extendPacket0 0x21a⟩,
      ⟨2, 4, extendPacket0 0x4e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1139 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1139 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1139 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139
