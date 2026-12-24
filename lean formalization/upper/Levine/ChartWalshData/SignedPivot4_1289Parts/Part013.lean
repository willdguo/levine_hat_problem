import Levine.ChartWalshData.SignedPivot4_1289Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet8 = true)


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
def block8 : Section.Block 4 1289 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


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
theorem paid8 : Section.Scores.paid block8 = true :=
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
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket9 0x31, extendPacket9 0x5501⟩,
    ⟨extendPacket9 0xf2, extendPacket9 0x1802⟩,
    ⟨extendPacket9 0x64, extendPacket9 0x7e08⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0x80, extendPacket9 0x7810⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x620⟩,
    ⟨extendPacket9 0xa0, extendPacket9 0x7840⟩], [
    ⟨16, [
      ⟨extendPacket9 0x31, extendPacket9 0x1, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0x39, extendPacket9 0x9, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x80, extendPacket9 0x20, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x16, extendPacket9 0x26, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0x15, extendPacket9 0x45, extendPacket9 0x909⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x4d, extendPacket9 0x1089⟩], [
      ⟨0, 2, extendPacket9 0x3182⟩,
      ⟨0, 3, extendPacket9 0x601⟩,
      ⟨0, 5, extendPacket9 0x5002⟩,
      ⟨1, 2, extendPacket9 0x1e00⟩,
      ⟨1, 3, extendPacket9 0x1801⟩,
      ⟨1, 5, extendPacket9 0x1801⟩,
      ⟨1, 6, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x26d9⟩,
      ⟨2, 5, extendPacket9 0x2e03⟩,
      ⟨3, 6, extendPacket9 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xf4, extendPacket9 0x34, extendPacket9 0x618⟩,
      ⟨extendPacket9 0x22, extendPacket9 0x72, extendPacket9 0x6600⟩,
      ⟨extendPacket9 0x2a, extendPacket9 0x7a, extendPacket9 0x1122⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x7b, extendPacket9 0x33⟩,
      ⟨extendPacket9 0xa0, extendPacket9 0x80, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x87, extendPacket9 0x909⟩], [
      ⟨0, 1, extendPacket9 0x4caa⟩,
      ⟨0, 2, extendPacket9 0x95b⟩,
      ⟨0, 3, extendPacket9 0x329⟩,
      ⟨0, 4, extendPacket9 0x5183⟩,
      ⟨0, 5, extendPacket9 0x40d9⟩,
      ⟨0, 6, extendPacket9 0x532b⟩,
      ⟨0, 7, extendPacket9 0x4d2b⟩,
      ⟨1, 2, extendPacket9 0x2a8⟩,
      ⟨1, 3, extendPacket9 0x1801⟩,
      ⟨1, 5, extendPacket9 0x38d9⟩,
      ⟨1, 7, extendPacket9 0x1801⟩,
      ⟨2, 4, extendPacket9 0x20d8⟩,
      ⟨2, 5, extendPacket9 0x20d8⟩,
      ⟨2, 6, extendPacket9 0x2e03⟩,
      ⟨2, 7, extendPacket9 0x2cab⟩,
      ⟨3, 5, extendPacket9 0x95b⟩,
      ⟨5, 6, extendPacket9 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x9, extendPacket9 0xb9, extendPacket9 0x891⟩,
      ⟨extendPacket9 0x12, extendPacket9 0xc2, extendPacket9 0x660⟩,
      ⟨extendPacket9 0xe8, extendPacket9 0xc8, extendPacket9 0x1e0⟩,
      ⟨extendPacket9 0x60, extendPacket9 0xe0, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x4, extendPacket9 0xe4, extendPacket9 0x78⟩,
      ⟨extendPacket9 0x25, extendPacket9 0xf5, extendPacket9 0x909⟩], [
      ⟨0, 2, extendPacket9 0x1d29⟩,
      ⟨0, 3, extendPacket9 0x15f3⟩,
      ⟨0, 4, extendPacket9 0x1472⟩,
      ⟨0, 5, extendPacket9 0xdf2⟩,
      ⟨0, 6, extendPacket9 0x10db⟩,
      ⟨0, 7, extendPacket9 0x528⟩,
      ⟨1, 2, extendPacket9 0x3c70⟩,
      ⟨1, 3, extendPacket9 0x1801⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨1, 6, extendPacket9 0x1aa9⟩,
      ⟨1, 7, extendPacket9 0x20d8⟩,
      ⟨2, 3, extendPacket9 0x601⟩,
      ⟨2, 4, extendPacket9 0x4a9⟩,
      ⟨2, 5, extendPacket9 0xa72⟩,
      ⟨2, 6, extendPacket9 0xa72⟩,
      ⟨2, 7, extendPacket9 0xc73⟩,
      ⟨3, 4, extendPacket9 0x181⟩,
      ⟨3, 5, extendPacket9 0x8da⟩,
      ⟨3, 6, extendPacket9 0x2a8⟩,
      ⟨3, 7, extendPacket9 0x95b⟩,
      ⟨4, 5, extendPacket9 0x8da⟩,
      ⟨5, 6, extendPacket9 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x21, extendPacket9 0x11, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x18, extendPacket9 0x18, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x29, extendPacket9 0x19, extendPacket9 0x285⟩,
      ⟨extendPacket9 0x6, extendPacket9 0x36, extendPacket9 0x1e⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x3e, extendPacket9 0x1e⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0x780⟩,
      ⟨0, 3, extendPacket9 0x181⟩,
      ⟨0, 5, extendPacket9 0x1980⟩,
      ⟨1, 3, extendPacket9 0x95b⟩,
      ⟨1, 5, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x528⟩,
      ⟨3, 5, extendPacket9 0x95b⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1e, extendPacket9 0x2e, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x24, extendPacket9 0x44, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x5, extendPacket9 0x55, extendPacket9 0x909⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x5d, extendPacket9 0x1089⟩], [
      ⟨0, 1, extendPacket9 0x4470⟩,
      ⟨0, 2, extendPacket9 0x1980⟩,
      ⟨0, 3, extendPacket9 0x5183⟩,
      ⟨0, 5, extendPacket9 0x5002⟩,
      ⟨0, 6, extendPacket9 0x5002⟩,
      ⟨1, 2, extendPacket9 0x3c70⟩,
      ⟨1, 3, extendPacket9 0x181⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨1, 5, extendPacket9 0x1801⟩,
      ⟨1, 6, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x2159⟩,
      ⟨2, 5, extendPacket9 0x2802⟩,
      ⟨2, 6, extendPacket9 0x2802⟩,
      ⟨3, 4, extendPacket9 0x181⟩,
      ⟨3, 5, extendPacket9 0x181⟩,
      ⟨3, 6, extendPacket9 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xe4, extendPacket9 0x24, extendPacket9 0x618⟩,
      ⟨extendPacket9 0x88, extendPacket9 0x28, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x2c, extendPacket9 0x4c, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0x3, extendPacket9 0x63, extendPacket9 0x330⟩], [
      ⟨0, 1, extendPacket9 0x528⟩,
      ⟨0, 2, extendPacket9 0x1472⟩,
      ⟨0, 3, extendPacket9 0x528⟩,
      ⟨0, 5, extendPacket9 0x115a⟩,
      ⟨0, 6, extendPacket9 0x13f2⟩,
      ⟨1, 2, extendPacket9 0x3c70⟩,
      ⟨1, 5, extendPacket9 0x38d9⟩,
      ⟨1, 6, extendPacket9 0x1aa9⟩,
      ⟨2, 3, extendPacket9 0x2a8⟩,
      ⟨2, 5, extendPacket9 0x8da⟩,
      ⟨2, 6, extendPacket9 0x2a8⟩,
      ⟨3, 5, extendPacket9 0x181⟩,
      ⟨3, 6, extendPacket9 0x2a8⟩,
      ⟨5, 6, extendPacket9 0xa72⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xa8, extendPacket9 0x88, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x26, extendPacket9 0x96, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0x11, extendPacket9 0xa1, extendPacket9 0x1111⟩,
      ⟨extendPacket9 0x19, extendPacket9 0xa9, extendPacket9 0x891⟩], [
      ⟨0, 3, extendPacket9 0x181⟩,
      ⟨0, 5, extendPacket9 0x1980⟩,
      ⟨1, 2, extendPacket9 0x1e00⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x601⟩,
      ⟨2, 4, extendPacket9 0x601⟩,
      ⟨3, 5, extendPacket9 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2e, extendPacket9 0x9e, extendPacket9 0x208a⟩,
      ⟨extendPacket9 0x1f, extendPacket9 0x9f, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x4c, extendPacket9 0xac, extendPacket9 0x198⟩,
      ⟨extendPacket9 0x1, extendPacket9 0xb1, extendPacket9 0x1111⟩], [
      ⟨0, 1, extendPacket9 0x15f3⟩,
      ⟨0, 2, extendPacket9 0x23f1⟩,
      ⟨0, 3, extendPacket9 0x329⟩,
      ⟨0, 4, extendPacket9 0x1472⟩,
      ⟨0, 5, extendPacket9 0x10db⟩,
      ⟨1, 2, extendPacket9 0x1ca8⟩,
      ⟨1, 3, extendPacket9 0x1980⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨2, 4, extendPacket9 0x4a9⟩,
      ⟨2, 5, extendPacket9 0x8da⟩,
      ⟨3, 4, extendPacket9 0x181⟩,
      ⟨3, 5, extendPacket9 0x8da⟩,
      ⟨4, 5, extendPacket9 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x8, extendPacket9 0x8, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x27, extendPacket9 0x27, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x2f, extendPacket9 0x2f, extendPacket9 0x483⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0xa72⟩,
      ⟨0, 3, extendPacket9 0x15f3⟩,
      ⟨1, 2, extendPacket9 0x601⟩,
      ⟨1, 3, extendPacket9 0x10db⟩,
      ⟨2, 3, extendPacket9 0x780⟩,
      ⟨2, 5, extendPacket9 0x601⟩,
      ⟨3, 5, extendPacket9 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x28, extendPacket9 0xa8, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x23, extendPacket9 0xc3, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0xcb, extendPacket9 0x483⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0xa72⟩,
      ⟨0, 3, extendPacket9 0x15f3⟩,
      ⟨1, 2, extendPacket9 0x601⟩,
      ⟨1, 3, extendPacket9 0x10db⟩,
      ⟨2, 3, extendPacket9 0x601⟩,
      ⟨2, 5, extendPacket9 0x601⟩,
      ⟨2, 6, extendPacket9 0x601⟩,
      ⟨3, 5, extendPacket9 0x181⟩,
      ⟨3, 6, extendPacket9 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb, extendPacket9 0x6b, extendPacket9 0x33⟩,
      ⟨extendPacket9 0x13, extendPacket9 0x73, extendPacket9 0x33⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 3, extendPacket9 0x601⟩,
      ⟨0, 4, extendPacket9 0x4a9⟩,
      ⟨0, 5, extendPacket9 0x1980⟩,
      ⟨0, 6, extendPacket9 0x780⟩,
      ⟨1, 3, extendPacket9 0x95b⟩,
      ⟨1, 4, extendPacket9 0x8da⟩,
      ⟨1, 5, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x601⟩,
      ⟨2, 4, extendPacket9 0x601⟩,
      ⟨2, 6, extendPacket9 0x601⟩,
      ⟨3, 5, extendPacket9 0x95b⟩,
      ⟨3, 6, extendPacket9 0x329⟩,
      ⟨4, 5, extendPacket9 0x8da⟩,
      ⟨4, 6, extendPacket9 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xf, extendPacket9 0x8f, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x97, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0x780⟩,
      ⟨0, 3, extendPacket9 0x601⟩,
      ⟨0, 4, extendPacket9 0x4a9⟩,
      ⟨0, 7, extendPacket9 0x1980⟩,
      ⟨1, 3, extendPacket9 0x95b⟩,
      ⟨1, 4, extendPacket9 0x8da⟩,
      ⟨1, 7, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x528⟩,
      ⟨2, 4, extendPacket9 0x4a9⟩,
      ⟨3, 7, extendPacket9 0x95b⟩,
      ⟨4, 7, extendPacket9 0x8da⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x1a, extendPacket9 0xca, extendPacket9 0x1860⟩,
      ⟨extendPacket9 0x2, extendPacket9 0xd2, extendPacket9 0x4242⟩,
      ⟨extendPacket9 0xc, extendPacket9 0xec, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0x2d, extendPacket9 0xfd, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0xc3, extendPacket9 0x3, extendPacket9 0x4803⟩], [
      ⟨0, 1, extendPacket9 0xc73⟩,
      ⟨0, 2, extendPacket9 0x1aa9⟩,
      ⟨0, 3, extendPacket9 0x4a9⟩,
      ⟨0, 4, extendPacket9 0x5183⟩,
      ⟨0, 5, extendPacket9 0x1801⟩,
      ⟨0, 6, extendPacket9 0x5603⟩,
      ⟨0, 7, extendPacket9 0x5183⟩,
      ⟨1, 2, extendPacket9 0x2471⟩,
      ⟨1, 4, extendPacket9 0x8da⟩,
      ⟨1, 6, extendPacket9 0x1273⟩,
      ⟨1, 7, extendPacket9 0x3003⟩,
      ⟨2, 3, extendPacket9 0x601⟩,
      ⟨2, 4, extendPacket9 0x2a8⟩,
      ⟨2, 6, extendPacket9 0xc73⟩,
      ⟨3, 4, extendPacket9 0x181⟩,
      ⟨3, 7, extendPacket9 0x95b⟩,
      ⟨4, 7, extendPacket9 0x8da⟩,
      ⟨5, 6, extendPacket9 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x62, extendPacket9 0x32, extendPacket9 0x6006⟩,
      ⟨extendPacket9 0x4d, extendPacket9 0x1d, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x8e, extendPacket9 0x1e, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0xb1, extendPacket9 0x21, extendPacket9 0x2d00⟩,
      ⟨extendPacket9 0xa1, extendPacket9 0x31, extendPacket9 0x505⟩], [
      ⟨0, 1, extendPacket9 0x5df0⟩,
      ⟨0, 2, extendPacket9 0x6a73⟩,
      ⟨0, 3, extendPacket9 0x4271⟩,
      ⟨0, 4, extendPacket9 0x115a⟩,
      ⟨0, 5, extendPacket9 0x4803⟩,
      ⟨1, 2, extendPacket9 0xc73⟩,
      ⟨1, 3, extendPacket9 0x95b⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨1, 5, extendPacket9 0x2802⟩,
      ⟨2, 4, extendPacket9 0x2471⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xa, extendPacket9 0xda, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x1c, extendPacket9 0xfc, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0x55, extendPacket9 0x5, extendPacket9 0x909⟩,
      ⟨extendPacket9 0xa7, extendPacket9 0x7, extendPacket9 0x303⟩], [
      ⟨0, 1, extendPacket9 0x95b⟩,
      ⟨0, 2, extendPacket9 0x2a8⟩,
      ⟨0, 5, extendPacket9 0x528⟩,
      ⟨1, 2, extendPacket9 0x2802⟩,
      ⟨1, 3, extendPacket9 0x8da⟩,
      ⟨1, 4, extendPacket9 0x8da⟩,
      ⟨1, 6, extendPacket9 0xa72⟩,
      ⟨1, 7, extendPacket9 0x2802⟩,
      ⟨2, 3, extendPacket9 0x2a8⟩,
      ⟨2, 4, extendPacket9 0x2a8⟩,
      ⟨2, 5, extendPacket9 0x4a9⟩,
      ⟨2, 6, extendPacket9 0x2a8⟩,
      ⟨2, 7, extendPacket9 0x2a8⟩,
      ⟨3, 5, extendPacket9 0x181⟩,
      ⟨5, 6, extendPacket9 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x64, extendPacket9 0x4, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0xfa, extendPacket9 0xa, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x5d, extendPacket9 0xd, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x45, extendPacket9 0x15, extendPacket9 0x909⟩], [
      ⟨0, 2, extendPacket9 0xdf2⟩,
      ⟨0, 3, extendPacket9 0x15f3⟩,
      ⟨0, 4, extendPacket9 0x15f3⟩,
      ⟨1, 2, extendPacket9 0x601⟩,
      ⟨1, 3, extendPacket9 0x181⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x2a8⟩,
      ⟨2, 4, extendPacket9 0x4a9⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x9e, extendPacket9 0xe, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x74, extendPacket9 0x14, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0xb7, extendPacket9 0x17, extendPacket9 0x303⟩,
      ⟨extendPacket9 0xbf, extendPacket9 0x1f, extendPacket9 0x483⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0xa72⟩,
      ⟨0, 3, extendPacket9 0x15f3⟩,
      ⟨1, 2, extendPacket9 0x601⟩,
      ⟨1, 3, extendPacket9 0x95b⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨3, 4, extendPacket9 0x181⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x96, extendPacket9 0x6, extendPacket9 0x6600⟩,
      ⟨extendPacket9 0x43, extendPacket9 0x23, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x7a, extendPacket9 0x2a, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0x4b, extendPacket9 0x2b, extendPacket9 0x4803⟩], [
      ⟨0, 1, extendPacket9 0x1980⟩,
      ⟨0, 2, extendPacket9 0x7272⟩,
      ⟨0, 3, extendPacket9 0x4271⟩,
      ⟨0, 5, extendPacket9 0x5002⟩,
      ⟨1, 2, extendPacket9 0x1801⟩,
      ⟨1, 3, extendPacket9 0x115a⟩,
      ⟨1, 5, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x601⟩,
      ⟨2, 5, extendPacket9 0x2e03⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x14, extendPacket9 0xf4, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0xcb, extendPacket9 0xb, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0xaf, extendPacket9 0xf, extendPacket9 0x4803⟩], [
      ⟨0, 1, extendPacket9 0x58d8⟩,
      ⟨0, 2, extendPacket9 0x2471⟩,
      ⟨0, 3, extendPacket9 0x4470⟩,
      ⟨0, 4, extendPacket9 0x4470⟩,
      ⟨0, 5, extendPacket9 0x5002⟩,
      ⟨0, 6, extendPacket9 0x5002⟩,
      ⟨0, 7, extendPacket9 0x5002⟩,
      ⟨1, 2, extendPacket9 0x3003⟩,
      ⟨1, 3, extendPacket9 0x1801⟩,
      ⟨1, 4, extendPacket9 0x1801⟩,
      ⟨2, 3, extendPacket9 0x2471⟩,
      ⟨2, 4, extendPacket9 0x2471⟩,
      ⟨2, 5, extendPacket9 0x2802⟩,
      ⟨2, 6, extendPacket9 0x2802⟩,
      ⟨2, 7, extendPacket9 0x2802⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
