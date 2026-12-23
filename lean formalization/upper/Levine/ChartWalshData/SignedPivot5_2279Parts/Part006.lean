import Levine.ChartWalshData.SignedPivot5_2279Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2279 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2279 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2279 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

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

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x1f2, 0x34], 7, ![
    ⟨extendPacket1 0xf1, extendPacket1 0x5001⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x7a80⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x6202⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x54⟩,
    ⟨extendPacket1 0xa4, extendPacket1 0x7c18⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x500⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x5420⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc1, extendPacket1 0x9, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x9, extendPacket1 0xb, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0x12, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x4c8⟩], [
      ⟨0, 1, extendPacket1 0x4823⟩,
      ⟨0, 2, extendPacket1 0x5280⟩,
      ⟨0, 4, extendPacket1 0xdbc⟩,
      ⟨1, 2, extendPacket1 0x7088⟩,
      ⟨1, 3, extendPacket1 0xa4e⟩,
      ⟨1, 4, extendPacket1 0x2096⟩,
      ⟨2, 3, extendPacket1 0x58⟩,
      ⟨2, 4, extendPacket1 0x273c⟩,
      ⟨3, 4, extendPacket1 0xdf8⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc8, extendPacket1 0x2, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x5, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x8b, extendPacket1 0x7, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x3a29⟩,
      ⟨0, 2, extendPacket1 0x5280⟩,
      ⟨1, 2, extendPacket1 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x39, extendPacket1 0x3, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x14, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x17, extendPacket1 0x3480⟩], [
      ⟨0, 1, extendPacket1 0x5002⟩,
      ⟨0, 2, extendPacket1 0x5280⟩,
      ⟨0, 4, extendPacket1 0xda0⟩,
      ⟨1, 2, extendPacket1 0x5280⟩,
      ⟨1, 4, extendPacket1 0xda0⟩,
      ⟨2, 4, extendPacket1 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x22, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x29, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0xc9, extendPacket1 0x2b, extendPacket1 0x891⟩], [
      ⟨0, 1, extendPacket1 0x10a9⟩,
      ⟨0, 4, extendPacket1 0xda0⟩,
      ⟨0, 5, extendPacket1 0x528⟩,
      ⟨1, 3, extendPacket1 0x10a9⟩,
      ⟨1, 4, extendPacket1 0x534⟩,
      ⟨1, 5, extendPacket1 0x528⟩,
      ⟨3, 4, extendPacket1 0xda0⟩,
      ⟨3, 5, extendPacket1 0x528⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279
