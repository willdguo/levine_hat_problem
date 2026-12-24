import Levine.ChartWalshData.SignedPivot4_1289Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1289 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket3 0xe2, extendPacket3 0x1806⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x7e08⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x31, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x7810⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x620⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x7840⟩], [
    ⟨16, [
      ⟨extendPacket3 0x31, extendPacket3 0x8, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x80, extendPacket3 0x10, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0xe4, extendPacket3 0x12, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x22, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x39, extendPacket3 0x330⟩], [
      ⟨0, 1, extendPacket3 0x2270⟩,
      ⟨0, 2, extendPacket3 0x329⟩,
      ⟨0, 4, extendPacket3 0x20d8⟩,
      ⟨0, 5, extendPacket3 0x2a8⟩,
      ⟨1, 3, extendPacket3 0x4470⟩,
      ⟨1, 4, extendPacket3 0x6eda⟩,
      ⟨1, 5, extendPacket3 0x2aaa⟩,
      ⟨2, 5, extendPacket3 0x95b⟩,
      ⟨3, 4, extendPacket3 0x115a⟩,
      ⟨3, 5, extendPacket3 0x2a8⟩,
      ⟨4, 5, extendPacket3 0xa72⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe2, extendPacket3 0x1, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x17, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x58, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x5c, extendPacket3 0x891⟩], [
      ⟨0, 1, extendPacket3 0x6⟩,
      ⟨0, 2, extendPacket3 0x187⟩,
      ⟨0, 4, extendPacket3 0x6⟩,
      ⟨0, 6, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x181⟩,
      ⟨2, 3, extendPacket3 0x181⟩,
      ⟨2, 4, extendPacket3 0x95b⟩,
      ⟨2, 6, extendPacket3 0x181⟩,
      ⟨3, 4, extendPacket3 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x2a, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x2e, extendPacket3 0x1089⟩], [
      ⟨0, 5, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x8da⟩,
      ⟨1, 3, extendPacket3 0x1980⟩,
      ⟨2, 3, extendPacket3 0x181⟩,
      ⟨2, 5, extendPacket3 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6, extendPacket3 0x13, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x26, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x3d, extendPacket3 0x4b0⟩], [
      ⟨0, 1, extendPacket3 0x2a8⟩,
      ⟨0, 2, extendPacket3 0x2a8⟩,
      ⟨0, 5, extendPacket3 0x2a8⟩,
      ⟨1, 2, extendPacket3 0xedb⟩,
      ⟨1, 3, extendPacket3 0xa72⟩,
      ⟨1, 4, extendPacket3 0x8da⟩,
      ⟨1, 5, extendPacket3 0x2a8⟩,
      ⟨2, 3, extendPacket3 0x2a8⟩,
      ⟨2, 4, extendPacket3 0x8da⟩,
      ⟨2, 5, extendPacket3 0x95b⟩,
      ⟨3, 4, extendPacket3 0x8da⟩,
      ⟨3, 5, extendPacket3 0x528⟩,
      ⟨4, 5, extendPacket3 0xa72⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0x4b, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x4f, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x95b⟩,
      ⟨0, 3, extendPacket3 0x1980⟩,
      ⟨0, 6, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x528⟩,
      ⟨1, 3, extendPacket3 0x780⟩,
      ⟨2, 3, extendPacket3 0x601⟩,
      ⟨2, 6, extendPacket3 0x95b⟩,
      ⟨3, 6, extendPacket3 0x1980⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x62, extendPacket3 0x11, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x88, extendPacket3 0x14, extendPacket3 0x780⟩,
      ⟨extendPacket3 0xa0, extendPacket3 0x40, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x56, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x61, extendPacket3 0x2244⟩,
      ⟨extendPacket3 0x60, extendPacket3 0x70, extendPacket3 0x660⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x72, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0x15, extendPacket3 0x1212⟩], [
      ⟨0, 1, extendPacket3 0x5a70⟩,
      ⟨0, 2, extendPacket3 0x1273⟩,
      ⟨0, 4, extendPacket3 0x10dd⟩,
      ⟨0, 5, extendPacket3 0x8dc⟩,
      ⟨0, 6, extendPacket3 0x8dc⟩,
      ⟨1, 2, extendPacket3 0x4a9⟩,
      ⟨1, 3, extendPacket3 0x1980⟩,
      ⟨1, 4, extendPacket3 0x4271⟩,
      ⟨1, 5, extendPacket3 0x4a9⟩,
      ⟨1, 6, extendPacket3 0x6600⟩,
      ⟨2, 6, extendPacket3 0x2a8⟩,
      ⟨3, 6, extendPacket3 0x1980⟩,
      ⟨4, 6, extendPacket3 0x8da⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x39, extendPacket3 0xc, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x31, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x35, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x47, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x5d, extendPacket3 0xe, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0xbf, extendPacket3 0xf, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x1aa9⟩,
      ⟨0, 2, extendPacket3 0x6⟩,
      ⟨0, 3, extendPacket3 0x10db⟩,
      ⟨0, 4, extendPacket3 0x1801⟩,
      ⟨0, 5, extendPacket3 0x1801⟩,
      ⟨0, 6, extendPacket3 0x2802⟩,
      ⟨1, 2, extendPacket3 0x780⟩,
      ⟨1, 3, extendPacket3 0x2d2a⟩,
      ⟨1, 4, extendPacket3 0x601⟩,
      ⟨1, 5, extendPacket3 0x601⟩,
      ⟨1, 6, extendPacket3 0x2aaa⟩,
      ⟨2, 3, extendPacket3 0x2a8⟩,
      ⟨2, 6, extendPacket3 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x28, extendPacket3 0x54, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0xe8, extendPacket3 0x64, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x65, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x76, extendPacket3 0x2d0⟩,
      ⟨extendPacket3 0x53, extendPacket3 0x19, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x37, extendPacket3 0x1b, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x2802⟩,
      ⟨0, 2, extendPacket3 0x10db⟩,
      ⟨0, 3, extendPacket3 0x8da⟩,
      ⟨0, 4, extendPacket3 0x10db⟩,
      ⟨0, 5, extendPacket3 0xa72⟩,
      ⟨0, 6, extendPacket3 0x3003⟩,
      ⟨1, 2, extendPacket3 0xbf3⟩,
      ⟨1, 3, extendPacket3 0xc73⟩,
      ⟨1, 4, extendPacket3 0xa72⟩,
      ⟨1, 5, extendPacket3 0x601⟩,
      ⟨1, 6, extendPacket3 0xa72⟩,
      ⟨2, 4, extendPacket3 0xa72⟩,
      ⟨2, 5, extendPacket3 0x8da⟩,
      ⟨3, 4, extendPacket3 0x115a⟩,
      ⟨3, 5, extendPacket3 0x780⟩,
      ⟨4, 5, extendPacket3 0x8da⟩,
      ⟨4, 6, extendPacket3 0x8da⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x26, extendPacket3 0x43, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x55, extendPacket3 0xa, extendPacket3 0x909⟩,
      ⟨extendPacket3 0xb7, extendPacket3 0xb, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x20d8⟩,
      ⟨0, 3, extendPacket3 0x95b⟩,
      ⟨0, 6, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x2a8⟩,
      ⟨1, 6, extendPacket3 0x2a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
