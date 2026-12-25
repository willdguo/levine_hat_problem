import Levine.ChartWalshData.SignedPivot4_737Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet10_ok : packet10.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet10 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block10 : Section.Block 4 737 := ⟨ledger0, packet10, ⟨packet10_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid10 : Section.Scores.paid block10 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket11 := widen 8 0 0

def packet11 : Section.Packet :=
  ⟨0, masks 8 0 [0xce], 7, ![
    ⟨extendPacket11 0x31, extendPacket11 0x5501⟩,
    ⟨extendPacket11 0x72, extendPacket11 0x6702⟩,
    ⟨extendPacket11 0xa4, extendPacket11 0x6008⟩,
    ⟨extendPacket11 0x10, extendPacket11 0x4⟩,
    ⟨extendPacket11 0xc0, extendPacket11 0x1910⟩,
    ⟨extendPacket11 0x88, extendPacket11 0x67a0⟩,
    ⟨extendPacket11 0xe0, extendPacket11 0x1940⟩], [
    ⟨16, [
      ⟨extendPacket11 0x31, extendPacket11 0x1, extendPacket11 0x5500⟩,
      ⟨extendPacket11 0x21, extendPacket11 0x9, extendPacket11 0x505⟩,
      ⟨extendPacket11 0x6, extendPacket11 0x1e, extendPacket11 0x120c⟩,
      ⟨extendPacket11 0x2c, extendPacket11 0x24, extendPacket11 0x2a8⟩,
      ⟨extendPacket11 0x1d, extendPacket11 0x25, extendPacket11 0x1089⟩,
      ⟨extendPacket11 0xd, extendPacket11 0x2d, extendPacket11 0x2d⟩,
      ⟨extendPacket11 0xb, extendPacket11 0x33, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0x2a, extendPacket11 0x3a, extendPacket11 0x1806⟩], [
      ⟨0, 1, extendPacket11 0x532b⟩,
      ⟨0, 3, extendPacket11 0x550⟩,
      ⟨0, 4, extendPacket11 0x4d2b⟩,
      ⟨0, 5, extendPacket11 0x42a9⟩,
      ⟨1, 2, extendPacket11 0x2159⟩,
      ⟨1, 3, extendPacket11 0x222⟩,
      ⟨1, 4, extendPacket11 0x3709⟩,
      ⟨1, 5, extendPacket11 0x2208⟩,
      ⟨2, 4, extendPacket11 0x202a⟩,
      ⟨2, 5, extendPacket11 0x2159⟩,
      ⟨3, 4, extendPacket11 0x923⟩,
      ⟨3, 5, extendPacket11 0x173⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x17, extendPacket11 0x4f, extendPacket11 0x4141⟩,
      ⟨extendPacket11 0x11, extendPacket11 0x51, extendPacket11 0x5500⟩,
      ⟨extendPacket11 0x2b, extendPacket11 0x63, extendPacket11 0xc21⟩,
      ⟨extendPacket11 0xa, extendPacket11 0x6a, extendPacket11 0x1860⟩], [
      ⟨0, 1, extendPacket11 0x6600⟩,
      ⟨0, 2, extendPacket11 0x6001⟩,
      ⟨0, 3, extendPacket11 0x5109⟩,
      ⟨0, 4, extendPacket11 0x582a⟩,
      ⟨0, 5, extendPacket11 0x1723⟩,
      ⟨0, 6, extendPacket11 0x550⟩,
      ⟨1, 4, extendPacket11 0x1501⟩,
      ⟨1, 6, extendPacket11 0x601⟩,
      ⟨2, 6, extendPacket11 0x173⟩,
      ⟨3, 4, extendPacket11 0x923⟩,
      ⟨3, 5, extendPacket11 0x173⟩,
      ⟨5, 6, extendPacket11 0x351⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xf1, extendPacket11 0x11, extendPacket11 0x4411⟩,
      ⟨extendPacket11 0x16, extendPacket11 0x16, extendPacket11 0xc12⟩,
      ⟨extendPacket11 0x27, extendPacket11 0x17, extendPacket11 0x4803⟩], [
      ⟨0, 1, extendPacket11 0x7473⟩,
      ⟨0, 2, extendPacket11 0x6551⟩,
      ⟨0, 4, extendPacket11 0x850⟩,
      ⟨1, 4, extendPacket11 0x1051⟩,
      ⟨2, 4, extendPacket11 0x173⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x7, extendPacket11 0x47, extendPacket11 0xa0a⟩,
      ⟨extendPacket11 0x26, extendPacket11 0x4e, extendPacket11 0xa0a⟩], [
      ⟨0, 1, extendPacket11 0x332a⟩,
      ⟨0, 2, extendPacket11 0x202a⟩,
      ⟨0, 4, extendPacket11 0xd00⟩,
      ⟨1, 3, extendPacket11 0x237b⟩,
      ⟨1, 4, extendPacket11 0x1501⟩,
      ⟨2, 3, extendPacket11 0x202a⟩,
      ⟨3, 4, extendPacket11 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1b, extendPacket11 0x3b, extendPacket11 0x8a2⟩,
      ⟨extendPacket11 0x1a, extendPacket11 0x62, extendPacket11 0x8a2⟩], [
      ⟨0, 1, extendPacket11 0x1122⟩,
      ⟨0, 5, extendPacket11 0xa0⟩,
      ⟨0, 6, extendPacket11 0xd00⟩,
      ⟨1, 3, extendPacket11 0x173⟩,
      ⟨1, 4, extendPacket11 0x1122⟩,
      ⟨1, 6, extendPacket11 0x423⟩,
      ⟨3, 4, extendPacket11 0x923⟩,
      ⟨3, 5, extendPacket11 0xa0⟩,
      ⟨4, 5, extendPacket11 0xa0⟩,
      ⟨4, 6, extendPacket11 0x923⟩,
      ⟨5, 6, extendPacket11 0xa0⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x84, extendPacket11 0x54, extendPacket11 0x6018⟩,
      ⟨extendPacket11 0xc, extendPacket11 0x74, extendPacket11 0x618⟩,
      ⟨extendPacket11 0x72, extendPacket11 0x2, extendPacket11 0x6600⟩], [
      ⟨0, 1, extendPacket11 0x7500⟩,
      ⟨0, 2, extendPacket11 0x6422⟩,
      ⟨0, 4, extendPacket11 0x4408⟩,
      ⟨0, 5, extendPacket11 0x550⟩,
      ⟨0, 6, extendPacket11 0x4408⟩,
      ⟨1, 2, extendPacket11 0x351⟩,
      ⟨1, 4, extendPacket11 0x3108⟩,
      ⟨1, 5, extendPacket11 0x2208⟩,
      ⟨1, 6, extendPacket11 0x2208⟩,
      ⟨2, 5, extendPacket11 0x2159⟩,
      ⟨4, 5, extendPacket11 0x351⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
