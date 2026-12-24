import Levine.ChartWalshData.SignedPivot5_3028Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3028 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3028


namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3028 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1a6, 0x1eb], 7, ![
    ⟨extendPacket0 0x139, extendPacket0 0x5081⟩,
    ⟨extendPacket0 0x1a2, extendPacket0 0x1802⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7e84⟩,
    ⟨extendPacket0 0x1bc, extendPacket0 0x7988⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7e90⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x7e20⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x7a40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x9b, extendPacket0 0x3, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xa, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x58, extendPacket0 0x10, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x1e4, extendPacket0 0x18, extendPacket0 0x618⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1e, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x22, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x14d, extendPacket0 0x2d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x4803⟩,
      ⟨0, 2, extendPacket0 0x9d⟩,
      ⟨0, 3, extendPacket0 0x107f⟩,
      ⟨0, 4, extendPacket0 0x40e0⟩,
      ⟨0, 5, extendPacket0 0x107f⟩,
      ⟨1, 2, extendPacket0 0xa97⟩,
      ⟨1, 3, extendPacket0 0x1801⟩,
      ⟨1, 4, extendPacket0 0x87e⟩,
      ⟨1, 5, extendPacket0 0x107f⟩,
      ⟨2, 3, extendPacket0 0x26a1⟩,
      ⟨2, 4, extendPacket0 0x274⟩,
      ⟨2, 5, extendPacket0 0x2a76⟩,
      ⟨3, 5, extendPacket0 0x87e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0x9, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x1a, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x28, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x143, extendPacket0 0x33, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x107f⟩,
      ⟨0, 3, extendPacket0 0x1909⟩,
      ⟨0, 4, extendPacket0 0x107f⟩,
      ⟨0, 5, extendPacket0 0x107f⟩,
      ⟨1, 2, extendPacket0 0x4a9⟩,
      ⟨1, 3, extendPacket0 0x10e2⟩,
      ⟨1, 4, extendPacket0 0x1801⟩,
      ⟨1, 5, extendPacket0 0x107f⟩,
      ⟨2, 4, extendPacket0 0x640⟩,
      ⟨2, 5, extendPacket0 0x640⟩,
      ⟨3, 4, extendPacket0 0x274⟩,
      ⟨3, 5, extendPacket0 0x37c⟩,
      ⟨4, 5, extendPacket0 0x274⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x4, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x56, extendPacket0 0xe, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x26, extendPacket0 0x1806⟩], [
      ⟨1, 2, extendPacket0 0x4a9⟩,
      ⟨1, 3, extendPacket0 0x8e3⟩,
      ⟨1, 5, extendPacket0 0x120b⟩,
      ⟨2, 3, extendPacket0 0x434⟩,
      ⟨2, 5, extendPacket0 0x9d⟩,
      ⟨3, 5, extendPacket0 0xa97⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3028


namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3028 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3028 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3028


namespace Levine.ChartWalshPrice.SignedPivot5_3028

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3028 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3028
