import Levine.ChartWalshData.SignedPivot4_1259Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1259 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1259 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1259 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0x31, extendPacket5 0x5501⟩,
    ⟨extendPacket5 0xb2, extendPacket5 0x7e02⟩,
    ⟨extendPacket5 0x64, extendPacket5 0x7e08⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x1e10⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x620⟩,
    ⟨extendPacket5 0xe0, extendPacket5 0x1e40⟩], [
    ⟨16, [
      ⟨extendPacket5 0x31, extendPacket5 0x1, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x26, extendPacket5 0x1212⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x2e, extendPacket5 0x4092⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x3e, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0xd3, extendPacket5 0x53, extendPacket5 0x505⟩,
      ⟨extendPacket5 0xdb, extendPacket5 0x5b, extendPacket5 0x285⟩], [
      ⟨0, 1, extendPacket5 0x57d0⟩,
      ⟨0, 2, extendPacket5 0x5050⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x552a⟩,
      ⟨1, 4, extendPacket5 0x601⟩,
      ⟨1, 5, extendPacket5 0x601⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x2fa⟩,
      ⟨3, 4, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩,
      ⟨3, 6, extendPacket5 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb0, extendPacket5 0xd0, extendPacket5 0x1860⟩,
      ⟨extendPacket5 0xd4, extendPacket5 0xd4, extendPacket5 0x4444⟩,
      ⟨extendPacket5 0xdc, extendPacket5 0xdc, extendPacket5 0x10a4⟩,
      ⟨extendPacket5 0xd2, extendPacket5 0xe2, extendPacket5 0x4830⟩,
      ⟨extendPacket5 0xda, extendPacket5 0xea, extendPacket5 0x4b0⟩,
      ⟨extendPacket5 0x25, extendPacket5 0xf5, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x2d, extendPacket5 0xfd, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x43f0⟩,
      ⟨0, 2, extendPacket5 0x5050⟩,
      ⟨0, 3, extendPacket5 0x1221⟩,
      ⟨0, 4, extendPacket5 0x410a⟩,
      ⟨0, 5, extendPacket5 0x468a⟩,
      ⟨0, 6, extendPacket5 0x115a⟩,
      ⟨0, 7, extendPacket5 0x468a⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x780⟩,
      ⟨1, 4, extendPacket5 0xc21⟩,
      ⟨1, 5, extendPacket5 0xa20⟩,
      ⟨1, 6, extendPacket5 0x1801⟩,
      ⟨1, 7, extendPacket5 0x6600⟩,
      ⟨2, 3, extendPacket5 0x2fa⟩,
      ⟨2, 6, extendPacket5 0xa20⟩,
      ⟨2, 7, extendPacket5 0x2270⟩,
      ⟨3, 4, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x2fa⟩,
      ⟨3, 6, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x39, extendPacket5 0x9, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0xde, extendPacket5 0xe, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x11, extendPacket5 0x505⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x19, extendPacket5 0x285⟩,
      ⟨extendPacket5 0xd0, extendPacket5 0x30, extendPacket5 0xa14⟩,
      ⟨extendPacket5 0xd8, extendPacket5 0x38, extendPacket5 0x2094⟩], [
      ⟨0, 1, extendPacket5 0x2850⟩,
      ⟨0, 3, extendPacket5 0x37b⟩,
      ⟨0, 4, extendPacket5 0x57a⟩,
      ⟨0, 5, extendPacket5 0x468a⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0xda0⟩,
      ⟨1, 4, extendPacket5 0x2850⟩,
      ⟨1, 5, extendPacket5 0x6c20⟩,
      ⟨2, 3, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa0, extendPacket5 0xc0, extendPacket5 0x1860⟩,
      ⟨extendPacket5 0x23, extendPacket5 0xc3, extendPacket5 0x1221⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0xca, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0xcb, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x2, extendPacket5 0xd2, extendPacket5 0x660⟩], [
      ⟨0, 1, extendPacket5 0x16da⟩,
      ⟨0, 3, extendPacket5 0x4fb⟩,
      ⟨0, 6, extendPacket5 0x13a0⟩,
      ⟨0, 7, extendPacket5 0x468a⟩,
      ⟨1, 3, extendPacket5 0xa20⟩,
      ⟨1, 4, extendPacket5 0x601⟩,
      ⟨1, 6, extendPacket5 0x1221⟩,
      ⟨1, 7, extendPacket5 0x4470⟩,
      ⟨3, 6, extendPacket5 0x37b⟩,
      ⟨4, 6, extendPacket5 0x2fa⟩,
      ⟨4, 7, extendPacket5 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc8, extendPacket5 0x28, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x44, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x55, extendPacket5 0x909⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x5d, extendPacket5 0x1089⟩], [
      ⟨0, 1, extendPacket5 0xa20⟩,
      ⟨0, 2, extendPacket5 0x43f0⟩,
      ⟨0, 3, extendPacket5 0x51d1⟩,
      ⟨0, 4, extendPacket5 0x1420⟩,
      ⟨0, 6, extendPacket5 0x5050⟩,
      ⟨1, 2, extendPacket5 0x2270⟩,
      ⟨1, 3, extendPacket5 0x2270⟩,
      ⟨1, 4, extendPacket5 0xc21⟩,
      ⟨1, 5, extendPacket5 0x6001⟩,
      ⟨1, 6, extendPacket5 0x3051⟩,
      ⟨2, 3, extendPacket5 0x2fa⟩,
      ⟨3, 4, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩,
      ⟨3, 6, extendPacket5 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc0, extendPacket5 0x20, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x2c, extendPacket5 0x4c, extendPacket5 0x780⟩,
      ⟨extendPacket5 0xd5, extendPacket5 0x65, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0xdd, extendPacket5 0x6d, extendPacket5 0x891⟩], [
      ⟨0, 1, extendPacket5 0xa20⟩,
      ⟨0, 2, extendPacket5 0x1420⟩,
      ⟨0, 3, extendPacket5 0x181⟩,
      ⟨0, 5, extendPacket5 0x780⟩,
      ⟨1, 2, extendPacket5 0xa20⟩,
      ⟨1, 3, extendPacket5 0xc21⟩,
      ⟨1, 6, extendPacket5 0x1e00⟩,
      ⟨3, 5, extendPacket5 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x22, extendPacket5 0x72, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x7a, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0xd1, extendPacket5 0x81, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0xd9, extendPacket5 0x89, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x2850⟩,
      ⟨0, 3, extendPacket5 0x4fb⟩,
      ⟨0, 4, extendPacket5 0x57a⟩,
      ⟨0, 5, extendPacket5 0x410a⟩,
      ⟨0, 7, extendPacket5 0x468a⟩,
      ⟨1, 3, extendPacket5 0x2cab⟩,
      ⟨1, 4, extendPacket5 0x2e51⟩,
      ⟨1, 5, extendPacket5 0x6a21⟩,
      ⟨1, 6, extendPacket5 0x2850⟩,
      ⟨1, 7, extendPacket5 0x6c20⟩,
      ⟨3, 4, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩,
      ⟨3, 6, extendPacket5 0x2fa⟩,
      ⟨3, 7, extendPacket5 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x26, extendPacket5 0x96, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x11, extendPacket5 0xa1, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x28, extendPacket5 0xa8, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x19, extendPacket5 0xa9, extendPacket5 0x891⟩], [
      ⟨0, 1, extendPacket5 0x1e00⟩,
      ⟨0, 2, extendPacket5 0x1420⟩,
      ⟨0, 3, extendPacket5 0x181⟩,
      ⟨0, 4, extendPacket5 0x1420⟩,
      ⟨0, 5, extendPacket5 0x13a0⟩,
      ⟨1, 2, extendPacket5 0xa20⟩,
      ⟨1, 3, extendPacket5 0xc21⟩,
      ⟨1, 4, extendPacket5 0xa20⟩,
      ⟨1, 5, extendPacket5 0xc21⟩,
      ⟨3, 5, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x8, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x27, extendPacket5 0x27, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 3, extendPacket5 0x181⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x2fa⟩,
      ⟨1, 5, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18, extendPacket5 0x18, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x45, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0x4d, extendPacket5 0x1089⟩], [
      ⟨0, 1, extendPacket5 0xa20⟩,
      ⟨0, 2, extendPacket5 0x13a0⟩,
      ⟨0, 3, extendPacket5 0x181⟩,
      ⟨0, 4, extendPacket5 0x1420⟩,
      ⟨1, 2, extendPacket5 0xa20⟩,
      ⟨1, 3, extendPacket5 0xa20⟩,
      ⟨1, 4, extendPacket5 0xc21⟩,
      ⟨1, 6, extendPacket5 0x1801⟩,
      ⟨2, 3, extendPacket5 0x2fa⟩,
      ⟨3, 4, extendPacket5 0x181⟩,
      ⟨3, 6, extendPacket5 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2e, extendPacket5 0x9e, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x1, extendPacket5 0xb1, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x9, extendPacket5 0xb9, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x6600⟩,
      ⟨0, 2, extendPacket5 0x4470⟩,
      ⟨0, 3, extendPacket5 0x45f1⟩,
      ⟨0, 7, extendPacket5 0x780⟩,
      ⟨1, 2, extendPacket5 0x2471⟩,
      ⟨1, 3, extendPacket5 0x780⟩,
      ⟨1, 5, extendPacket5 0x6001⟩,
      ⟨1, 7, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩,
      ⟨3, 7, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd7, extendPacket5 0xb7, extendPacket5 0x4411⟩,
      ⟨extendPacket5 0xdf, extendPacket5 0xbf, extendPacket5 0x2211⟩,
      ⟨extendPacket5 0x12, extendPacket5 0xc2, extendPacket5 0x6600⟩], [
      ⟨0, 1, extendPacket5 0x2270⟩,
      ⟨0, 2, extendPacket5 0x4470⟩,
      ⟨0, 3, extendPacket5 0x601⟩,
      ⟨0, 4, extendPacket5 0x4470⟩,
      ⟨0, 5, extendPacket5 0x780⟩,
      ⟨0, 6, extendPacket5 0x5050⟩,
      ⟨1, 2, extendPacket5 0x2270⟩,
      ⟨1, 3, extendPacket5 0x2471⟩,
      ⟨1, 4, extendPacket5 0x2270⟩,
      ⟨1, 5, extendPacket5 0x6001⟩,
      ⟨1, 6, extendPacket5 0x3650⟩,
      ⟨3, 5, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x33⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x6b, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 3, extendPacket5 0x601⟩,
      ⟨0, 5, extendPacket5 0x780⟩,
      ⟨0, 6, extendPacket5 0x780⟩,
      ⟨1, 3, extendPacket5 0x57a⟩,
      ⟨1, 5, extendPacket5 0x601⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨3, 5, extendPacket5 0x37b⟩,
      ⟨3, 6, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x13, extendPacket5 0x73, extendPacket5 0x33⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x7b, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 3, extendPacket5 0x601⟩,
      ⟨0, 5, extendPacket5 0x780⟩,
      ⟨0, 6, extendPacket5 0x780⟩,
      ⟨1, 3, extendPacket5 0x57a⟩,
      ⟨1, 5, extendPacket5 0x601⟩,
      ⟨1, 6, extendPacket5 0x601⟩,
      ⟨3, 5, extendPacket5 0x37b⟩,
      ⟨3, 6, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x87, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x8f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 2, extendPacket5 0x780⟩,
      ⟨0, 3, extendPacket5 0x601⟩,
      ⟨0, 7, extendPacket5 0x780⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x57a⟩,
      ⟨1, 7, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x37b⟩,
      ⟨3, 7, extendPacket5 0x37b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x17, extendPacket5 0x97, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x9f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x780⟩,
      ⟨0, 2, extendPacket5 0x780⟩,
      ⟨0, 3, extendPacket5 0x601⟩,
      ⟨0, 7, extendPacket5 0x780⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x57a⟩,
      ⟨1, 7, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x37b⟩,
      ⟨3, 7, extendPacket5 0x37b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259
