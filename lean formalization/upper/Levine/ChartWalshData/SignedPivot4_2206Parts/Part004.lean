import Levine.ChartWalshData.SignedPivot4_2206Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2206 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206


namespace Levine.ChartWalshPrice.SignedPivot4_2206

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

end Levine.ChartWalshPrice.SignedPivot4_2206


namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x110021], 7, ![
    ⟨extendPacket1 0x620082, extendPacket1 0x67020642⟩,
    ⟨extendPacket1 0xa40094, extendPacket1 0x18181848⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0xf100c0, extendPacket1 0x34016104⟩,
    ⟨extendPacket1 0xc000f1, extendPacket1 0x61043401⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x1200120⟩,
    ⟨extendPacket1 0xe000d0, extendPacket1 0x61406110⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22004a, extendPacket1 0x21000d, extendPacket1 0x22221806⟩,
      ⟨extendPacket1 0x240048, extendPacket1 0x320024, extendPacket1 0x48307800⟩,
      ⟨extendPacket1 0x2c0002, extendPacket1 0x360029, extendPacket1 0x1980066⟩,
      ⟨extendPacket1 0x4e0014, extendPacket1 0x37002a, extendPacket1 0x208a6060⟩,
      ⟨extendPacket1 0x13004a, extendPacket1 0x39000d, extendPacket1 0x3030000⟩,
      ⟨extendPacket1 0x1b004a, extendPacket1 0x3d000d, extendPacket1 0x48030000⟩], [
      ⟨0, 1, extendPacket1 0x716e0a40⟩,
      ⟨0, 2, extendPacket1 0x6dec0537⟩,
      ⟨0, 3, extendPacket1 0x57a80601⟩,
      ⟨0, 4, extendPacket1 0x23a31688⟩,
      ⟨0, 5, extendPacket1 0x21210336⟩,
      ⟨1, 2, extendPacket1 0x9766337⟩,
      ⟨1, 3, extendPacket1 0x1801⟩,
      ⟨1, 5, extendPacket1 0x1e619b5⟩,
      ⟨2, 3, extendPacket1 0xc0b4216⟩,
      ⟨2, 4, extendPacket1 0x2720⟩,
      ⟨2, 5, extendPacket1 0x2217⟩,
      ⟨3, 4, extendPacket1 0x25a2⟩,
      ⟨3, 5, extendPacket1 0x2095⟩,
      ⟨4, 5, extendPacket1 0x21210000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa20042, extendPacket1 0x110009, extendPacket1 0x6060606⟩,
      ⟨extendPacket1 0x60031, extendPacket1 0x130018, extendPacket1 0xa0a0505⟩,
      ⟨extendPacket1 0xe0027, extendPacket1 0x17001b, extendPacket1 0x210c0303⟩,
      ⟨extendPacket1 0x310042, extendPacket1 0x180009, extendPacket1 0x5050000⟩,
      ⟨extendPacket1 0x390042, extendPacket1 0x1c0009, extendPacket1 0x28050000⟩], [
      ⟨0, 1, extendPacket1 0x3ba20483⟩,
      ⟨0, 2, extendPacket1 0x5650000⟩,
      ⟨0, 3, extendPacket1 0x31a801b4⟩,
      ⟨0, 4, extendPacket1 0x483⟩,
      ⟨1, 2, extendPacket1 0x96e0336⟩,
      ⟨1, 4, extendPacket1 0x1e60483⟩,
      ⟨2, 3, extendPacket1 0xc0b0000⟩,
      ⟨2, 4, extendPacket1 0x336⟩,
      ⟨3, 4, extendPacket1 0x1b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x480016, extendPacket1 0x240003, extendPacket1 0x5280140a⟩,
      ⟨extendPacket1 0x2a001e, extendPacket1 0x250007, extendPacket1 0x1980208a⟩,
      ⟨extendPacket1 0x15002f, extendPacket1 0x2a001f, extendPacket1 0x9093480⟩,
      ⟨extendPacket1 0x1d0016, extendPacket1 0x2e0003, extendPacket1 0x42090000⟩], [
      ⟨0, 1, extendPacket1 0x42441e00⟩,
      ⟨0, 2, extendPacket1 0xded0c0b⟩,
      ⟨0, 3, extendPacket1 0x57a802c8⟩,
      ⟨0, 4, extendPacket1 0x1440⟩,
      ⟨1, 2, extendPacket1 0x96e120b⟩,
      ⟨1, 3, extendPacket1 0x10c3⟩,
      ⟨1, 4, extendPacket1 0x1440⟩,
      ⟨2, 3, extendPacket1 0xc0b0282⟩,
      ⟨2, 4, extendPacket1 0x1b4⟩,
      ⟨3, 4, extendPacket1 0x25a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008, extendPacket1 0x40004, extendPacket1 0x33002a80⟩,
      ⟨extendPacket1 0x370039, extendPacket1 0xb001c, extendPacket1 0x3032a80⟩,
      ⟨extendPacket1 0x3f0008, extendPacket1 0xf0004, extendPacket1 0x30030000⟩], [
      ⟨0, 1, extendPacket1 0x3f210000⟩,
      ⟨0, 2, extendPacket1 0xf6f0000⟩,
      ⟨0, 3, extendPacket1 0x272004c9⟩,
      ⟨0, 4, extendPacket1 0x2c8⟩,
      ⟨1, 3, extendPacket1 0x1c8208c2⟩,
      ⟨1, 4, extendPacket1 0x8c2⟩,
      ⟨2, 3, extendPacket1 0xc0b0282⟩,
      ⟨2, 4, extendPacket1 0x1b4⟩,
      ⟨3, 4, extendPacket1 0x25a2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206


namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2206 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2206 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206
