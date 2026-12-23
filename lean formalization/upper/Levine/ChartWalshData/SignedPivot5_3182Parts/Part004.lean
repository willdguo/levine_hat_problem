import Levine.ChartWalshData.SignedPivot5_3182Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3182 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3182 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3182 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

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

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x199], 8, ![
    ⟨extendPacket1 0x62, extendPacket1 0x6702⟩,
    ⟨extendPacket1 0x174, extendPacket1 0x1908⟩,
    ⟨extendPacket1 0x1f1, extendPacket1 0x3001⟩,
    ⟨extendPacket1 0x1c0, extendPacket1 0x6504⟩,
    ⟨extendPacket1 0xd0, extendPacket1 0x510⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x120⟩,
    ⟨extendPacket1 0x1e0, extendPacket1 0x6540⟩,
    ⟨extendPacket1 0x108, extendPacket1 0x1f80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x37, extendPacket1 0x17, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x21, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x1b1, extendPacket1 0x24, extendPacket1 0x2121⟩], [
      ⟨0, 1, extendPacket1 0x2613⟩,
      ⟨0, 2, extendPacket1 0x233b⟩,
      ⟨0, 4, extendPacket1 0x282⟩,
      ⟨0, 5, extendPacket1 0x233b⟩,
      ⟨1, 2, extendPacket1 0x2047⟩,
      ⟨1, 4, extendPacket1 0x15a1⟩,
      ⟨2, 4, extendPacket1 0x1089⟩,
      ⟨2, 5, extendPacket1 0x21b9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182
