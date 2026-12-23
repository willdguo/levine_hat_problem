import Levine.ChartWalshData.SignedPivot5_2727Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0xbe], 8, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x5401⟩,
    ⟨extendPacket4 0x162, extendPacket4 0x7002⟩,
    ⟨extendPacket4 0xf4, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x1604⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x110⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x120⟩,
    ⟨extendPacket4 0x140, extendPacket4 0x1640⟩,
    ⟨extendPacket4 0x188, extendPacket4 0x6880⟩], [
    ⟨16, [
      ⟨extendPacket4 0x25, extendPacket4 0x5, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x47, extendPacket4 0xf, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x5481⟩,
      ⟨0, 2, extendPacket4 0x1c82⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨0, 7, extendPacket4 0x584c⟩,
      ⟨1, 2, extendPacket4 0x138⟩,
      ⟨1, 3, extendPacket4 0x5481⟩,
      ⟨1, 7, extendPacket4 0x584c⟩,
      ⟨2, 3, extendPacket4 0x1dba⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0x11, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x1b, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x445⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨1, 3, extendPacket4 0x5481⟩,
      ⟨1, 4, extendPacket4 0x138⟩,
      ⟨3, 4, extendPacket4 0x138⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc2, extendPacket4 0x2a, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x2b, extendPacket4 0x2222⟩], [
      ⟨0, 1, extendPacket4 0x140a⟩,
      ⟨0, 2, extendPacket4 0x21b2⟩,
      ⟨0, 3, extendPacket4 0x5280⟩,
      ⟨0, 5, extendPacket4 0x138⟩,
      ⟨1, 3, extendPacket4 0x5481⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2727 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2727 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2727 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727
