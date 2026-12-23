import Levine.ChartWalshData.SignedPivot3_137Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 7 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket8 0x31, extendPacket8 0x5521⟩,
    ⟨extendPacket8 0x72, extendPacket8 0x7722⟩,
    ⟨extendPacket8 0x24, extendPacket8 0x7808⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x1130⟩,
    ⟨extendPacket8 0x60, extendPacket8 0x1140⟩], [
    ⟨16, [
      ⟨extendPacket8 0x24, extendPacket8 0x4, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x7a, extendPacket8 0xa, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0x71, extendPacket8 0x21, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x23, extendPacket8 0x3333⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0x618⟩,
      ⟨extendPacket8 0xe, extendPacket8 0x3e, extendPacket8 0x198⟩], [
      ⟨0, 1, extendPacket8 0x3663⟩,
      ⟨0, 2, extendPacket8 0x5500⟩,
      ⟨0, 4, extendPacket8 0x4b0⟩,
      ⟨0, 5, extendPacket8 0x5500⟩,
      ⟨1, 2, extendPacket8 0x2a80⟩,
      ⟨1, 3, extendPacket8 0x33⟩,
      ⟨1, 4, extendPacket8 0x2b1⟩,
      ⟨1, 5, extendPacket8 0x243a⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x15, extendPacket8 0x5, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x8, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0xd, extendPacket8 0x1089⟩], [
      ⟨0, 2, extendPacket8 0x1980⟩,
      ⟨0, 3, extendPacket8 0x1d3⟩,
      ⟨2, 3, extendPacket8 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2c, extendPacket8 0xc, extendPacket8 0x780⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x15, extendPacket8 0x528⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x1d, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x3182⟩,
      ⟨0, 3, extendPacket8 0x15b8⟩,
      ⟨0, 4, extendPacket8 0x4b0⟩,
      ⟨1, 4, extendPacket8 0x2b1⟩,
      ⟨2, 3, extendPacket8 0x1108⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x18, extendPacket8 0x18, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x26, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x2e, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x3062⟩,
      ⟨0, 3, extendPacket8 0x362⟩,
      ⟨0, 4, extendPacket8 0x1108⟩,
      ⟨0, 5, extendPacket8 0x1108⟩,
      ⟨1, 2, extendPacket8 0x2a80⟩,
      ⟨1, 3, extendPacket8 0x282⟩,
      ⟨1, 4, extendPacket8 0x2208⟩,
      ⟨1, 5, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 4, extendPacket8 0x1853⟩,
      ⟨2, 5, extendPacket8 0x1860⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x7, extendPacket8 0x47, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0xf, extendPacket8 0x4f, extendPacket8 0x4b⟩], [
      ⟨0, 3, extendPacket8 0x113b⟩,
      ⟨0, 6, extendPacket8 0x1108⟩,
      ⟨1, 3, extendPacket8 0x33⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x1108⟩,
      ⟨2, 6, extendPacket8 0x3182⟩,
      ⟨3, 6, extendPacket8 0x351⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x17, extendPacket8 0x57, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x1f, extendPacket8 0x5f, extendPacket8 0x4b⟩], [
      ⟨0, 3, extendPacket8 0x113b⟩,
      ⟨0, 6, extendPacket8 0x1108⟩,
      ⟨1, 3, extendPacket8 0x33⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x1108⟩,
      ⟨2, 6, extendPacket8 0x3182⟩,
      ⟨3, 6, extendPacket8 0x351⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x4, extendPacket8 0x64, extendPacket8 0x78⟩,
      ⟨extendPacket8 0xc, extendPacket8 0x6c, extendPacket8 0x78⟩], [
      ⟨0, 3, extendPacket8 0x1108⟩,
      ⟨0, 6, extendPacket8 0x1108⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x1108⟩,
      ⟨2, 6, extendPacket8 0x3182⟩,
      ⟨3, 5, extendPacket8 0x33⟩,
      ⟨3, 6, extendPacket8 0x351⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x14, extendPacket8 0x74, extendPacket8 0x78⟩,
      ⟨extendPacket8 0x1c, extendPacket8 0x7c, extendPacket8 0x78⟩], [
      ⟨0, 3, extendPacket8 0x1108⟩,
      ⟨0, 6, extendPacket8 0x1108⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x1108⟩,
      ⟨2, 6, extendPacket8 0x3182⟩,
      ⟨3, 5, extendPacket8 0x33⟩,
      ⟨3, 6, extendPacket8 0x351⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x6a, extendPacket8 0x1a, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x2b, extendPacket8 0x4cb3⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x33, extendPacket8 0x2211⟩,
      ⟨extendPacket8 0x67, extendPacket8 0x7, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x6f, extendPacket8 0xf, extendPacket8 0x2409⟩], [
      ⟨0, 1, extendPacket8 0x138a⟩,
      ⟨0, 2, extendPacket8 0x4d60⟩,
      ⟨0, 3, extendPacket8 0x52d2⟩,
      ⟨0, 4, extendPacket8 0x113b⟩,
      ⟨0, 5, extendPacket8 0x45e8⟩,
      ⟨1, 2, extendPacket8 0x32e0⟩,
      ⟨1, 3, extendPacket8 0x2159⟩,
      ⟨1, 4, extendPacket8 0x223b⟩,
      ⟨1, 5, extendPacket8 0x282⟩,
      ⟨2, 3, extendPacket8 0x1108⟩,
      ⟨2, 4, extendPacket8 0x1853⟩,
      ⟨2, 5, extendPacket8 0x2802⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x1d3⟩,
      ⟨4, 5, extendPacket8 0x33⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x1b, extendPacket8 0x3b, extendPacket8 0x4c80⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x52, extendPacket8 0x66⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x5a, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x46, extendPacket8 0x16, extendPacket8 0xc0c⟩,
      ⟨extendPacket8 0x4e, extendPacket8 0x1e, extendPacket8 0x408c⟩], [
      ⟨0, 2, extendPacket8 0x4d60⟩,
      ⟨0, 3, extendPacket8 0x4b0⟩,
      ⟨0, 5, extendPacket8 0x5500⟩,
      ⟨0, 6, extendPacket8 0x1108⟩,
      ⟨1, 3, extendPacket8 0x33⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 5, extendPacket8 0x1860⟩,
      ⟨2, 6, extendPacket8 0x3182⟩,
      ⟨3, 5, extendPacket8 0x1e0⟩,
      ⟨3, 6, extendPacket8 0x351⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x61, extendPacket8 0x31, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x42, extendPacket8 0x2442⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0x4a, extendPacket8 0x942⟩,
      ⟨extendPacket8 0x64, extendPacket8 0x24, extendPacket8 0x6018⟩,
      ⟨extendPacket8 0x27, extendPacket8 0x27, extendPacket8 0x909⟩], [
      ⟨0, 1, extendPacket8 0x601⟩,
      ⟨0, 2, extendPacket8 0x590b⟩,
      ⟨0, 3, extendPacket8 0x126a⟩,
      ⟨0, 4, extendPacket8 0x443b⟩,
      ⟨0, 5, extendPacket8 0x550⟩,
      ⟨0, 6, extendPacket8 0x4b0⟩,
      ⟨1, 2, extendPacket8 0x20b9⟩,
      ⟨1, 3, extendPacket8 0x33⟩,
      ⟨1, 6, extendPacket8 0x2b1⟩,
      ⟨2, 3, extendPacket8 0x1853⟩,
      ⟨2, 5, extendPacket8 0x2831⟩,
      ⟨2, 6, extendPacket8 0x2802⟩,
      ⟨3, 6, extendPacket8 0x351⟩,
      ⟨4, 5, extendPacket8 0x33⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x11, extendPacket8 0x61, extendPacket8 0x1441⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x69, extendPacket8 0x2d0⟩,
      ⟨extendPacket8 0x6c, extendPacket8 0x2c, extendPacket8 0x618⟩,
      ⟨extendPacket8 0x2f, extendPacket8 0x2f, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x351⟩,
      ⟨0, 2, extendPacket8 0x158b⟩,
      ⟨0, 3, extendPacket8 0x146b⟩,
      ⟨0, 5, extendPacket8 0x1458⟩,
      ⟨0, 6, extendPacket8 0x158b⟩,
      ⟨1, 2, extendPacket8 0x1259⟩,
      ⟨1, 3, extendPacket8 0x1e0⟩,
      ⟨1, 5, extendPacket8 0x2409⟩,
      ⟨1, 6, extendPacket8 0x2b1⟩,
      ⟨2, 3, extendPacket8 0x1d3⟩,
      ⟨2, 5, extendPacket8 0x3051⟩,
      ⟨3, 6, extendPacket8 0x1d3⟩,
      ⟨5, 6, extendPacket8 0x33⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x1, extendPacket8 0x71, extendPacket8 0x4444⟩,
      ⟨extendPacket8 0x9, extendPacket8 0x79, extendPacket8 0x8c4⟩,
      ⟨extendPacket8 0x45, extendPacket8 0x35, extendPacket8 0xc0c⟩,
      ⟨extendPacket8 0x4d, extendPacket8 0x3d, extendPacket8 0x408c⟩], [
      ⟨0, 2, extendPacket8 0x5500⟩,
      ⟨0, 3, extendPacket8 0x4158⟩,
      ⟨0, 6, extendPacket8 0x5500⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 6, extendPacket8 0x1980⟩,
      ⟨3, 6, extendPacket8 0x1d3⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x31, extendPacket8 0x1, extendPacket8 0x5500⟩,
      ⟨extendPacket8 0x4b, extendPacket8 0xb, extendPacket8 0x4c80⟩,
      ⟨extendPacket8 0x37, extendPacket8 0x37, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x3f, extendPacket8 0x3f, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x5500⟩,
      ⟨0, 2, extendPacket8 0x1e0⟩,
      ⟨0, 3, extendPacket8 0x5533⟩,
      ⟨2, 3, extendPacket8 0x888⟩,
      ⟨2, 4, extendPacket8 0x1853⟩,
      ⟨2, 5, extendPacket8 0x1860⟩,
      ⟨3, 4, extendPacket8 0x1d3⟩,
      ⟨3, 5, extendPacket8 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 3 137 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137
