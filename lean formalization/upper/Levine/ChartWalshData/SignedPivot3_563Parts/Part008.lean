import Levine.ChartWalshData.SignedPivot3_563Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_563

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

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x110006, 0x7e0069], 5, ![
    ⟨extendPacket4 0x420016, extendPacket4 0x44021e0a⟩,
    ⟨extendPacket4 0x6c0019, extendPacket4 0x24d82ac1⟩,
    ⟨extendPacket4 0x190028, extendPacket4 0x2ac17ec4⟩,
    ⟨extendPacket4 0x280038, extendPacket4 0x7ec47ed0⟩,
    ⟨extendPacket4 0x600060, extendPacket4 0x23202320⟩], [
    ⟨16, [
      ⟨extendPacket4 0x190016, extendPacket4 0x40001, extendPacket4 0x2a80140a⟩,
      ⟨extendPacket4 0x60031, extendPacket4 0xb0006, extendPacket4 0xa0a5005⟩,
      ⟨extendPacket4 0x1f0021, extendPacket4 0xf000a, extendPacket4 0x4834411⟩,
      ⟨extendPacket4 0x150006, extendPacket4 0x16000d, extendPacket4 0x2409001e⟩], [
      ⟨0, 1, extendPacket4 0x44c81400⟩,
      ⟨0, 2, extendPacket4 0xe63127e⟩,
      ⟨0, 3, extendPacket4 0x67e⟩,
      ⟨1, 2, extendPacket4 0x8480237⟩,
      ⟨1, 3, extendPacket4 0x44c80237⟩,
      ⟨1, 4, extendPacket4 0x264b0000⟩,
      ⟨2, 3, extendPacket4 0xe634014⟩,
      ⟨2, 4, extendPacket4 0x4d0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 563 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 563 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 563 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563
