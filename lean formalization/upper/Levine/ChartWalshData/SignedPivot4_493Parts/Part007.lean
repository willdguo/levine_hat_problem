import Levine.ChartWalshData.SignedPivot4_493Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 493 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 493 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 493 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x5301⟩,
    ⟨extendPacket4 0xf2, extendPacket4 0x6002⟩,
    ⟨extendPacket4 0xa4, extendPacket4 0x7d08⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x310⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x320⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x540⟩], [
    ⟨16, [
      ⟨extendPacket4 0x63, extendPacket4 0x23, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x3d, extendPacket4 0x2d, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x2e, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x45, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x55, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x56, extendPacket4 0x606⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x5d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x5e, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x52b3⟩,
      ⟨0, 2, extendPacket4 0x1709⟩,
      ⟨0, 3, extendPacket4 0x13c1⟩,
      ⟨0, 4, extendPacket4 0x348⟩,
      ⟨0, 5, extendPacket4 0x43c3⟩,
      ⟨0, 6, extendPacket4 0x43c3⟩,
      ⟨1, 2, extendPacket4 0x25bb⟩,
      ⟨1, 3, extendPacket4 0x1f9⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨1, 6, extendPacket4 0x6001⟩,
      ⟨2, 4, extendPacket4 0x531⟩,
      ⟨2, 5, extendPacket4 0x4c8⟩,
      ⟨2, 6, extendPacket4 0x348⟩,
      ⟨3, 4, extendPacket4 0x1f9⟩,
      ⟨3, 5, extendPacket4 0x4c8⟩,
      ⟨3, 6, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3b, extendPacket4 0x1b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x35, extendPacket4 0x25, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x35, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x3d, extendPacket4 0x285⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x43c3⟩,
      ⟨0, 2, extendPacket4 0x4b4b⟩,
      ⟨0, 3, extendPacket4 0x348⟩,
      ⟨0, 4, extendPacket4 0x43c3⟩,
      ⟨0, 5, extendPacket4 0x408b⟩,
      ⟨1, 2, extendPacket4 0x4ccb⟩,
      ⟨1, 3, extendPacket4 0x1f9⟩,
      ⟨1, 4, extendPacket4 0x408b⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨2, 3, extendPacket4 0x4c8⟩,
      ⟨2, 5, extendPacket4 0x780⟩,
      ⟨3, 5, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8c, extendPacket4 0x6c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x31, extendPacket4 0xc1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x12, extendPacket4 0xc2, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x39, extendPacket4 0xc9, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0xa0, extendPacket4 0xe0, extendPacket4 0x550⟩,
      ⟨extendPacket4 0x4, extendPacket4 0xe4, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0x348⟩,
      ⟨0, 2, extendPacket4 0x23c2⟩,
      ⟨0, 3, extendPacket4 0x43c3⟩,
      ⟨0, 5, extendPacket4 0x348⟩,
      ⟨1, 2, extendPacket4 0x531⟩,
      ⟨1, 3, extendPacket4 0x6001⟩,
      ⟨2, 3, extendPacket4 0x1f9⟩,
      ⟨2, 5, extendPacket4 0x2b1⟩,
      ⟨2, 6, extendPacket4 0x780⟩,
      ⟨2, 7, extendPacket4 0x1f9⟩,
      ⟨3, 5, extendPacket4 0x4c8⟩,
      ⟨3, 6, extendPacket4 0x531⟩,
      ⟨3, 7, extendPacket4 0x1f9⟩,
      ⟨6, 7, extendPacket4 0x2b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xfc, extendPacket4 0x3c, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x8c, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x11, extendPacket4 0xa1, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x32, extendPacket4 0xa2, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x19, extendPacket4 0xa9, extendPacket4 0x20c1⟩], [
      ⟨0, 1, extendPacket4 0x348⟩,
      ⟨0, 2, extendPacket4 0x2442⟩,
      ⟨0, 3, extendPacket4 0x43c3⟩,
      ⟨0, 5, extendPacket4 0x1238⟩,
      ⟨0, 7, extendPacket4 0x348⟩,
      ⟨1, 2, extendPacket4 0x531⟩,
      ⟨1, 3, extendPacket4 0x6001⟩,
      ⟨2, 3, extendPacket4 0x2b1⟩,
      ⟨2, 4, extendPacket4 0x1f9⟩,
      ⟨2, 5, extendPacket4 0x15b8⟩,
      ⟨2, 7, extendPacket4 0x1f9⟩,
      ⟨3, 4, extendPacket4 0x1f9⟩,
      ⟨3, 5, extendPacket4 0x531⟩,
      ⟨3, 7, extendPacket4 0x2b1⟩,
      ⟨4, 5, extendPacket4 0x1f9⟩,
      ⟨5, 7, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9, extendPacket4 0xb9, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0xba, extendPacket4 0x186⟩,
      ⟨extendPacket4 0xe0, extendPacket4 0xc0, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x21, extendPacket4 0xd1, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x2, extendPacket4 0xd2, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x61f8⟩,
      ⟨0, 2, extendPacket4 0x2442⟩,
      ⟨0, 3, extendPacket4 0x43c3⟩,
      ⟨0, 4, extendPacket4 0x348⟩,
      ⟨0, 5, extendPacket4 0x43c3⟩,
      ⟨0, 6, extendPacket4 0x43c3⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨1, 6, extendPacket4 0x4172⟩,
      ⟨1, 7, extendPacket4 0x1f9⟩,
      ⟨2, 4, extendPacket4 0x531⟩,
      ⟨4, 6, extendPacket4 0x1f9⟩,
      ⟨4, 7, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xec, extendPacket4 0x2c, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x4d, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0x4e, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x408b⟩,
      ⟨0, 2, extendPacket4 0x43c3⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨0, 5, extendPacket4 0x51fb⟩,
      ⟨1, 2, extendPacket4 0x408b⟩,
      ⟨1, 3, extendPacket4 0x4172⟩,
      ⟨1, 5, extendPacket4 0x4172⟩,
      ⟨1, 6, extendPacket4 0x1f9⟩,
      ⟨2, 5, extendPacket4 0x1238⟩,
      ⟨2, 6, extendPacket4 0x1f9⟩,
      ⟨3, 5, extendPacket4 0x1f9⟩,
      ⟨3, 6, extendPacket4 0x1f9⟩,
      ⟨5, 6, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3c, extendPacket4 0x9c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x3a, extendPacket4 0xaa, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x1, extendPacket4 0xb1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x22, extendPacket4 0xb2, extendPacket4 0x4242⟩], [
      ⟨0, 1, extendPacket4 0x1238⟩,
      ⟨0, 3, extendPacket4 0x534a⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨0, 5, extendPacket4 0x348⟩,
      ⟨0, 7, extendPacket4 0x780⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0x408b⟩,
      ⟨2, 3, extendPacket4 0x780⟩,
      ⟨3, 4, extendPacket4 0x1f9⟩,
      ⟨3, 5, extendPacket4 0x4c8⟩,
      ⟨3, 7, extendPacket4 0x348⟩,
      ⟨4, 7, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2b, extendPacket4 0xb, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x33, extendPacket4 0x13, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x18, extendPacket4 0x780⟩], [
      ⟨0, 1, extendPacket4 0x62b0⟩,
      ⟨0, 2, extendPacket4 0x2442⟩,
      ⟨0, 3, extendPacket4 0x43c3⟩,
      ⟨0, 4, extendPacket4 0x408b⟩,
      ⟨1, 2, extendPacket4 0x531⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 4, extendPacket4 0x408b⟩,
      ⟨2, 4, extendPacket4 0x531⟩,
      ⟨3, 4, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x43, extendPacket4 0x43, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x38, extendPacket4 0x78, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x7b, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x7088⟩,
      ⟨0, 2, extendPacket4 0xc40⟩,
      ⟨0, 3, extendPacket4 0x1441⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x971⟩,
      ⟨1, 3, extendPacket4 0x2173⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x23, extendPacket4 0x3, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x8, extendPacket4 0x3300⟩], [
      ⟨0, 1, extendPacket4 0x73c0⟩,
      ⟨0, 3, extendPacket4 0x534a⟩,
      ⟨1, 3, extendPacket4 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x36, extendPacket4 0x46, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x68, extendPacket4 0x1e00⟩], [
      ⟨0, 1, extendPacket4 0x1238⟩,
      ⟨0, 2, extendPacket4 0x1170⟩,
      ⟨0, 3, extendPacket4 0x1238⟩,
      ⟨0, 5, extendPacket4 0x348⟩,
      ⟨1, 2, extendPacket4 0xc40⟩,
      ⟨2, 3, extendPacket4 0xc40⟩,
      ⟨2, 5, extendPacket4 0x1f81⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x6b, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x73, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x61f8⟩,
      ⟨0, 2, extendPacket4 0x2442⟩,
      ⟨0, 3, extendPacket4 0x4443⟩,
      ⟨0, 4, extendPacket4 0x408b⟩,
      ⟨1, 3, extendPacket4 0x4172⟩,
      ⟨1, 4, extendPacket4 0x408b⟩,
      ⟨2, 5, extendPacket4 0x780⟩,
      ⟨2, 6, extendPacket4 0x780⟩,
      ⟨3, 5, extendPacket4 0x531⟩,
      ⟨3, 6, extendPacket4 0x531⟩,
      ⟨4, 5, extendPacket4 0x1f9⟩,
      ⟨4, 6, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x24, extendPacket4 0x84, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x87, extendPacket4 0x4848⟩], [
      ⟨0, 1, extendPacket4 0x61f8⟩,
      ⟨0, 2, extendPacket4 0x2cca⟩,
      ⟨0, 7, extendPacket4 0x4c8⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 7, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x8f, extendPacket4 0x3048⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x94, extendPacket4 0x3048⟩], [
      ⟨0, 1, extendPacket4 0x7088⟩,
      ⟨0, 2, extendPacket4 0x348⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨0, 7, extendPacket4 0x348⟩,
      ⟨1, 2, extendPacket4 0x1f9⟩,
      ⟨1, 3, extendPacket4 0x6001⟩,
      ⟨1, 4, extendPacket4 0x6001⟩,
      ⟨1, 7, extendPacket4 0x1f9⟩,
      ⟨2, 3, extendPacket4 0x348⟩,
      ⟨2, 4, extendPacket4 0x1f9⟩,
      ⟨3, 7, extendPacket4 0x348⟩,
      ⟨4, 7, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x17, extendPacket4 0x97, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x9f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x61f8⟩,
      ⟨0, 2, extendPacket4 0x23c2⟩,
      ⟨0, 3, extendPacket4 0x4443⟩,
      ⟨0, 7, extendPacket4 0x780⟩,
      ⟨1, 3, extendPacket4 0x4172⟩,
      ⟨2, 3, extendPacket4 0x348⟩,
      ⟨3, 7, extendPacket4 0x348⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493
