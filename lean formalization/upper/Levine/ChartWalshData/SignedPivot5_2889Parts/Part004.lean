import Levine.ChartWalshData.SignedPivot5_2889Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2889 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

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

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x7e], 8, ![
    ⟨extendPacket1 0x1d1, extendPacket1 0x2801⟩,
    ⟨extendPacket1 0xa2, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0x74, extendPacket1 0x7908⟩,
    ⟨extendPacket1 0x160, extendPacket1 0x7b24⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x30⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x7a40⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x7880⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x7c00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x173, extendPacket1 0x3, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x13, extendPacket1 0xb, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x44, extendPacket1 0x14, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x6ccc⟩,
      ⟨0, 2, extendPacket1 0x15c0⟩,
      ⟨0, 3, extendPacket1 0xdc1⟩,
      ⟨1, 2, extendPacket1 0x75c1⟩,
      ⟨1, 3, extendPacket1 0x25c3⟩,
      ⟨1, 4, extendPacket1 0x6001⟩,
      ⟨2, 3, extendPacket1 0x1801⟩,
      ⟨2, 4, extendPacket1 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2889 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2889 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889
