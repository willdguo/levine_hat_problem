import Levine.ChartWalshData.SignedPivot3_592Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x59003e], 6, ![
    ⟨extendPacket4 0x220059, extendPacket4 0x67220481⟩,
    ⟨extendPacket4 0x3c0022, extendPacket4 0x6a86722⟩,
    ⟨extendPacket4 0x59003c, extendPacket4 0x48106a8⟩,
    ⟨extendPacket4 0x680068, extendPacket4 0x50845084⟩,
    ⟨extendPacket4 0x700070, extendPacket4 0x2f102f10⟩,
    ⟨extendPacket4 0x480040, extendPacket4 0x51c02e40⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3c003c, extendPacket4 0x20004, extendPacket4 0x2a802a8⟩,
      ⟨extendPacket4 0x1e001e, extendPacket4 0x30006, extendPacket4 0x61806180⟩,
      ⟨extendPacket4 0x310031, extendPacket4 0xc0009, extendPacket4 0x50055005⟩,
      ⟨extendPacket4 0x130013, extendPacket4 0xd000b, extendPacket4 0x33003300⟩,
      ⟨extendPacket4 0xd000d, extendPacket4 0xe000d, extendPacket4 0x2d002d⟩], [
      ⟨0, 1, extendPacket4 0x27412330⟩,
      ⟨0, 2, extendPacket4 0x67e0008d⟩,
      ⟨0, 3, extendPacket4 0x735844d0⟩,
      ⟨1, 2, extendPacket4 0x41b6391⟩,
      ⟨1, 3, extendPacket4 0x406c7769⟩,
      ⟨2, 3, extendPacket4 0x8d⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x52000b, extendPacket4 0x110013, extendPacket4 0x48300891⟩,
      ⟨extendPacket4 0x110015, extendPacket4 0x240015, extendPacket4 0x41410909⟩,
      ⟨extendPacket4 0x1a0018, extendPacket4 0x310018, extendPacket4 0x8a20780⟩,
      ⟨extendPacket4 0x90006, extendPacket4 0x3c001e, extendPacket4 0x2d00618⟩,
      ⟨extendPacket4 0x17000b, extendPacket4 0x3f0013, extendPacket4 0x3030000⟩], [
      ⟨0, 1, extendPacket4 0x43c34199⟩,
      ⟨0, 2, extendPacket4 0x41f3045b⟩,
      ⟨0, 3, extendPacket4 0x56344d0⟩,
      ⟨0, 4, extendPacket4 0x411404d6⟩,
      ⟨0, 5, extendPacket4 0x40a10000⟩,
      ⟨1, 2, extendPacket4 0xe70348⟩,
      ⟨1, 3, extendPacket4 0x40a10471⟩,
      ⟨1, 4, extendPacket4 0xc21⟩,
      ⟨2, 3, extendPacket4 0x41b002a⟩,
      ⟨2, 4, extendPacket4 0x19f08f7⟩,
      ⟨3, 4, extendPacket4 0x1520112⟩,
      ⟨3, 5, extendPacket4 0x1520000⟩,
      ⟨4, 5, extendPacket4 0x8dd0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb0019, extendPacket4 0x150021, extendPacket4 0x8912a80⟩,
      ⟨extendPacket4 0x150007, extendPacket4 0x160027, extendPacket4 0x9090348⟩,
      ⟨extendPacket4 0x18000a, extendPacket4 0x18002a, extendPacket4 0x78001e0⟩,
      ⟨extendPacket4 0x60014, extendPacket4 0x1b002c, extendPacket4 0x6182828⟩], [
      ⟨0, 1, extendPacket4 0x445d67e0⟩,
      ⟨0, 2, extendPacket4 0xcd002a⟩,
      ⟨0, 3, extendPacket4 0x44d0⟩,
      ⟨0, 4, extendPacket4 0xa200c86⟩,
      ⟨0, 5, extendPacket4 0x25a⟩,
      ⟨1, 2, extendPacket4 0xcd2078⟩,
      ⟨1, 3, extendPacket4 0x408b2679⟩,
      ⟨1, 4, extendPacket4 0xb720c21⟩,
      ⟨1, 5, extendPacket4 0xa20⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x15209e5⟩,
      ⟨2, 5, extendPacket4 0x270⟩,
      ⟨3, 4, extendPacket4 0x1520942⟩,
      ⟨3, 5, extendPacket4 0x25a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf0012, extendPacket4 0x270032, extendPacket4 0x4c84242⟩,
      ⟨extendPacket4 0x2000c, extendPacket4 0x290034, extendPacket4 0x6600348⟩,
      ⟨extendPacket4 0x1c0001, extendPacket4 0x2a0039, extendPacket4 0x2a84141⟩,
      ⟨extendPacket4 0xf001f, extendPacket4 0x27003f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x43e9454f⟩,
      ⟨0, 2, extendPacket4 0x178045b⟩,
      ⟨0, 3, extendPacket4 0x5490000⟩,
      ⟨1, 2, extendPacket4 0x4fc079e⟩,
      ⟨1, 3, extendPacket4 0x408b41b3⟩,
      ⟨1, 5, extendPacket4 0x1520000⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x1520000⟩,
      ⟨3, 5, extendPacket4 0x1520000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x56007b, extendPacket4 0x230003, extendPacket4 0x30482121⟩,
      ⟨extendPacket4 0x40054, extendPacket4 0x32000c, extendPacket4 0x78784224⟩,
      ⟨extendPacket4 0x220076, extendPacket4 0x1000e, extendPacket4 0x4422210c⟩,
      ⟨extendPacket4 0x6e0037, extendPacket4 0x130017, extendPacket4 0xc124209⟩], [
      ⟨0, 1, extendPacket4 0x44ba6224⟩,
      ⟨0, 2, extendPacket4 0x45b⟩,
      ⟨0, 3, extendPacket4 0x10890000⟩,
      ⟨0, 4, extendPacket4 0x6c5f0549⟩,
      ⟨0, 5, extendPacket4 0x406c0000⟩,
      ⟨1, 2, extendPacket4 0x2531⟩,
      ⟨1, 3, extendPacket4 0x631c⟩,
      ⟨1, 4, extendPacket4 0x2a462d⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨3, 4, extendPacket4 0x10890000⟩,
      ⟨4, 5, extendPacket4 0x8dd0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7b0052, extendPacket4 0x50012, extendPacket4 0x21214830⟩,
      ⟨extendPacket4 0x540022, extendPacket4 0xa0002, extendPacket4 0x42244422⟩,
      ⟨extendPacket4 0x76006e, extendPacket4 0xb0016, extendPacket4 0x210c0c12⟩,
      ⟨extendPacket4 0x370052, extendPacket4 0x170012, extendPacket4 0x42090000⟩], [
      ⟨0, 1, extendPacket4 0x26f405c4⟩,
      ⟨0, 2, extendPacket4 0x67e00000⟩,
      ⟨0, 3, extendPacket4 0x631c0000⟩,
      ⟨0, 4, extendPacket4 0x406c05c4⟩,
      ⟨1, 2, extendPacket4 0x41b04d6⟩,
      ⟨1, 3, extendPacket4 0x2a0000⟩,
      ⟨1, 4, extendPacket4 0x3af4006⟩,
      ⟨2, 4, extendPacket4 0xcd08f7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 592 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 592 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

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

end Levine.ChartWalshPrice.SignedPivot3_592
