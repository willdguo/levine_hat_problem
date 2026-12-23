import Levine.ChartWalshData.SignedPivot3_1288Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x70005, 0x38003a], 5, ![
    ⟨extendPacket1 0x450045, extendPacket1 0x5090509⟩,
    ⟨extendPacket1 0x760022, extendPacket1 0x374a6742⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x28242824⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x1700170⟩,
    ⟨extendPacket1 0x680068, extendPacket1 0x56805680⟩], [
    ⟨8, [
      ⟨extendPacket1 0x360067, extendPacket1 0x60003, extendPacket1 0x18064242⟩,
      ⟨extendPacket1 0x460027, extendPacket1 0xa0007, extendPacket1 0x12124803⟩,
      ⟨extendPacket1 0x350075, extendPacket1 0xd0009, extendPacket1 0x28050078⟩,
      ⟨extendPacket1 0x280057, extendPacket1 0x14000b, extendPacket1 0x66002211⟩,
      ⟨extendPacket1 0x1b0035, extendPacket1 0x17000d, extendPacket1 0x40a12805⟩,
      ⟨extendPacket1 0x58006d, extendPacket1 0x180015, extendPacket1 0x4b0002d⟩], [
      ⟨0, 1, extendPacket1 0x6010000⟩,
      ⟨0, 2, extendPacket1 0x2cbe0009⟩,
      ⟨0, 3, extendPacket1 0x483048a⟩,
      ⟨0, 4, extendPacket1 0x46810009⟩,
      ⟨1, 2, extendPacket1 0x18df68d2⟩,
      ⟨1, 3, extendPacket1 0x10b62655⟩,
      ⟨1, 4, extendPacket1 0x46810000⟩,
      ⟨2, 3, extendPacket1 0x28642864⟩,
      ⟨2, 4, extendPacket1 0x22b00034⟩,
      ⟨3, 4, extendPacket1 0x2b60000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x330068, extendPacket1 0x30010, extendPacket1 0x30035280⟩,
      ⟨extendPacket1 0x2d000a, extendPacket1 0x110016, extendPacket1 0x108910a4⟩,
      ⟨extendPacket1 0x5b0062, extendPacket1 0x130006, extendPacket1 0x20c10606⟩,
      ⟨extendPacket1 0x6d0012, extendPacket1 0x15000a, extendPacket1 0x2d4422⟩,
      ⟨extendPacket1 0x5e0068, extendPacket1 0x160010, extendPacket1 0x660000⟩], [
      ⟨0, 1, extendPacket1 0x520000⟩,
      ⟨0, 2, extendPacket1 0x3f0590⟩,
      ⟨0, 4, extendPacket1 0xb0000⟩,
      ⟨1, 2, extendPacket1 0x6603c3⟩,
      ⟨1, 3, extendPacket1 0x6407⟩,
      ⟨1, 4, extendPacket1 0x308f5280⟩,
      ⟨2, 3, extendPacket1 0x2060⟩,
      ⟨2, 4, extendPacket1 0x10b4⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x30052, extendPacket1 0xb000e, extendPacket1 0x30300c12⟩,
      ⟨extendPacket1 0x60017, extendPacket1 0xe000f, extendPacket1 0x18184803⟩,
      ⟨extendPacket1 0x750058, extendPacket1 0x90018, extendPacket1 0x7804b0⟩,
      ⟨extendPacket1 0x70001d, extendPacket1 0xc0019, extendPacket1 0x285040a1⟩], [
      ⟨0, 1, extendPacket1 0x11c82397⟩,
      ⟨0, 2, extendPacket1 0x20322c81⟩,
      ⟨0, 3, extendPacket1 0x12c05a4⟩,
      ⟨0, 4, extendPacket1 0x391⟩,
      ⟨1, 2, extendPacket1 0x38d940d0⟩,
      ⟨1, 3, extendPacket1 0x12c0590⟩,
      ⟨1, 4, extendPacket1 0x6514⟩,
      ⟨2, 3, extendPacket1 0x52⟩,
      ⟨2, 4, extendPacket1 0x2032⟩,
      ⟨3, 4, extendPacket1 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x50005, extendPacket1 0x50005, extendPacket1 0x24242409⟩,
      ⟨extendPacket1 0x76000f, extendPacket1 0x20013, extendPacket1 0x2442004b⟩,
      ⟨extendPacket1 0x730022, extendPacket1 0x70002, extendPacket1 0x662442⟩], [
      ⟨0, 1, extendPacket1 0x5c205cb⟩,
      ⟨0, 2, extendPacket1 0x24ba25ab⟩,
      ⟨0, 3, extendPacket1 0x12c05a4⟩,
      ⟨0, 4, extendPacket1 0x9⟩,
      ⟨1, 2, extendPacket1 0x205f2121⟩,
      ⟨1, 3, extendPacket1 0x12c05a4⟩,
      ⟨1, 4, extendPacket1 0x52⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1288 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1288 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1288 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288
