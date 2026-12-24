import Levine.ChartWalshData.SignedPivot4_514Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet10_ok : packet10.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet10 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block10 : Section.Block 4 514 := ⟨ledger0, packet10, ⟨packet10_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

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

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket11 := widen 8 0 0

def packet11 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket11 0x91, extendPacket11 0x4801⟩,
    ⟨extendPacket11 0xb2, extendPacket11 0x7b02⟩,
    ⟨extendPacket11 0x64, extendPacket11 0x7b08⟩,
    ⟨extendPacket11 0x8, extendPacket11 0x7f80⟩,
    ⟨extendPacket11 0x10, extendPacket11 0x4⟩,
    ⟨extendPacket11 0xc0, extendPacket11 0x1e10⟩,
    ⟨extendPacket11 0x40, extendPacket11 0x340⟩,
    ⟨extendPacket11 0xe0, extendPacket11 0x1e20⟩], [
    ⟨16, [
      ⟨extendPacket11 0x2b, extendPacket11 0xb, extendPacket11 0x4c80⟩,
      ⟨extendPacket11 0xde, extendPacket11 0xe, extendPacket11 0x6180⟩,
      ⟨extendPacket11 0xd0, extendPacket11 0x30, extendPacket11 0xa14⟩,
      ⟨extendPacket11 0x25, extendPacket11 0x35, extendPacket11 0x505⟩,
      ⟨extendPacket11 0xd8, extendPacket11 0x38, extendPacket11 0x2094⟩,
      ⟨extendPacket11 0x2d, extendPacket11 0x3d, extendPacket11 0x285⟩], [
      ⟨0, 2, extendPacket11 0x4830⟩,
      ⟨0, 3, extendPacket11 0x971⟩,
      ⟨0, 5, extendPacket11 0x4aca⟩,
      ⟨1, 2, extendPacket11 0x2831⟩,
      ⟨1, 3, extendPacket11 0x330⟩,
      ⟨1, 4, extendPacket11 0x2831⟩,
      ⟨1, 5, extendPacket11 0x6781⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 4, extendPacket11 0x57a⟩,
      ⟨3, 5, extendPacket11 0x57a⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1f, extendPacket11 0x5f, extendPacket11 0x3480⟩,
      ⟨extendPacket11 0x32, extendPacket11 0x62, extendPacket11 0x6600⟩,
      ⟨extendPacket11 0x22, extendPacket11 0x72, extendPacket11 0x606⟩,
      ⟨extendPacket11 0xd7, extendPacket11 0x77, extendPacket11 0x5555⟩,
      ⟨extendPacket11 0x2a, extendPacket11 0x7a, extendPacket11 0x186⟩,
      ⟨extendPacket11 0xdf, extendPacket11 0x7f, extendPacket11 0x55⟩], [
      ⟨0, 1, extendPacket11 0x2140⟩,
      ⟨0, 2, extendPacket11 0x4830⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨0, 4, extendPacket11 0x4830⟩,
      ⟨1, 2, extendPacket11 0x2b01⟩,
      ⟨1, 3, extendPacket11 0x3c3b⟩,
      ⟨1, 4, extendPacket11 0x2b01⟩,
      ⟨1, 5, extendPacket11 0x3480⟩,
      ⟨1, 6, extendPacket11 0x330⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 4, extendPacket11 0x57a⟩,
      ⟨3, 5, extendPacket11 0x4b0⟩,
      ⟨3, 6, extendPacket11 0x57a⟩,
      ⟨5, 6, extendPacket11 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x47, extendPacket11 0x7, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0x33, extendPacket11 0x13, extendPacket11 0x3300⟩,
      ⟨extendPacket11 0x3b, extendPacket11 0x1b, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0xb5, extendPacket11 0x45, extendPacket11 0x3048⟩,
      ⟨extendPacket11 0x96, extendPacket11 0x46, extendPacket11 0x348⟩], [
      ⟨0, 1, extendPacket11 0x330⟩,
      ⟨0, 2, extendPacket11 0x408b⟩,
      ⟨0, 3, extendPacket11 0x4141⟩,
      ⟨0, 4, extendPacket11 0x408b⟩,
      ⟨0, 6, extendPacket11 0x1ca⟩,
      ⟨1, 2, extendPacket11 0x3bbb⟩,
      ⟨1, 3, extendPacket11 0xc0b⟩,
      ⟨1, 4, extendPacket11 0x3bbb⟩,
      ⟨1, 5, extendPacket11 0x780⟩,
      ⟨1, 6, extendPacket11 0x3941⟩,
      ⟨3, 6, extendPacket11 0xc0b⟩,
      ⟨5, 6, extendPacket11 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xc0, extendPacket11 0x20, extendPacket11 0x1e00⟩,
      ⟨extendPacket11 0xc8, extendPacket11 0x28, extendPacket11 0x6180⟩,
      ⟨extendPacket11 0x63, extendPacket11 0x43, extendPacket11 0x3003⟩,
      ⟨extendPacket11 0x7, extendPacket11 0x47, extendPacket11 0x4b4b⟩,
      ⟨extendPacket11 0x2c, extendPacket11 0x4c, extendPacket11 0x4c8⟩], [
      ⟨0, 1, extendPacket11 0x7800⟩,
      ⟨0, 2, extendPacket11 0x408b⟩,
      ⟨0, 3, extendPacket11 0x4830⟩,
      ⟨0, 5, extendPacket11 0x4aca⟩,
      ⟨0, 6, extendPacket11 0x49fa⟩,
      ⟨1, 2, extendPacket11 0x8bb⟩,
      ⟨1, 3, extendPacket11 0x2b01⟩,
      ⟨1, 5, extendPacket11 0x3300⟩,
      ⟨1, 6, extendPacket11 0x3a71⟩,
      ⟨2, 3, extendPacket11 0x1ca⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 5, extendPacket11 0x780⟩,
      ⟨3, 6, extendPacket11 0xdc1⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x31, extendPacket11 0xc1, extendPacket11 0x4141⟩,
      ⟨extendPacket11 0x21, extendPacket11 0xd1, extendPacket11 0x505⟩,
      ⟨extendPacket11 0x2, extendPacket11 0xd2, extendPacket11 0x6666⟩,
      ⟨extendPacket11 0x29, extendPacket11 0xd9, extendPacket11 0x2244⟩,
      ⟨extendPacket11 0xa, extendPacket11 0xda, extendPacket11 0x66⟩], [
      ⟨0, 1, extendPacket11 0x6970⟩,
      ⟨0, 3, extendPacket11 0x57a⟩,
      ⟨0, 4, extendPacket11 0x408b⟩,
      ⟨0, 5, extendPacket11 0x4aca⟩,
      ⟨1, 3, extendPacket11 0x243a⟩,
      ⟨1, 5, extendPacket11 0x4c80⟩,
      ⟨1, 7, extendPacket11 0x780⟩,
      ⟨3, 7, extendPacket11 0x330⟩,
      ⟨4, 6, extendPacket11 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x23, extendPacket11 0x3, extendPacket11 0x3300⟩,
      ⟨extendPacket11 0x8, extendPacket11 0x8, extendPacket11 0x6180⟩,
      ⟨extendPacket11 0x16, extendPacket11 0x26, extendPacket11 0x1212⟩,
      ⟨extendPacket11 0x1e, extendPacket11 0x2e, extendPacket11 0x4092⟩], [
      ⟨0, 1, extendPacket11 0x7b30⟩,
      ⟨0, 2, extendPacket11 0x4830⟩,
      ⟨1, 2, extendPacket11 0x1801⟩,
      ⟨1, 3, extendPacket11 0x23ba⟩,
      ⟨1, 5, extendPacket11 0x5301⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 5, extendPacket11 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xf, extendPacket11 0x4f, extendPacket11 0x1089⟩,
      ⟨extendPacket11 0x17, extendPacket11 0x57, extendPacket11 0x909⟩,
      ⟨extendPacket11 0x11, extendPacket11 0x61, extendPacket11 0x1111⟩,
      ⟨extendPacket11 0x19, extendPacket11 0x69, extendPacket11 0x891⟩], [
      ⟨0, 4, extendPacket11 0x8bb⟩,
      ⟨1, 2, extendPacket11 0x1801⟩,
      ⟨1, 3, extendPacket11 0x1f81⟩,
      ⟨1, 5, extendPacket11 0x1f81⟩,
      ⟨2, 3, extendPacket11 0x1ca⟩,
      ⟨2, 4, extendPacket11 0x1ca⟩,
      ⟨3, 5, extendPacket11 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x3a, extendPacket11 0x6a, extendPacket11 0x1980⟩,
      ⟨extendPacket11 0x15, extendPacket11 0x85, extendPacket11 0x528⟩,
      ⟨extendPacket11 0x36, extendPacket11 0x86, extendPacket11 0x1e00⟩,
      ⟨extendPacket11 0x1d, extendPacket11 0x8d, extendPacket11 0x2a8⟩], [
      ⟨0, 1, extendPacket11 0x330⟩,
      ⟨0, 3, extendPacket11 0x4b0⟩,
      ⟨1, 2, extendPacket11 0x1801⟩,
      ⟨1, 3, extendPacket11 0x1cb1⟩,
      ⟨1, 5, extendPacket11 0x1f81⟩,
      ⟨1, 6, extendPacket11 0x1b31⟩,
      ⟨1, 7, extendPacket11 0x1f81⟩,
      ⟨2, 3, extendPacket11 0x1ca⟩,
      ⟨3, 5, extendPacket11 0x1ca⟩,
      ⟨3, 6, extendPacket11 0x4b0⟩,
      ⟨3, 7, extendPacket11 0x2fa⟩,
      ⟨5, 6, extendPacket11 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x2e, extendPacket11 0x9e, extendPacket11 0x6180⟩,
      ⟨extendPacket11 0xb1, extendPacket11 0xa1, extendPacket11 0x4830⟩,
      ⟨extendPacket11 0x3, extendPacket11 0xa3, extendPacket11 0x2121⟩,
      ⟨extendPacket11 0xb, extendPacket11 0xab, extendPacket11 0x891⟩], [
      ⟨0, 1, extendPacket11 0x6970⟩,
      ⟨0, 2, extendPacket11 0x4830⟩,
      ⟨0, 3, extendPacket11 0x408b⟩,
      ⟨0, 4, extendPacket11 0x4830⟩,
      ⟨1, 2, extendPacket11 0x2b01⟩,
      ⟨1, 3, extendPacket11 0x2b01⟩,
      ⟨1, 4, extendPacket11 0x2831⟩,
      ⟨1, 5, extendPacket11 0x64b1⟩,
      ⟨1, 7, extendPacket11 0x4b0⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 4, extendPacket11 0x1ca⟩,
      ⟨3, 5, extendPacket11 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x9a, extendPacket11 0xaa, extendPacket11 0x4b0⟩,
      ⟨extendPacket11 0xd4, extendPacket11 0xd4, extendPacket11 0x660⟩,
      ⟨extendPacket11 0xdc, extendPacket11 0xdc, extendPacket11 0x1e0⟩,
      ⟨extendPacket11 0x60, extendPacket11 0xe0, extendPacket11 0x330⟩], [
      ⟨1, 2, extendPacket11 0x330⟩,
      ⟨1, 3, extendPacket11 0x4b0⟩,
      ⟨1, 4, extendPacket11 0x330⟩,
      ⟨1, 5, extendPacket11 0x330⟩,
      ⟨1, 6, extendPacket11 0x330⟩,
      ⟨1, 7, extendPacket11 0x330⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨3, 4, extendPacket11 0x4b0⟩,
      ⟨3, 5, extendPacket11 0x4b0⟩,
      ⟨3, 6, extendPacket11 0x1ca⟩,
      ⟨5, 6, extendPacket11 0x4b0⟩,
      ⟨6, 7, extendPacket11 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xd2, extendPacket11 0xe2, extendPacket11 0x5050⟩,
      ⟨extendPacket11 0x27, extendPacket11 0xe7, extendPacket11 0x4209⟩,
      ⟨extendPacket11 0xda, extendPacket11 0xea, extendPacket11 0x2d0⟩,
      ⟨extendPacket11 0x2f, extendPacket11 0xef, extendPacket11 0x1089⟩], [
      ⟨0, 1, extendPacket11 0x1240⟩,
      ⟨0, 2, extendPacket11 0x4830⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨1, 2, extendPacket11 0x1b31⟩,
      ⟨1, 3, extendPacket11 0x1801⟩,
      ⟨1, 6, extendPacket11 0x330⟩,
      ⟨2, 3, extendPacket11 0x1ca⟩,
      ⟨3, 5, extendPacket11 0x330⟩,
      ⟨3, 6, extendPacket11 0x57a⟩,
      ⟨5, 6, extendPacket11 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x4, extendPacket11 0xe4, extendPacket11 0x1818⟩,
      ⟨extendPacket11 0xc, extendPacket11 0xec, extendPacket11 0x198⟩,
      ⟨extendPacket11 0x37, extendPacket11 0xf7, extendPacket11 0x909⟩,
      ⟨extendPacket11 0x3f, extendPacket11 0xff, extendPacket11 0x1089⟩], [
      ⟨0, 1, extendPacket11 0x1170⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨1, 3, extendPacket11 0x1f81⟩,
      ⟨1, 4, extendPacket11 0x1801⟩,
      ⟨1, 5, extendPacket11 0x780⟩,
      ⟨3, 4, extendPacket11 0x1ca⟩,
      ⟨3, 5, extendPacket11 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x18, extendPacket11 0x18, extendPacket11 0x780⟩,
      ⟨extendPacket11 0x6, extendPacket11 0x36, extendPacket11 0x618⟩,
      ⟨extendPacket11 0xe, extendPacket11 0x3e, extendPacket11 0x198⟩], [
      ⟨1, 3, extendPacket11 0x780⟩,
      ⟨2, 3, extendPacket11 0x1ca⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 5, extendPacket11 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x35, extendPacket11 0x25, extendPacket11 0x909⟩,
      ⟨extendPacket11 0xd1, extendPacket11 0x41, extendPacket11 0x4141⟩,
      ⟨extendPacket11 0x24, extendPacket11 0x44, extendPacket11 0x4848⟩], [
      ⟨0, 1, extendPacket11 0x330⟩,
      ⟨0, 2, extendPacket11 0x408b⟩,
      ⟨0, 5, extendPacket11 0xa41⟩,
      ⟨0, 6, extendPacket11 0x971⟩,
      ⟨2, 5, extendPacket11 0x1ca⟩,
      ⟨2, 6, extendPacket11 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x3d, extendPacket11 0x2d, extendPacket11 0x1089⟩,
      ⟨extendPacket11 0xd9, extendPacket11 0x49, extendPacket11 0x20c1⟩,
      ⟨extendPacket11 0x34, extendPacket11 0x54, extendPacket11 0x3048⟩], [
      ⟨0, 1, extendPacket11 0x3300⟩,
      ⟨0, 2, extendPacket11 0x8bb⟩,
      ⟨0, 5, extendPacket11 0xa41⟩,
      ⟨0, 6, extendPacket11 0x971⟩,
      ⟨1, 2, extendPacket11 0x2831⟩,
      ⟨1, 3, extendPacket11 0x3030⟩,
      ⟨1, 4, extendPacket11 0x3030⟩,
      ⟨1, 5, extendPacket11 0x1801⟩,
      ⟨1, 6, extendPacket11 0x1801⟩,
      ⟨2, 3, extendPacket11 0x1ca⟩,
      ⟨2, 4, extendPacket11 0x1ca⟩,
      ⟨2, 5, extendPacket11 0x1ca⟩,
      ⟨2, 6, extendPacket11 0x1ca⟩,
      ⟨3, 5, extendPacket11 0x1ca⟩,
      ⟨3, 6, extendPacket11 0x1ca⟩,
      ⟨4, 6, extendPacket11 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x3c, extendPacket11 0x5c, extendPacket11 0x780⟩,
      ⟨extendPacket11 0x1, extendPacket11 0x71, extendPacket11 0x550⟩,
      ⟨extendPacket11 0x9, extendPacket11 0x79, extendPacket11 0x2d0⟩], [
      ⟨0, 1, extendPacket11 0x330⟩,
      ⟨0, 3, extendPacket11 0x4b0⟩,
      ⟨1, 2, extendPacket11 0x330⟩,
      ⟨1, 6, extendPacket11 0x330⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨3, 5, extendPacket11 0x4b0⟩,
      ⟨3, 6, extendPacket11 0x57a⟩,
      ⟨5, 6, extendPacket11 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x3e, extendPacket11 0x8e, extendPacket11 0x6180⟩,
      ⟨extendPacket11 0xd3, extendPacket11 0x93, extendPacket11 0x2121⟩,
      ⟨extendPacket11 0xdb, extendPacket11 0x9b, extendPacket11 0x40a1⟩], [
      ⟨0, 1, extendPacket11 0x2140⟩,
      ⟨0, 2, extendPacket11 0x4830⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨0, 4, extendPacket11 0x4830⟩,
      ⟨1, 2, extendPacket11 0x2b01⟩,
      ⟨1, 3, extendPacket11 0x2b01⟩,
      ⟨1, 4, extendPacket11 0x2831⟩,
      ⟨1, 5, extendPacket11 0x780⟩,
      ⟨1, 7, extendPacket11 0x780⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 4, extendPacket11 0x1ca⟩,
      ⟨3, 7, extendPacket11 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x5, extendPacket11 0x95, extendPacket11 0xc21⟩,
      ⟨extendPacket11 0x26, extendPacket11 0x96, extendPacket11 0x1e00⟩,
      ⟨extendPacket11 0xd, extendPacket11 0x9d, extendPacket11 0x1221⟩], [
      ⟨0, 1, extendPacket11 0x1240⟩,
      ⟨0, 3, extendPacket11 0xc0b⟩,
      ⟨1, 3, extendPacket11 0x1801⟩,
      ⟨1, 7, extendPacket11 0x780⟩,
      ⟨3, 7, extendPacket11 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xd5, extendPacket11 0xa5, extendPacket11 0x1111⟩,
      ⟨extendPacket11 0x28, extendPacket11 0xa8, extendPacket11 0x1980⟩,
      ⟨extendPacket11 0xdd, extendPacket11 0xad, extendPacket11 0x891⟩], [
      ⟨0, 1, extendPacket11 0x1170⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨1, 2, extendPacket11 0x1b31⟩,
      ⟨1, 3, extendPacket11 0x1b31⟩,
      ⟨2, 3, extendPacket11 0x4b0⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨3, 5, extendPacket11 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x13, extendPacket11 0xb3, extendPacket11 0x1111⟩,
      ⟨extendPacket11 0x38, extendPacket11 0xb8, extendPacket11 0x1980⟩,
      ⟨extendPacket11 0x1b, extendPacket11 0xbb, extendPacket11 0x891⟩], [
      ⟨0, 1, extendPacket11 0x1170⟩,
      ⟨0, 3, extendPacket11 0x8bb⟩,
      ⟨1, 3, extendPacket11 0x1f81⟩,
      ⟨1, 5, extendPacket11 0x780⟩,
      ⟨3, 5, extendPacket11 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x12, extendPacket11 0xc2, extendPacket11 0x2222⟩,
      ⟨extendPacket11 0x39, extendPacket11 0xc9, extendPacket11 0x2a80⟩,
      ⟨extendPacket11 0x1a, extendPacket11 0xca, extendPacket11 0x8a2⟩], [
      ⟨0, 1, extendPacket11 0x2140⟩,
      ⟨0, 3, extendPacket11 0x1ca⟩,
      ⟨0, 5, extendPacket11 0x4aca⟩,
      ⟨1, 3, extendPacket11 0x208a⟩,
      ⟨1, 5, extendPacket11 0x4c80⟩,
      ⟨1, 7, extendPacket11 0x780⟩,
      ⟨3, 7, extendPacket11 0x330⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
