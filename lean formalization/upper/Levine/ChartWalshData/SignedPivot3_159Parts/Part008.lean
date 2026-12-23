import Levine.ChartWalshData.SignedPivot3_159Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x6f0062], 6, ![
    ⟨extendPacket4 0x310071, extendPacket4 0x54015061⟩,
    ⟨extendPacket4 0x520064, extendPacket4 0x62027d48⟩,
    ⟨extendPacket4 0x6c0008, extendPacket4 0x2c87f80⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0x280052, extendPacket4 0x7ed06202⟩,
    ⟨extendPacket4 0x480060, extendPacket4 0x7be00530⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1a0008, extendPacket4 0x220004, extendPacket4 0x8a25280⟩,
      ⟨extendPacket4 0x15001d, extendPacket4 0x250007, extendPacket4 0x9095028⟩,
      ⟨extendPacket4 0x3000c, extendPacket4 0x330026, extendPacket4 0x30302a8⟩,
      ⟨extendPacket4 0xc0008, extendPacket4 0x340004, extendPacket4 0x2a80000⟩], [
      ⟨0, 1, extendPacket4 0x4033519a⟩,
      ⟨0, 2, extendPacket4 0x42090000⟩,
      ⟨0, 4, extendPacket4 0x48030000⟩,
      ⟨0, 5, extendPacket4 0x1e0⟩,
      ⟨1, 2, extendPacket4 0x42b10282⟩,
      ⟨1, 4, extendPacket4 0x48030000⟩,
      ⟨1, 5, extendPacket4 0x1200049⟩,
      ⟨2, 4, extendPacket4 0x8880000⟩,
      ⟨2, 5, extendPacket4 0x1200282⟩,
      ⟨4, 5, extendPacket4 0x1200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xa0015, extendPacket4 0x2a0003, extendPacket4 0x8a22828⟩,
      ⟨extendPacket4 0x50004, extendPacket4 0x2d0022, extendPacket4 0x9092828⟩,
      ⟨extendPacket4 0x130015, extendPacket4 0x3b0003, extendPacket4 0x3030000⟩,
      ⟨extendPacket4 0x1c0015, extendPacket4 0x3c0003, extendPacket4 0x2a80000⟩], [
      ⟨0, 1, extendPacket4 0x4033299a⟩,
      ⟨0, 2, extendPacket4 0x42090000⟩,
      ⟨0, 4, extendPacket4 0x48030000⟩,
      ⟨0, 5, extendPacket4 0x1e0⟩,
      ⟨1, 2, extendPacket4 0x42b10000⟩,
      ⟨1, 4, extendPacket4 0x48030000⟩,
      ⟨1, 5, extendPacket4 0x120284b⟩,
      ⟨2, 4, extendPacket4 0x8880000⟩,
      ⟨2, 5, extendPacket4 0x1200000⟩,
      ⟨4, 5, extendPacket4 0x1200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf0005, extendPacket4 0x7000b, extendPacket4 0x208a2828⟩,
      ⟨extendPacket4 0x190014, extendPacket4 0x11002a, extendPacket4 0x2a802828⟩,
      ⟨extendPacket4 0x160005, extendPacket4 0x16000b, extendPacket4 0xa0a0000⟩], [
      ⟨0, 1, extendPacket4 0x23a299a⟩,
      ⟨0, 2, extendPacket4 0x780000⟩,
      ⟨0, 4, extendPacket4 0x8480000⟩,
      ⟨0, 5, extendPacket4 0x1e0⟩,
      ⟨1, 2, extendPacket4 0x22b00000⟩,
      ⟨1, 4, extendPacket4 0x28020000⟩,
      ⟨1, 5, extendPacket4 0x284b⟩,
      ⟨2, 4, extendPacket4 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1f000d, extendPacket4 0xf000f, extendPacket4 0x208a02a8⟩,
      ⟨extendPacket4 0x9001c, extendPacket4 0x19002e, extendPacket4 0x2a8002a8⟩,
      ⟨extendPacket4 0x6000d, extendPacket4 0x1e000f, extendPacket4 0xa0a0000⟩], [
      ⟨0, 1, extendPacket4 0x23a0198⟩,
      ⟨0, 2, extendPacket4 0x780282⟩,
      ⟨0, 4, extendPacket4 0x8480000⟩,
      ⟨0, 5, extendPacket4 0x1e0⟩,
      ⟨1, 2, extendPacket4 0x22b00000⟩,
      ⟨1, 4, extendPacket4 0x28020000⟩,
      ⟨1, 5, extendPacket4 0x49⟩,
      ⟨2, 4, extendPacket4 0x8880000⟩,
      ⟨2, 5, extendPacket4 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x630018, extendPacket4 0x3000c, extendPacket4 0x30033300⟩,
      ⟨extendPacket4 0x4d0023, extendPacket4 0xd0011, extendPacket4 0x52803003⟩,
      ⟨extendPacket4 0x280047, extendPacket4 0x100013, extendPacket4 0x2a800303⟩,
      ⟨extendPacket4 0x4b0018, extendPacket4 0x13000c, extendPacket4 0x48030000⟩], [
      ⟨0, 1, extendPacket4 0x70303003⟩,
      ⟨0, 2, extendPacket4 0x5280031a⟩,
      ⟨0, 3, extendPacket4 0x500210c0⟩,
      ⟨0, 4, extendPacket4 0x480310c0⟩,
      ⟨1, 2, extendPacket4 0x1111⟩,
      ⟨1, 3, extendPacket4 0x20c3⟩,
      ⟨1, 4, extendPacket4 0x28020353⟩,
      ⟨2, 3, extendPacket4 0x282031a⟩,
      ⟨2, 4, extendPacket4 0x2822208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 159 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 159 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 159 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159
