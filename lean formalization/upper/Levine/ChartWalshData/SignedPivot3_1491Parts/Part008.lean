import Levine.ChartWalshData.SignedPivot3_1491Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket5 0x11, extendPacket5 0x5501⟩,
    ⟨extendPacket5 0x72, extendPacket5 0x4b02⟩,
    ⟨extendPacket5 0x64, extendPacket5 0x5548⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x30, extendPacket5 0x544⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x510⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x2820⟩], [
    ⟨16, [
      ⟨extendPacket5 0x72, extendPacket5 0x2, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x8, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x31, extendPacket5 0x1144⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x52, extendPacket5 0x2244⟩], [
      ⟨0, 1, extendPacket5 0x4114⟩,
      ⟨0, 3, extendPacket5 0x5002⟩,
      ⟨0, 4, extendPacket5 0x504e⟩,
      ⟨0, 5, extendPacket5 0x5002⟩,
      ⟨1, 2, extendPacket5 0x780⟩,
      ⟨1, 4, extendPacket5 0x4245⟩,
      ⟨1, 5, extendPacket5 0x4589⟩,
      ⟨1, 6, extendPacket5 0x2a80⟩,
      ⟨2, 3, extendPacket5 0x351⟩,
      ⟨3, 4, extendPacket5 0x2173⟩,
      ⟨3, 6, extendPacket5 0x2802⟩,
      ⟨4, 5, extendPacket5 0x4c⟩,
      ⟨4, 6, extendPacket5 0x4c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x1, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x11, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x15, extendPacket5 0x505⟩], [
      ⟨0, 2, extendPacket5 0x4d1⟩,
      ⟨0, 4, extendPacket5 0x445a⟩,
      ⟨2, 4, extendPacket5 0x1116⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19, extendPacket5 0x9, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x39, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x55, extendPacket5 0x2805⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 2, extendPacket5 0x1d3⟩,
      ⟨0, 3, extendPacket5 0x31d⟩,
      ⟨0, 4, extendPacket5 0x115a⟩,
      ⟨0, 5, extendPacket5 0x1089⟩,
      ⟨0, 6, extendPacket5 0x19f⟩,
      ⟨1, 2, extendPacket5 0xda0⟩,
      ⟨1, 4, extendPacket5 0xa20⟩,
      ⟨2, 3, extendPacket5 0x2173⟩,
      ⟨2, 4, extendPacket5 0x1116⟩,
      ⟨2, 5, extendPacket5 0x10c5⟩,
      ⟨2, 6, extendPacket5 0x1d3⟩,
      ⟨3, 4, extendPacket5 0x20ec⟩,
      ⟨3, 5, extendPacket5 0x282⟩,
      ⟨3, 6, extendPacket5 0x2802⟩,
      ⟨4, 5, extendPacket5 0x4c⟩,
      ⟨4, 6, extendPacket5 0x4c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x7, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 3, extendPacket5 0x31d⟩,
      ⟨1, 3, extendPacket5 0x502⟩,
      ⟨2, 3, extendPacket5 0x4c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x3e, extendPacket5 0x1e⟩], [
      ⟨1, 3, extendPacket5 0x502⟩,
      ⟨1, 5, extendPacket5 0x780⟩,
      ⟨2, 3, extendPacket5 0x4c⟩,
      ⟨3, 4, extendPacket5 0x4c⟩,
      ⟨3, 5, extendPacket5 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c, extendPacket5 0x4c, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x5d, extendPacket5 0x2a8⟩], [
      ⟨0, 1, extendPacket5 0xda0⟩,
      ⟨0, 2, extendPacket5 0x4c⟩,
      ⟨0, 3, extendPacket5 0x282⟩,
      ⟨0, 4, extendPacket5 0x115a⟩,
      ⟨0, 6, extendPacket5 0x8a2⟩,
      ⟨1, 2, extendPacket5 0x780⟩,
      ⟨1, 4, extendPacket5 0xa20⟩,
      ⟨2, 3, extendPacket5 0x351⟩,
      ⟨2, 4, extendPacket5 0x1089⟩,
      ⟨3, 4, extendPacket5 0x1d3⟩,
      ⟨4, 6, extendPacket5 0x8a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa, extendPacket5 0x5a, extendPacket5 0x1122⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x1122⟩], [
      ⟨0, 1, extendPacket5 0x8a2⟩,
      ⟨0, 3, extendPacket5 0x1116⟩,
      ⟨0, 4, extendPacket5 0x5002⟩,
      ⟨0, 5, extendPacket5 0x5002⟩,
      ⟨0, 6, extendPacket5 0x8a2⟩,
      ⟨1, 2, extendPacket5 0x4d1⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨1, 4, extendPacket5 0x49fa⟩,
      ⟨1, 5, extendPacket5 0x4d2b⟩,
      ⟨1, 6, extendPacket5 0x299d⟩,
      ⟨3, 6, extendPacket5 0x93d⟩,
      ⟨4, 6, extendPacket5 0x8a2⟩,
      ⟨5, 6, extendPacket5 0x8a2⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x64, extendPacket5 0x4, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x37, extendPacket5 0x17, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x5c, extendPacket5 0x1c, extendPacket5 0x2d00⟩,
      ⟨extendPacket5 0x4d, extendPacket5 0x1d, extendPacket5 0x120c⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x1e, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0x49b6⟩,
      ⟨0, 3, extendPacket5 0x5500⟩,
      ⟨0, 4, extendPacket5 0x1414⟩,
      ⟨1, 2, extendPacket5 0x31d⟩,
      ⟨1, 3, extendPacket5 0x2b1f⟩,
      ⟨1, 4, extendPacket5 0x4114⟩,
      ⟨2, 3, extendPacket5 0x31d⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x44, extendPacket5 0x24, extendPacket5 0x5050⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x64, extendPacket5 0x7878⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x6b, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0xe, extendPacket5 0x208a⟩], [
      ⟨0, 1, extendPacket5 0x282⟩,
      ⟨0, 3, extendPacket5 0x282⟩,
      ⟨0, 5, extendPacket5 0x5002⟩,
      ⟨0, 6, extendPacket5 0x58a0⟩,
      ⟨1, 2, extendPacket5 0x19f⟩,
      ⟨1, 3, extendPacket5 0x93d⟩,
      ⟨1, 5, extendPacket5 0x408b⟩,
      ⟨1, 6, extendPacket5 0x213f⟩,
      ⟨2, 3, extendPacket5 0x19f⟩,
      ⟨2, 5, extendPacket5 0x1089⟩,
      ⟨2, 6, extendPacket5 0x8ee⟩,
      ⟨3, 5, extendPacket5 0x20a0⟩,
      ⟨3, 6, extendPacket5 0x20a0⟩,
      ⟨5, 6, extendPacket5 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x7a, extendPacket5 0xa, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0x7d, extendPacket5 0xd, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x19, extendPacket5 0x2244⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x1a, extendPacket5 0x1144⟩], [
      ⟨0, 2, extendPacket5 0x502⟩,
      ⟨0, 3, extendPacket5 0x20a0⟩,
      ⟨0, 4, extendPacket5 0x504e⟩,
      ⟨1, 2, extendPacket5 0x780⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 4, extendPacket5 0x4245⟩,
      ⟨2, 3, extendPacket5 0x1d3⟩,
      ⟨3, 4, extendPacket5 0x2173⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x6b, extendPacket5 0xb, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x3f, extendPacket5 0x1f, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x43, extendPacket5 0x23, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x27, extendPacket5 0x27, extendPacket5 0x4209⟩], [
      ⟨0, 2, extendPacket5 0x40c7⟩,
      ⟨0, 3, extendPacket5 0x4114⟩,
      ⟨0, 4, extendPacket5 0x115a⟩,
      ⟨0, 5, extendPacket5 0x5002⟩,
      ⟨1, 2, extendPacket5 0x1d3⟩,
      ⟨1, 3, extendPacket5 0x502⟩,
      ⟨1, 4, extendPacket5 0x1d3⟩,
      ⟨1, 5, extendPacket5 0x502⟩,
      ⟨2, 3, extendPacket5 0x23bd⟩,
      ⟨2, 4, extendPacket5 0x1089⟩,
      ⟨2, 5, extendPacket5 0x1089⟩,
      ⟨3, 4, extendPacket5 0x20a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xc, extendPacket5 0x6c, extendPacket5 0x348⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x53, extendPacket5 0x13, extendPacket5 0x942⟩], [
      ⟨0, 1, extendPacket5 0x8a2⟩,
      ⟨0, 4, extendPacket5 0x4158⟩,
      ⟨1, 2, extendPacket5 0xc3f⟩,
      ⟨1, 3, extendPacket5 0x31d⟩,
      ⟨1, 4, extendPacket5 0x49fa⟩,
      ⟨1, 5, extendPacket5 0x780⟩,
      ⟨1, 6, extendPacket5 0x31d⟩,
      ⟨2, 3, extendPacket5 0x4c⟩,
      ⟨2, 4, extendPacket5 0x1d3⟩,
      ⟨2, 5, extendPacket5 0x4c⟩,
      ⟨2, 6, extendPacket5 0x4c⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x63, extendPacket5 0x3, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x42, extendPacket5 0x12, extendPacket5 0x606⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x16, extendPacket5 0x1806⟩], [
      ⟨0, 1, extendPacket5 0xa20⟩,
      ⟨0, 2, extendPacket5 0x1116⟩,
      ⟨0, 4, extendPacket5 0x502⟩,
      ⟨1, 2, extendPacket5 0x8a2⟩,
      ⟨1, 4, extendPacket5 0xa20⟩,
      ⟨2, 4, extendPacket5 0x1116⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x5b, extendPacket5 0x1b, extendPacket5 0x2442⟩,
      ⟨extendPacket5 0x55, extendPacket5 0x25, extendPacket5 0x550⟩,
      ⟨extendPacket5 0x5a, extendPacket5 0x2a, extendPacket5 0x2112⟩], [
      ⟨0, 1, extendPacket5 0x282⟩,
      ⟨0, 2, extendPacket5 0x502⟩,
      ⟨0, 3, extendPacket5 0x2720⟩,
      ⟨0, 4, extendPacket5 0x502⟩,
      ⟨0, 5, extendPacket5 0x4416⟩,
      ⟨1, 4, extendPacket5 0x1d3⟩,
      ⟨1, 5, extendPacket5 0x4416⟩,
      ⟨2, 4, extendPacket5 0x1d3⟩,
      ⟨2, 5, extendPacket5 0x1d3⟩,
      ⟨3, 4, extendPacket5 0x2173⟩,
      ⟨3, 5, extendPacket5 0x213f⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x6c, extendPacket5 0xc, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x36, extendPacket5 0x26, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x3e, extendPacket5 0x2e, extendPacket5 0x208a⟩], [
      ⟨1, 2, extendPacket5 0x780⟩,
      ⟨1, 3, extendPacket5 0x2f82⟩,
      ⟨1, 5, extendPacket5 0xa20⟩,
      ⟨2, 3, extendPacket5 0x31d⟩,
      ⟨3, 5, extendPacket5 0x20a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x4b, extendPacket5 0x2b, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x4c, extendPacket5 0x2c, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x17, extendPacket5 0x37, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 2, extendPacket5 0x4d1⟩,
      ⟨0, 3, extendPacket5 0x19f⟩,
      ⟨0, 4, extendPacket5 0x1d3⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x282⟩,
      ⟨1, 4, extendPacket5 0x282⟩,
      ⟨2, 3, extendPacket5 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 1491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1491 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 1491 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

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

end Levine.ChartWalshPrice.SignedPivot3_1491
