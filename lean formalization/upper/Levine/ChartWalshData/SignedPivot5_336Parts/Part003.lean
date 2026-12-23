import Levine.ChartWalshData.SignedPivot5_336Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 336 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 336 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336


namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336


namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 336 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336


namespace Levine.ChartWalshPrice.SignedPivot5_336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 336 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x73], 8, ![
    ⟨extendPacket0 0x1f1, extendPacket0 0x6621⟩,
    ⟨extendPacket0 0x164, extendPacket0 0x4808⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x4c80⟩,
    ⟨extendPacket0 0x12, extendPacket0 0x6662⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x64⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x70⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x300⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x3000⟩], [
    ⟨16, [
      ⟨extendPacket0 0x188, extendPacket0 0x4, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x8c, extendPacket0 0x26, extendPacket0 0x4b0⟩,
      ⟨extendPacket0 0x183, extendPacket0 0x29, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x9e, extendPacket0 0x2e, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x49, extendPacket0 0x35, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x1e4, extendPacket0 0x42, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x43, extendPacket0 0x909⟩], [
      ⟨0, 1, extendPacket0 0x738b⟩,
      ⟨0, 2, extendPacket0 0x780⟩,
      ⟨0, 3, extendPacket0 0x740b⟩,
      ⟨0, 4, extendPacket0 0x7708⟩,
      ⟨0, 5, extendPacket0 0x37⟩,
      ⟨0, 6, extendPacket0 0x303⟩,
      ⟨1, 2, extendPacket0 0x4408⟩,
      ⟨1, 3, extendPacket0 0x408b⟩,
      ⟨1, 4, extendPacket0 0x4803⟩,
      ⟨1, 5, extendPacket0 0x8bf⟩,
      ⟨1, 6, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x483⟩,
      ⟨2, 4, extendPacket0 0x483⟩,
      ⟨2, 5, extendPacket0 0x4b4⟩,
      ⟨3, 5, extendPacket0 0x334⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x38, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x108, extendPacket0 0x44, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x163, extendPacket0 0x49, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x53, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x5e, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x738b⟩,
      ⟨0, 2, extendPacket0 0x7800⟩,
      ⟨0, 3, extendPacket0 0x303⟩,
      ⟨0, 4, extendPacket0 0x303⟩,
      ⟨0, 5, extendPacket0 0x7708⟩,
      ⟨0, 6, extendPacket0 0x743c⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x408b⟩,
      ⟨1, 4, extendPacket0 0x4803⟩,
      ⟨1, 6, extendPacket0 0x303⟩,
      ⟨2, 3, extendPacket0 0x483⟩,
      ⟨2, 4, extendPacket0 0x483⟩,
      ⟨3, 4, extendPacket0 0x303⟩,
      ⟨3, 6, extendPacket0 0x334⟩,
      ⟨4, 6, extendPacket0 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x15, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x18, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x116, extendPacket0 0x2a, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2d, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x4c80⟩,
      ⟨0, 2, extendPacket0 0x473c⟩,
      ⟨0, 3, extendPacket0 0x7e1⟩,
      ⟨0, 4, extendPacket0 0x37⟩,
      ⟨0, 5, extendPacket0 0x355⟩,
      ⟨1, 2, extendPacket0 0x4803⟩,
      ⟨1, 3, extendPacket0 0x37⟩,
      ⟨1, 5, extendPacket0 0x37⟩,
      ⟨2, 3, extendPacket0 0x4b4⟩,
      ⟨2, 4, extendPacket0 0x4b4⟩,
      ⟨2, 5, extendPacket0 0x4b4⟩,
      ⟨3, 4, extendPacket0 0x37⟩,
      ⟨3, 5, extendPacket0 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x95, extendPacket0 0x3, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x11d, extendPacket0 0x7, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x8, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x3300⟩,
      ⟨0, 2, extendPacket0 0x303⟩,
      ⟨0, 3, extendPacket0 0x7708⟩,
      ⟨1, 2, extendPacket0 0x4408⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3b, extendPacket0 0x1d, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x104, extendPacket0 0x22, extendPacket0 0x4830⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x25, extendPacket0 0x891⟩], [
      ⟨0, 2, extendPacket0 0xc3c⟩,
      ⟨0, 3, extendPacket0 0x4469⟩,
      ⟨0, 4, extendPacket0 0x4469⟩,
      ⟨0, 5, extendPacket0 0x443f⟩,
      ⟨1, 2, extendPacket0 0x4803⟩,
      ⟨1, 5, extendPacket0 0x37⟩,
      ⟨2, 3, extendPacket0 0x4b4⟩,
      ⟨2, 4, extendPacket0 0x483⟩,
      ⟨2, 5, extendPacket0 0x4b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7, extendPacket0 0x4b, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x11a, extendPacket0 0x4c, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x111, extendPacket0 0x61, extendPacket0 0x4141⟩], [
      ⟨0, 1, extendPacket0 0x37⟩,
      ⟨0, 2, extendPacket0 0x4b00⟩,
      ⟨0, 3, extendPacket0 0x43bf⟩,
      ⟨0, 5, extendPacket0 0x43e9⟩,
      ⟨0, 6, extendPacket0 0x334⟩,
      ⟨1, 2, extendPacket0 0x4803⟩,
      ⟨1, 3, extendPacket0 0x37⟩,
      ⟨2, 3, extendPacket0 0x56⟩,
      ⟨2, 6, extendPacket0 0x303⟩,
      ⟨3, 5, extendPacket0 0x61⟩,
      ⟨3, 6, extendPacket0 0x334⟩,
      ⟨5, 6, extendPacket0 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x87, extendPacket0 0xb, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x10f, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x4c80⟩,
      ⟨0, 2, extendPacket0 0x4803⟩,
      ⟨1, 2, extendPacket0 0x4408⟩,
      ⟨2, 3, extendPacket0 0x56⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_336
