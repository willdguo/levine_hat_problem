import Levine.ChartWalshData.SignedPivot4_119Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 119 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119


namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 119 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119


namespace Levine.ChartWalshPrice.SignedPivot4_119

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

end Levine.ChartWalshPrice.SignedPivot4_119


namespace Levine.ChartWalshPrice.SignedPivot4_119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x46], 7, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0xd2, extendPacket1 0x4922⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x5180⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x10⟩,
    ⟨extendPacket1 0x64, extendPacket1 0x7928⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31, extendPacket1 0x1, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x3e, extendPacket1 0x26, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x27, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x468a⟩,
      ⟨0, 2, extendPacket1 0x5002⟩,
      ⟨0, 5, extendPacket1 0x5788⟩,
      ⟨1, 2, extendPacket1 0x1b08⟩,
      ⟨2, 6, extendPacket1 0xc0b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5a, extendPacket1 0x6, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x4b, extendPacket1 0x17, extendPacket1 0x8a2⟩], [
      ⟨0, 1, extendPacket1 0x1b22⟩,
      ⟨0, 2, extendPacket1 0x78a⟩,
      ⟨1, 2, extendPacket1 0x1b08⟩,
      ⟨1, 4, extendPacket1 0xbab⟩,
      ⟨2, 4, extendPacket1 0x18b⟩,
      ⟨2, 6, extendPacket1 0xc0b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_119
