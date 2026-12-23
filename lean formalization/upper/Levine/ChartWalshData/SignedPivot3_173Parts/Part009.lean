import Levine.ChartWalshData.SignedPivot3_173Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x3a0074], 6, ![
    ⟨extendPacket5 0x310031, extendPacket5 0x54015401⟩,
    ⟨extendPacket5 0x6c0052, extendPacket5 0x16c87602⟩,
    ⟨extendPacket5 0x520008, extendPacket5 0x76027f80⟩,
    ⟨extendPacket5 0x180050, extendPacket5 0x7f841064⟩,
    ⟨extendPacket5 0x280024, extendPacket5 0x7ed07928⟩,
    ⟨extendPacket5 0x400060, extendPacket5 0x10601130⟩], [
    ⟨16, [
      ⟨extendPacket5 0x4a001d, extendPacket5 0xc0015, extendPacket5 0x1861089⟩,
      ⟨extendPacket5 0x2c001f, extendPacket5 0x22001f, extendPacket5 0x2a80483⟩,
      ⟨extendPacket5 0x1d0016, extendPacket5 0x230032, extendPacket5 0x4209140a⟩,
      ⟨extendPacket5 0x12001d, extendPacket5 0x240015, extendPacket5 0x44220000⟩,
      ⟨extendPacket5 0x5001d, extendPacket5 0x2b0015, extendPacket5 0x5050000⟩], [
      ⟨0, 1, extendPacket5 0x16da0483⟩,
      ⟨0, 2, extendPacket5 0x44080000⟩,
      ⟨0, 3, extendPacket5 0x5870483⟩,
      ⟨0, 4, extendPacket5 0x3c⟩,
      ⟨0, 5, extendPacket5 0x14581420⟩,
      ⟨1, 2, extendPacket5 0x42710483⟩,
      ⟨1, 3, extendPacket5 0x38610a3⟩,
      ⟨1, 4, extendPacket5 0x3c⟩,
      ⟨1, 5, extendPacket5 0x16a20282⟩,
      ⟨2, 3, extendPacket5 0x38610a3⟩,
      ⟨2, 4, extendPacket5 0x3c⟩,
      ⟨2, 5, extendPacket5 0x2660a0a⟩,
      ⟨3, 5, extendPacket5 0x1040000⟩,
      ⟨4, 5, extendPacket5 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x160017, extendPacket5 0x16001b, extendPacket5 0x140a0909⟩,
      ⟨extendPacket5 0x10003, extendPacket5 0x190023, extendPacket5 0x14141111⟩,
      ⟨extendPacket5 0xe0014, extendPacket5 0x1e0038, extendPacket5 0x1e1818⟩], [
      ⟨0, 1, extendPacket5 0x14c40000⟩,
      ⟨0, 2, extendPacket5 0x14200910⟩,
      ⟨0, 3, extendPacket5 0x14bc0483⟩,
      ⟨0, 4, extendPacket5 0x78051b⟩,
      ⟨0, 5, extendPacket5 0x109f⟩,
      ⟨1, 2, extendPacket5 0x22700910⟩,
      ⟨1, 3, extendPacket5 0x2a1c1420⟩,
      ⟨1, 4, extendPacket5 0x8140799⟩,
      ⟨1, 5, extendPacket5 0x3c⟩,
      ⟨2, 3, extendPacket5 0x21e0000⟩,
      ⟨2, 4, extendPacket5 0x780326⟩,
      ⟨2, 5, extendPacket5 0x92c⟩,
      ⟨3, 4, extendPacket5 0x10a3⟩,
      ⟨3, 5, extendPacket5 0x113b⟩,
      ⟨4, 5, extendPacket5 0x3c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf002c, extendPacket5 0x70014, extendPacket5 0x348002a8⟩,
      ⟨extendPacket5 0x18000b, extendPacket5 0x80027, extendPacket5 0x348004b0⟩,
      ⟨extendPacket5 0xf001c, extendPacket5 0x7003c, extendPacket5 0x618⟩], [
      ⟨0, 1, extendPacket5 0x16a2141c⟩,
      ⟨0, 2, extendPacket5 0x36280198⟩,
      ⟨0, 3, extendPacket5 0x14201420⟩,
      ⟨0, 4, extendPacket5 0x1a4⟩,
      ⟨0, 5, extendPacket5 0x3c⟩,
      ⟨1, 2, extendPacket5 0x22940198⟩,
      ⟨1, 3, extendPacket5 0x2821221⟩,
      ⟨1, 4, extendPacket5 0x7a5⟩,
      ⟨1, 5, extendPacket5 0x3c⟩,
      ⟨2, 3, extendPacket5 0x22080000⟩,
      ⟨2, 4, extendPacket5 0x282⟩,
      ⟨2, 5, extendPacket5 0x282⟩,
      ⟨3, 4, extendPacket5 0x198⟩,
      ⟨3, 5, extendPacket5 0x198⟩,
      ⟨4, 5, extendPacket5 0x3c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x170002, extendPacket5 0xf000a, extendPacket5 0xa410066⟩,
      ⟨extendPacket5 0x19000a, extendPacket5 0x11000e, extendPacket5 0xa410066⟩], [
      ⟨0, 1, extendPacket5 0x6e5141c⟩,
      ⟨0, 2, extendPacket5 0x601141c⟩,
      ⟨0, 3, extendPacket5 0x4830000⟩,
      ⟨0, 4, extendPacket5 0x4670000⟩,
      ⟨1, 2, extendPacket5 0x6e5051b⟩,
      ⟨1, 3, extendPacket5 0xef11221⟩,
      ⟨1, 4, extendPacket5 0x6e501a4⟩,
      ⟨2, 3, extendPacket5 0x8881265⟩,
      ⟨3, 4, extendPacket5 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa0008, extendPacket5 0x2c0004, extendPacket5 0x18602d00⟩,
      ⟨extendPacket5 0x40015, extendPacket5 0x320011, extendPacket5 0x18602d00⟩], [
      ⟨0, 1, extendPacket5 0x14203614⟩,
      ⟨0, 2, extendPacket5 0x14200a0a⟩,
      ⟨0, 3, extendPacket5 0x14201420⟩,
      ⟨0, 4, extendPacket5 0x142001a4⟩,
      ⟨1, 2, extendPacket5 0x24952409⟩,
      ⟨1, 3, extendPacket5 0x2c811420⟩,
      ⟨1, 4, extendPacket5 0x4832435⟩,
      ⟨1, 5, extendPacket5 0xe40000⟩,
      ⟨2, 3, extendPacket5 0x8880000⟩,
      ⟨2, 4, extendPacket5 0x910⟩,
      ⟨2, 5, extendPacket5 0x780000⟩,
      ⟨3, 4, extendPacket5 0x8880000⟩,
      ⟨3, 5, extendPacket5 0x780000⟩,
      ⟨4, 5, extendPacket5 0xe40000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb0001, extendPacket5 0x350029, extendPacket5 0x4b00055⟩,
      ⟨extendPacket5 0x1c0009, extendPacket5 0x3a002d, extendPacket5 0x4b00055⟩], [
      ⟨0, 1, extendPacket5 0x14c40000⟩,
      ⟨0, 2, extendPacket5 0x1107⟩,
      ⟨0, 3, extendPacket5 0x1420⟩,
      ⟨0, 4, extendPacket5 0x7801a4⟩,
      ⟨0, 5, extendPacket5 0x14200000⟩,
      ⟨1, 2, extendPacket5 0x24950000⟩,
      ⟨1, 3, extendPacket5 0x2c810601⟩,
      ⟨1, 4, extendPacket5 0x8140000⟩,
      ⟨1, 5, extendPacket5 0x14200000⟩,
      ⟨2, 3, extendPacket5 0x1265⟩,
      ⟨2, 4, extendPacket5 0x780000⟩,
      ⟨2, 5, extendPacket5 0x78003c⟩,
      ⟨3, 4, extendPacket5 0x780000⟩,
      ⟨3, 5, extendPacket5 0x780000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 173 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
