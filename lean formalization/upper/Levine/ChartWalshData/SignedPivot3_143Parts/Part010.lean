import Levine.ChartWalshData.SignedPivot3_143Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 7 1 [0x1b0015], 6, ![
    ⟨extendPacket6 0x710036, extendPacket6 0x42211e6a⟩,
    ⟨extendPacket6 0x240071, extendPacket6 0x78084221⟩,
    ⟨extendPacket6 0x120048, extendPacket6 0x66626880⟩,
    ⟨extendPacket6 0x580034, extendPacket6 0x6884780c⟩,
    ⟨extendPacket6 0x200020, extendPacket6 0x700070⟩,
    ⟨extendPacket6 0x400040, extendPacket6 0x17001700⟩], [
    ⟨16, [
      ⟨extendPacket6 0x40002, extendPacket6 0x120009, extendPacket6 0x782222⟩,
      ⟨extendPacket6 0x160019, extendPacket6 0x160016, extendPacket6 0xa0a2211⟩,
      ⟨extendPacket6 0x9001b, extendPacket6 0x19001f, extendPacket6 0xa410033⟩,
      ⟨extendPacket6 0x1b0002, extendPacket6 0x1d0009, extendPacket6 0x330000⟩], [
      ⟨0, 1, extendPacket6 0x63024b33⟩,
      ⟨0, 2, extendPacket6 0x235f4b33⟩,
      ⟨0, 3, extendPacket6 0x4b002b01⟩,
      ⟨0, 4, extendPacket6 0x3300bb6⟩,
      ⟨1, 2, extendPacket6 0x85e2802⟩,
      ⟨1, 3, extendPacket6 0x48030033⟩,
      ⟨1, 4, extendPacket6 0x330000⟩,
      ⟨2, 3, extendPacket6 0x522802⟩,
      ⟨2, 4, extendPacket6 0x3302802⟩,
      ⟨3, 4, extendPacket6 0x330033⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x120011, extendPacket6 0x40032, extendPacket6 0x42421111⟩,
      ⟨extendPacket6 0xd001e, extendPacket6 0xb0035, extendPacket6 0x42092112⟩,
      ⟨extendPacket6 0x1f0013, extendPacket6 0xf003b, extendPacket6 0x4b3003⟩], [
      ⟨0, 1, extendPacket6 0x2b324b33⟩,
      ⟨0, 2, extendPacket6 0x235f4b33⟩,
      ⟨0, 3, extendPacket6 0x4b0019b3⟩,
      ⟨0, 4, extendPacket6 0x330⟩,
      ⟨0, 5, extendPacket6 0x330⟩,
      ⟨1, 2, extendPacket6 0x406e2802⟩,
      ⟨1, 3, extendPacket6 0x33⟩,
      ⟨1, 4, extendPacket6 0x330⟩,
      ⟨1, 5, extendPacket6 0x330⟩,
      ⟨2, 3, extendPacket6 0x522802⟩,
      ⟨2, 4, extendPacket6 0x33⟩,
      ⟨2, 5, extendPacket6 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x63000f, extendPacket6 0x50007, extendPacket6 0x24421089⟩,
      ⟨extendPacket6 0x15000d, extendPacket6 0x23000e, extendPacket6 0x24091089⟩,
      ⟨extendPacket6 0x7000f, extendPacket6 0x270007, extendPacket6 0x4b0000⟩], [
      ⟨0, 1, extendPacket6 0x4085⟩,
      ⟨0, 2, extendPacket6 0x6016889⟩,
      ⟨0, 3, extendPacket6 0x3939⟩,
      ⟨0, 5, extendPacket6 0x460e0000⟩,
      ⟨1, 2, extendPacket6 0x255e0000⟩,
      ⟨1, 3, extendPacket6 0x33⟩,
      ⟨1, 5, extendPacket6 0x60010000⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x6530000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x240014, extendPacket6 0x20018, extendPacket6 0x78004848⟩,
      ⟨extendPacket6 0x180007, extendPacket6 0x280023, extendPacket6 0x78004848⟩], [
      ⟨0, 1, extendPacket6 0x4b004830⟩,
      ⟨0, 3, extendPacket6 0x4b0008e9⟩,
      ⟨0, 4, extendPacket6 0x8e9⟩,
      ⟨0, 5, extendPacket6 0x8e9⟩,
      ⟨1, 3, extendPacket6 0x280240b8⟩,
      ⟨1, 4, extendPacket6 0x40e4⟩,
      ⟨1, 5, extendPacket6 0x7a0640b6⟩,
      ⟨3, 5, extendPacket6 0x120b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x110016, extendPacket6 0x310011, extendPacket6 0x11111e00⟩,
      ⟨extendPacket6 0x30008, extendPacket6 0x350024, extendPacket6 0x11111e00⟩], [
      ⟨0, 1, extendPacket6 0x60324684⟩,
      ⟨0, 2, extendPacket6 0x66615f04⟩,
      ⟨0, 4, extendPacket6 0x3621f81⟩,
      ⟨0, 5, extendPacket6 0x6321cb1⟩,
      ⟨1, 2, extendPacket6 0x51340000⟩,
      ⟨1, 5, extendPacket6 0x632⟩,
      ⟨2, 4, extendPacket6 0x3300000⟩,
      ⟨2, 5, extendPacket6 0x3300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xa0005, extendPacket6 0x2c002a, extendPacket6 0x1e00924⟩,
      ⟨extendPacket6 0x1c000a, extendPacket6 0x3a002d, extendPacket6 0x1e00924⟩], [
      ⟨0, 1, extendPacket6 0x2b320bb8⟩,
      ⟨0, 2, extendPacket6 0x66002b3c⟩,
      ⟨0, 3, extendPacket6 0x4b002084⟩,
      ⟨0, 4, extendPacket6 0x430c0000⟩,
      ⟨0, 5, extendPacket6 0x6320330⟩,
      ⟨1, 2, extendPacket6 0x48510000⟩,
      ⟨1, 3, extendPacket6 0x5183000e⟩,
      ⟨1, 4, extendPacket6 0x48030000⟩,
      ⟨1, 5, extendPacket6 0x3030330⟩,
      ⟨2, 3, extendPacket6 0x888000e⟩,
      ⟨2, 4, extendPacket6 0x610000⟩,
      ⟨2, 5, extendPacket6 0x3300303⟩,
      ⟨3, 4, extendPacket6 0x8880000⟩,
      ⟨3, 5, extendPacket6 0x120b0000⟩,
      ⟨4, 5, extendPacket6 0x3030000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 143 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 143 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143
