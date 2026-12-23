import Levine.ChartWalshData.SignedPivot3_551Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x3a], 6, ![
    ⟨extendPacket4 0x71, extendPacket4 0x4201⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7928⟩,
    ⟨extendPacket4 0x22, extendPacket4 0x6722⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1604⟩,
    ⟨extendPacket4 0x58, extendPacket4 0x6990⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x68c0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x9, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x2c, extendPacket4 0x1144⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x32, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x34, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x3f, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x1221⟩,
      ⟨0, 2, extendPacket4 0x62b⟩,
      ⟨0, 3, extendPacket4 0x406⟩,
      ⟨0, 4, extendPacket4 0x4141⟩,
      ⟨0, 5, extendPacket4 0x207⟩,
      ⟨1, 2, extendPacket4 0x3166⟩,
      ⟨1, 3, extendPacket4 0x4141⟩,
      ⟨1, 4, extendPacket4 0x8a2⟩,
      ⟨1, 5, extendPacket4 0x59c5⟩,
      ⟨2, 3, extendPacket4 0x207⟩,
      ⟨2, 4, extendPacket4 0x1e0⟩,
      ⟨2, 5, extendPacket4 0xd0⟩,
      ⟨3, 4, extendPacket4 0x1ca⟩,
      ⟨3, 5, extendPacket4 0x2d7⟩,
      ⟨4, 5, extendPacket4 0x942⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x21, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x27, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x2a, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x2347⟩,
      ⟨0, 2, extendPacket4 0x207⟩,
      ⟨0, 3, extendPacket4 0x465a⟩,
      ⟨0, 4, extendPacket4 0x1ca⟩,
      ⟨0, 5, extendPacket4 0xd0⟩,
      ⟨1, 2, extendPacket4 0x225d⟩,
      ⟨1, 3, extendPacket4 0x6131⟩,
      ⟨1, 4, extendPacket4 0x2828⟩,
      ⟨1, 5, extendPacket4 0x28f8⟩,
      ⟨2, 3, extendPacket4 0x62b⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x2a⟩,
      ⟨3, 4, extendPacket4 0x1ca⟩,
      ⟨3, 5, extendPacket4 0xd0⟩,
      ⟨4, 5, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x5, extendPacket4 0xb, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x13, extendPacket4 0xd, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x4829⟩,
      ⟨0, 2, extendPacket4 0x4477⟩,
      ⟨0, 3, extendPacket4 0x465a⟩,
      ⟨1, 2, extendPacket4 0x4b1e⟩,
      ⟨1, 3, extendPacket4 0x4829⟩,
      ⟨2, 3, extendPacket4 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d, extendPacket4 0x13, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x15, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x18, extendPacket4 0x1e00⟩], [
      ⟨0, 1, extendPacket4 0x5a22⟩,
      ⟨0, 2, extendPacket4 0x4670⟩,
      ⟨1, 2, extendPacket4 0xb45⟩,
      ⟨1, 3, extendPacket4 0x1a53⟩,
      ⟨1, 4, extendPacket4 0x1e0⟩,
      ⟨2, 3, extendPacket4 0x601⟩,
      ⟨2, 4, extendPacket4 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1, extendPacket4 0x39, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x2, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x3, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x4, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x27, extendPacket4 0xf, extendPacket4 0x4209⟩], [
      ⟨0, 1, extendPacket4 0x733a⟩,
      ⟨0, 2, extendPacket4 0x601⟩,
      ⟨0, 3, extendPacket4 0x405b⟩,
      ⟨0, 4, extendPacket4 0x4346⟩,
      ⟨1, 2, extendPacket4 0x225d⟩,
      ⟨1, 3, extendPacket4 0x534a⟩,
      ⟨1, 4, extendPacket4 0x11c6⟩,
      ⟨1, 5, extendPacket4 0x51b7⟩,
      ⟨2, 3, extendPacket4 0x601⟩,
      ⟨2, 4, extendPacket4 0x601⟩,
      ⟨2, 5, extendPacket4 0x42c⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x53, extendPacket4 0x5, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x74, extendPacket4 0xa, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x11, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x7a, extendPacket4 0x14, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x3f, extendPacket4 0x17, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x858⟩,
      ⟨0, 2, extendPacket4 0x62b⟩,
      ⟨0, 3, extendPacket4 0x465a⟩,
      ⟨0, 4, extendPacket4 0x31d⟩,
      ⟨1, 2, extendPacket4 0xd6e⟩,
      ⟨1, 3, extendPacket4 0x416b⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x601⟩,
      ⟨2, 4, extendPacket4 0x6d1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 551 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 551 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 551 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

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

end Levine.ChartWalshPrice.SignedPivot3_551
