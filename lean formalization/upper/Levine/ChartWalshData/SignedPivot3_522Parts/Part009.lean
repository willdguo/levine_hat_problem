import Levine.ChartWalshData.SignedPivot3_522Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x2d], 6, ![
    ⟨extendPacket5 0x42, extendPacket5 0x6022⟩,
    ⟨extendPacket5 0x71, extendPacket5 0x5241⟩,
    ⟨extendPacket5 0x34, extendPacket5 0x7928⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x644⟩,
    ⟨extendPacket5 0x50, extendPacket5 0x650⟩,
    ⟨extendPacket5 0x68, extendPacket5 0x7880⟩], [
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x7, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x9, extendPacket5 0x6666⟩,
      ⟨extendPacket5 0x5, extendPacket5 0xe, extendPacket5 0x505⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x21, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x22, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x6054⟩,
      ⟨0, 2, extendPacket5 0x980⟩,
      ⟨0, 3, extendPacket5 0x249e⟩,
      ⟨0, 5, extendPacket5 0x68a3⟩,
      ⟨1, 2, extendPacket5 0x5217⟩,
      ⟨1, 3, extendPacket5 0x46df⟩,
      ⟨1, 5, extendPacket5 0x58df⟩,
      ⟨2, 3, extendPacket5 0x536⟩,
      ⟨2, 5, extendPacket5 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x12, extendPacket5 0x11, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x16, extendPacket5 0x528⟩,
      ⟨extendPacket5 0x17, extendPacket5 0x1f, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x25, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x2b, extendPacket5 0x40a1⟩], [
      ⟨0, 1, extendPacket5 0x40de⟩,
      ⟨0, 2, extendPacket5 0x21a8⟩,
      ⟨0, 3, extendPacket5 0x46b⟩,
      ⟨0, 4, extendPacket5 0x208a⟩,
      ⟨0, 5, extendPacket5 0x602b⟩,
      ⟨1, 2, extendPacket5 0x12c9⟩,
      ⟨1, 3, extendPacket5 0x468a⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨1, 5, extendPacket5 0x1089⟩,
      ⟨2, 3, extendPacket5 0xdc1⟩,
      ⟨2, 4, extendPacket5 0x2a⟩,
      ⟨2, 5, extendPacket5 0x1089⟩,
      ⟨3, 5, extendPacket5 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x31, extendPacket5 0xa, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x12, extendPacket5 0x4411⟩,
      ⟨extendPacket5 0x68, extendPacket5 0x20, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x33, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x3a, extendPacket5 0x2094⟩], [
      ⟨0, 1, extendPacket5 0x6054⟩,
      ⟨0, 3, extendPacket5 0x24e1⟩,
      ⟨0, 4, extendPacket5 0x20a0⟩,
      ⟨0, 5, extendPacket5 0x888⟩,
      ⟨1, 3, extendPacket5 0x5443⟩,
      ⟨1, 4, extendPacket5 0x441⟩,
      ⟨1, 5, extendPacket5 0x1854⟩,
      ⟨2, 3, extendPacket5 0x8a2⟩,
      ⟨2, 4, extendPacket5 0x8a2⟩,
      ⟨3, 4, extendPacket5 0x55⟩,
      ⟨3, 5, extendPacket5 0xc9c⟩,
      ⟨4, 5, extendPacket5 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xe, extendPacket5 0x3d, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0x33, extendPacket5 0x3, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x34, extendPacket5 0x4, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x6, extendPacket5 0x909⟩], [
      ⟨0, 1, extendPacket5 0x3003⟩,
      ⟨0, 2, extendPacket5 0x290a⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x4803⟩,
      ⟨1, 2, extendPacket5 0x1909⟩,
      ⟨2, 3, extendPacket5 0x108⟩,
      ⟨2, 4, extendPacket5 0x108⟩,
      ⟨2, 5, extendPacket5 0x108⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1c, extendPacket5 0x2c, extendPacket5 0x660⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x34, extendPacket5 0x78⟩,
      ⟨extendPacket5 0x36, extendPacket5 0xd, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x64, extendPacket5 0x14, extendPacket5 0x1818⟩], [
      ⟨0, 1, extendPacket5 0x5268⟩,
      ⟨0, 3, extendPacket5 0x441⟩,
      ⟨0, 5, extendPacket5 0x4829⟩,
      ⟨1, 2, extendPacket5 0x8a2⟩,
      ⟨1, 3, extendPacket5 0x14c8⟩,
      ⟨1, 4, extendPacket5 0x14c8⟩,
      ⟨1, 5, extendPacket5 0x4a16⟩,
      ⟨2, 3, extendPacket5 0x8a2⟩,
      ⟨2, 4, extendPacket5 0x8a2⟩,
      ⟨2, 5, extendPacket5 0x2a⟩,
      ⟨3, 5, extendPacket5 0x441⟩,
      ⟨4, 5, extendPacket5 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x63, extendPacket5 0x13, extendPacket5 0x3030⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x15, extendPacket5 0x1212⟩,
      ⟨extendPacket5 0x23, extendPacket5 0x1b, extendPacket5 0x2222⟩], [
      ⟨0, 1, extendPacket5 0x5002⟩,
      ⟨0, 2, extendPacket5 0x5002⟩,
      ⟨0, 3, extendPacket5 0x602b⟩,
      ⟨1, 2, extendPacket5 0x5242⟩,
      ⟨1, 3, extendPacket5 0x468a⟩,
      ⟨1, 4, extendPacket5 0x414⟩,
      ⟨2, 4, extendPacket5 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x52, extendPacket5 0x19, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x1c, extendPacket5 0x6018⟩,
      ⟨extendPacket5 0x66, extendPacket5 0x1d, extendPacket5 0x1e⟩], [
      ⟨0, 1, extendPacket5 0x40f4⟩,
      ⟨0, 2, extendPacket5 0x208a⟩,
      ⟨0, 4, extendPacket5 0x55⟩,
      ⟨1, 2, extendPacket5 0x40f4⟩,
      ⟨2, 3, extendPacket5 0x55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 522 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 522 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 522 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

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

end Levine.ChartWalshPrice.SignedPivot3_522
