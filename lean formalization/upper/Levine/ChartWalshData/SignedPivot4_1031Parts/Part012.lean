import Levine.ChartWalshData.SignedPivot4_1031Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 1031 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1031 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 1031 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket7 0x71, extendPacket7 0x5001⟩,
    ⟨extendPacket7 0xb2, extendPacket7 0x4e02⟩,
    ⟨extendPacket7 0x84, extendPacket7 0x5048⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x7a80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x50⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x500⟩,
    ⟨extendPacket7 0xa0, extendPacket7 0x2860⟩], [
    ⟨16, [
      ⟨extendPacket7 0xdd, extendPacket7 0x6d, extendPacket7 0x2d00⟩,
      ⟨extendPacket7 0x70, extendPacket7 0x70, extendPacket7 0x550⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x84, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x8d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0xde, extendPacket7 0x8e, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x4a, extendPacket7 0x9a, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0x43, extendPacket7 0xa3, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x4aab⟩,
      ⟨0, 2, extendPacket7 0x408b⟩,
      ⟨0, 3, extendPacket7 0x32ab⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x40f3⟩,
      ⟨0, 6, extendPacket7 0x502⟩,
      ⟨0, 7, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x5a22⟩,
      ⟨1, 3, extendPacket7 0x8a2⟩,
      ⟨1, 4, extendPacket7 0x4829⟩,
      ⟨1, 5, extendPacket7 0x4ad3⟩,
      ⟨1, 6, extendPacket7 0xa20⟩,
      ⟨1, 7, extendPacket7 0xa20⟩,
      ⟨2, 3, extendPacket7 0x120b⟩,
      ⟨2, 6, extendPacket7 0x502⟩,
      ⟨3, 5, extendPacket7 0x2222⟩,
      ⟨3, 6, extendPacket7 0x2720⟩,
      ⟨3, 7, extendPacket7 0x225a⟩,
      ⟨4, 5, extendPacket7 0x78⟩,
      ⟨4, 6, extendPacket7 0x502⟩,
      ⟨4, 7, extendPacket7 0x78⟩,
      ⟨5, 6, extendPacket7 0x78⟩,
      ⟨5, 7, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x29, extendPacket7 0x19, extendPacket7 0x285⟩,
      ⟨extendPacket7 0xdc, extendPacket7 0x1c, extendPacket7 0x8c4⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x57, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0xdb, extendPacket7 0x5b, extendPacket7 0x186⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x5e, extendPacket7 0x186⟩], [
      ⟨0, 1, extendPacket7 0x1d29⟩,
      ⟨0, 2, extendPacket7 0x1089⟩,
      ⟨0, 3, extendPacket7 0x120b⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x5002⟩,
      ⟨0, 6, extendPacket7 0x4589⟩,
      ⟨0, 7, extendPacket7 0x8da⟩,
      ⟨1, 2, extendPacket7 0x15f3⟩,
      ⟨1, 3, extendPacket7 0xa20⟩,
      ⟨1, 4, extendPacket7 0x4aab⟩,
      ⟨1, 5, extendPacket7 0x4aab⟩,
      ⟨1, 6, extendPacket7 0x408b⟩,
      ⟨2, 3, extendPacket7 0x1273⟩,
      ⟨2, 4, extendPacket7 0x1089⟩,
      ⟨2, 5, extendPacket7 0x1089⟩,
      ⟨2, 6, extendPacket7 0x57a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x51, extendPacket7 0x21, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x41, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x48, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x61, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0xd2, extendPacket7 0x62, extendPacket7 0x942⟩,
      ⟨extendPacket7 0x27, extendPacket7 0x67, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x120b⟩,
      ⟨0, 2, extendPacket7 0x40f3⟩,
      ⟨0, 3, extendPacket7 0x5002⟩,
      ⟨0, 6, extendPacket7 0x5500⟩,
      ⟨1, 2, extendPacket7 0x4773⟩,
      ⟨1, 3, extendPacket7 0x5f20⟩,
      ⟨1, 5, extendPacket7 0x4fa9⟩,
      ⟨2, 6, extendPacket7 0x502⟩,
      ⟨5, 6, extendPacket7 0x57a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf2, extendPacket7 0x42, extendPacket7 0x4b00⟩,
      ⟨extendPacket7 0xd4, extendPacket7 0x54, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x60, extendPacket7 0x60, extendPacket7 0x550⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x7e, extendPacket7 0x2112⟩,
      ⟨extendPacket7 0xd1, extendPacket7 0x81, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0x12, extendPacket7 0x82, extendPacket7 0x2222⟩], [
      ⟨0, 1, extendPacket7 0x58a0⟩,
      ⟨0, 2, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x5002⟩,
      ⟨0, 7, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x1fd3⟩,
      ⟨1, 3, extendPacket7 0x502⟩,
      ⟨1, 4, extendPacket7 0x470b⟩,
      ⟨1, 5, extendPacket7 0x4773⟩,
      ⟨1, 6, extendPacket7 0x8a2⟩,
      ⟨1, 7, extendPacket7 0x8a2⟩,
      ⟨2, 3, extendPacket7 0x2222⟩,
      ⟨2, 4, extendPacket7 0x10f1⟩,
      ⟨2, 5, extendPacket7 0x10f1⟩,
      ⟨2, 6, extendPacket7 0x10f1⟩,
      ⟨2, 7, extendPacket7 0x1853⟩,
      ⟨3, 4, extendPacket7 0x2222⟩,
      ⟨3, 5, extendPacket7 0x225a⟩,
      ⟨3, 6, extendPacket7 0x2720⟩,
      ⟨3, 7, extendPacket7 0x225a⟩,
      ⟨4, 5, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1, extendPacket7 0x71, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x49, extendPacket7 0x79, extendPacket7 0x2d0⟩,
      ⟨extendPacket7 0x55, extendPacket7 0x85, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x9d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0xb, extendPacket7 0xab, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x22, extendPacket7 0xb2, extendPacket7 0x2222⟩], [
      ⟨0, 1, extendPacket7 0x408b⟩,
      ⟨0, 2, extendPacket7 0x40f3⟩,
      ⟨0, 3, extendPacket7 0x2222⟩,
      ⟨0, 4, extendPacket7 0x408b⟩,
      ⟨0, 5, extendPacket7 0x1089⟩,
      ⟨0, 6, extendPacket7 0x5002⟩,
      ⟨0, 7, extendPacket7 0x507a⟩,
      ⟨1, 2, extendPacket7 0x4271⟩,
      ⟨1, 3, extendPacket7 0x6a0b⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 7, extendPacket7 0x78⟩,
      ⟨2, 3, extendPacket7 0x32ab⟩,
      ⟨2, 4, extendPacket7 0x78⟩,
      ⟨2, 7, extendPacket7 0x8a2⟩,
      ⟨3, 4, extendPacket7 0x2222⟩,
      ⟨3, 5, extendPacket7 0x20d8⟩,
      ⟨3, 6, extendPacket7 0x282⟩,
      ⟨3, 7, extendPacket7 0x282⟩,
      ⟨4, 7, extendPacket7 0x78⟩,
      ⟨5, 7, extendPacket7 0x8a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x39, extendPacket7 0x9, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0xd3, extendPacket7 0x13, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x29, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0xda, extendPacket7 0x2a, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x120b⟩,
      ⟨0, 2, extendPacket7 0x40f3⟩,
      ⟨0, 3, extendPacket7 0x5280⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x4773⟩,
      ⟨1, 3, extendPacket7 0x5f20⟩,
      ⟨1, 4, extendPacket7 0x4fa9⟩,
      ⟨1, 5, extendPacket7 0x4589⟩,
      ⟨2, 3, extendPacket7 0x282⟩,
      ⟨3, 5, extendPacket7 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x48, extendPacket7 0x8, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0xfa, extendPacket7 0xa, extendPacket7 0x3480⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x16, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x140a⟩], [
      ⟨0, 1, extendPacket7 0x5da2⟩,
      ⟨0, 2, extendPacket7 0x78⟩,
      ⟨0, 3, extendPacket7 0x5002⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 7, extendPacket7 0x8da⟩,
      ⟨1, 2, extendPacket7 0xda0⟩,
      ⟨1, 3, extendPacket7 0x7a82⟩,
      ⟨1, 4, extendPacket7 0x4fa9⟩,
      ⟨2, 3, extendPacket7 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x41, extendPacket7 0x31, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x39, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x4e, extendPacket7 0x3e, extendPacket7 0x1e⟩], [
      ⟨0, 1, extendPacket7 0x5280⟩,
      ⟨0, 3, extendPacket7 0x4209⟩,
      ⟨1, 3, extendPacket7 0x5002⟩,
      ⟨2, 3, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x21, extendPacket7 0x51, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x58, extendPacket7 0x7f80⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x6e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x46, extendPacket7 0x76, extendPacket7 0xa0a⟩], [
      ⟨0, 2, extendPacket7 0x5002⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 6, extendPacket7 0x502⟩,
      ⟨1, 2, extendPacket7 0x58a0⟩,
      ⟨1, 3, extendPacket7 0x7a82⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 5, extendPacket7 0xa20⟩,
      ⟨2, 3, extendPacket7 0x32ab⟩,
      ⟨2, 4, extendPacket7 0x1089⟩,
      ⟨3, 4, extendPacket7 0x20a0⟩,
      ⟨3, 5, extendPacket7 0x20a0⟩,
      ⟨3, 6, extendPacket7 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6c, extendPacket7 0x8c, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x45, extendPacket7 0x95, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xd6, extendPacket7 0xc6, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0xca, extendPacket7 0x8a2⟩], [
      ⟨0, 1, extendPacket7 0xa20⟩,
      ⟨0, 2, extendPacket7 0x507a⟩,
      ⟨0, 3, extendPacket7 0x7220⟩,
      ⟨0, 7, extendPacket7 0x78⟩,
      ⟨1, 2, extendPacket7 0x5002⟩,
      ⟨1, 3, extendPacket7 0x7a82⟩,
      ⟨1, 4, extendPacket7 0xa20⟩,
      ⟨1, 6, extendPacket7 0xa20⟩,
      ⟨2, 3, extendPacket7 0x1089⟩,
      ⟨2, 4, extendPacket7 0x78⟩,
      ⟨2, 7, extendPacket7 0x8a2⟩,
      ⟨3, 4, extendPacket7 0x2222⟩,
      ⟨3, 6, extendPacket7 0x20a0⟩,
      ⟨4, 7, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x28, extendPacket7 0x68, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x8b, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x92, extendPacket7 0x2222⟩], [
      ⟨0, 1, extendPacket7 0x282⟩,
      ⟨0, 3, extendPacket7 0x282⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 7, extendPacket7 0x8a2⟩,
      ⟨1, 2, extendPacket7 0x10f1⟩,
      ⟨1, 3, extendPacket7 0x32ab⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 5, extendPacket7 0xa20⟩,
      ⟨1, 6, extendPacket7 0xa20⟩,
      ⟨1, 7, extendPacket7 0xa58⟩,
      ⟨2, 4, extendPacket7 0x10f1⟩,
      ⟨3, 4, extendPacket7 0x2222⟩,
      ⟨3, 5, extendPacket7 0x20a0⟩,
      ⟨3, 6, extendPacket7 0x20a0⟩,
      ⟨3, 7, extendPacket7 0x20a0⟩,
      ⟨4, 7, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x14, extendPacket7 0xb4, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0xbb, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x23, extendPacket7 0xc3, extendPacket7 0x3003⟩], [
      ⟨0, 1, extendPacket7 0x58a0⟩,
      ⟨0, 2, extendPacket7 0x5002⟩,
      ⟨0, 3, extendPacket7 0x602b⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨0, 5, extendPacket7 0x1089⟩,
      ⟨0, 6, extendPacket7 0x1089⟩,
      ⟨1, 2, extendPacket7 0xa20⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨1, 6, extendPacket7 0x282⟩,
      ⟨2, 3, extendPacket7 0x2222⟩,
      ⟨3, 4, extendPacket7 0x2222⟩,
      ⟨3, 5, extendPacket7 0x2222⟩,
      ⟨3, 6, extendPacket7 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x47, extendPacket7 0x7, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x5280⟩,
      ⟨0, 3, extendPacket7 0x4209⟩,
      ⟨1, 3, extendPacket7 0x5002⟩,
      ⟨2, 3, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x47, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x4f, extendPacket7 0x4f, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x5280⟩,
      ⟨0, 3, extendPacket7 0x4209⟩,
      ⟨1, 3, extendPacket7 0x5002⟩,
      ⟨2, 3, extendPacket7 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0xa4, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0xd7, extendPacket7 0xb7, extendPacket7 0x6060⟩], [
      ⟨0, 1, extendPacket7 0x5280⟩,
      ⟨0, 3, extendPacket7 0x2222⟩,
      ⟨0, 7, extendPacket7 0x78⟩,
      ⟨1, 3, extendPacket7 0x3029⟩,
      ⟨1, 4, extendPacket7 0x4209⟩,
      ⟨1, 7, extendPacket7 0x78⟩,
      ⟨3, 4, extendPacket7 0x2222⟩,
      ⟨4, 7, extendPacket7 0x78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031
