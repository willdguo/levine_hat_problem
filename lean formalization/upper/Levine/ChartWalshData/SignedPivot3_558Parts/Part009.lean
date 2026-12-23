import Levine.ChartWalshData.SignedPivot3_558Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 7 2 [0xe000e000a0006], 6, ![
    ⟨extendPacket5 0x11001100110011, extendPacket5 0x5541554155415541⟩,
    ⟨extendPacket5 0x6a006a00740016, extendPacket5 0x3a823a825b081e0a⟩,
    ⟨extendPacket5 0x7c007c006a0008, extendPacket5 0x248824883a827f80⟩,
    ⟨extendPacket5 0x20002000200020, extendPacket5 0x144014401440144⟩,
    ⟨extendPacket5 0x30003000300030, extendPacket5 0x150015001500150⟩,
    ⟨extendPacket5 0x40004000400040, extendPacket5 0x2220222022202220⟩], [
    ⟨16, [
      ⟨extendPacket5 0x6000600110011, extendPacket5 0x1e001e00010001, extendPacket5 0x140a140a14411441⟩,
      ⟨extendPacket5 0x17001700310031, extendPacket5 0x1f001f00090009, extendPacket5 0x4803480350055005⟩,
      ⟨extendPacket5 0x2a002a00210021, extendPacket5 0x22002200110011, extendPacket5 0x8a208a244114411⟩,
      ⟨extendPacket5 0x1b001b00010001, extendPacket5 0x2b002b00190019, extendPacket5 0x483048300550055⟩,
      ⟨extendPacket5 0xd000d00110011, extendPacket5 0x2d002d00010001, extendPacket5 0x5028502800000000⟩], [
      ⟨0, 1, extendPacket5 0x5aa85aa800000000⟩,
      ⟨0, 2, extendPacket5 0x409040900000000⟩,
      ⟨0, 3, extendPacket5 0x50025002⟩,
      ⟨0, 4, extendPacket5 0x540b540b44084402⟩,
      ⟨0, 5, extendPacket5 0x5629562900000000⟩,
      ⟨1, 2, extendPacket5 0x2828282800000000⟩,
      ⟨1, 3, extendPacket5 0xaaa0aaa00000000⟩,
      ⟨1, 4, extendPacket5 0x888088800000000⟩,
      ⟨1, 5, extendPacket5 0x2828282800000000⟩,
      ⟨2, 4, extendPacket5 0x8a008a00000000⟩,
      ⟨2, 5, extendPacket5 0x202a202a00000000⟩,
      ⟨3, 4, extendPacket5 0x550055⟩,
      ⟨3, 5, extendPacket5 0x222022200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x110011001e0007, extendPacket5 0x1000100060003, extendPacket5 0x14411441208a0303⟩,
      ⟨extendPacket5 0x310031000f0008, extendPacket5 0x9000900070004, extendPacket5 0x5005500530480780⟩,
      ⟨extendPacket5 0x210021002a000f, extendPacket5 0x11001100240007, extendPacket5 0x4411441108a20483⟩,
      ⟨extendPacket5 0x1000100140007, extendPacket5 0x190019002a0003, extendPacket5 0x55005518600000⟩], [
      ⟨0, 1, extendPacket5 0x14807b4⟩,
      ⟨0, 2, extendPacket5 0x307c0195⟩,
      ⟨0, 3, extendPacket5 0x5002500201480000⟩,
      ⟨0, 4, extendPacket5 0x4408440800000000⟩,
      ⟨0, 5, extendPacket5 0x105e0000⟩,
      ⟨1, 2, extendPacket5 0xaa202a2⟩,
      ⟨1, 3, extendPacket5 0x1b630000⟩,
      ⟨1, 5, extendPacket5 0xa200000⟩,
      ⟨2, 5, extendPacket5 0xaa20000⟩,
      ⟨3, 4, extendPacket5 0x55005500000000⟩,
      ⟨3, 5, extendPacket5 0x22a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x160016001f0006, extendPacket5 0x60006001f001a, extendPacket5 0x1e001e0030030606⟩,
      ⟨extendPacket5 0x7000700050018, extendPacket5 0x70007002b001c, extendPacket5 0x348034828050780⟩,
      ⟨extendPacket5 0xa000a000a000e, extendPacket5 0x2a002a002c001e, extendPacket5 0x1860186018060186⟩,
      ⟨extendPacket5 0x1c001c001f0006, extendPacket5 0x2c002c001f001a, extendPacket5 0x528052800000000⟩], [
      ⟨0, 1, extendPacket5 0x7b407b41b3607b4⟩,
      ⟨0, 2, extendPacket5 0x10dc10dc027f0674⟩,
      ⟨0, 3, extendPacket5 0x154a154a11160000⟩,
      ⟨0, 4, extendPacket5 0x100b0000⟩,
      ⟨0, 5, extendPacket5 0x154a154a100b0000⟩,
      ⟨1, 2, extendPacket5 0x282828282a0202a2⟩,
      ⟨1, 3, extendPacket5 0x888088811160000⟩,
      ⟨1, 5, extendPacket5 0x282828282a020000⟩,
      ⟨2, 3, extendPacket5 0x8a008a00550055⟩,
      ⟨2, 4, extendPacket5 0x20220000⟩,
      ⟨2, 5, extendPacket5 0x202a202a2a020000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1a001a000e0016, extendPacket5 0x320032001e0002, extendPacket5 0x18601860001e140a⟩,
      ⟨extendPacket5 0xc000c0004001e, extendPacket5 0x34003400320006, extendPacket5 0x66006606018410a⟩,
      ⟨extendPacket5 0x4a004a003e0017, extendPacket5 0xa000a000e001b, extendPacket5 0x1806180660060303⟩,
      ⟨extendPacket5 0x360036000e001f, extendPacket5 0xe000e001e001f, extendPacket5 0x606060600000483⟩,
      ⟨extendPacket5 0x1a001a000e0028, extendPacket5 0x320032001e000c, extendPacket5 0x5280⟩], [
      ⟨0, 1, extendPacket5 0x45c045c000052a0⟩,
      ⟨0, 2, extendPacket5 0x405c1595⟩,
      ⟨0, 3, extendPacket5 0x140a140a514a5002⟩,
      ⟨0, 4, extendPacket5 0x140a140a514a0000⟩,
      ⟨0, 5, extendPacket5 0x140a140a405c0000⟩,
      ⟨1, 2, extendPacket5 0x2220222220802a8⟩,
      ⟨1, 3, extendPacket5 0xa200a2013690621⟩,
      ⟨1, 4, extendPacket5 0xa200a2011430621⟩,
      ⟨1, 5, extendPacket5 0xa200a2022080000⟩,
      ⟨2, 3, extendPacket5 0x55005522080362⟩,
      ⟨2, 4, extendPacket5 0x207701c0⟩,
      ⟨2, 5, extendPacket5 0x222022222080000⟩,
      ⟨3, 4, extendPacket5 0x550000⟩,
      ⟨4, 5, extendPacket5 0x550000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 558 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 558 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 558 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558
