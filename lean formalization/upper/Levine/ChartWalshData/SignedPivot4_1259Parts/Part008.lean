import Levine.ChartWalshData.SignedPivot4_1259Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1259 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1259 ledger0.rates packet3 = true)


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
def block3 : Section.Block 4 1259 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x1a], 7, ![
    ⟨extendPacket4 0x39, extendPacket4 0x2a81⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7e08⟩,
    ⟨extendPacket4 0xb2, extendPacket4 0x7e02⟩,
    ⟨extendPacket4 0x18, extendPacket4 0x7f84⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x1e10⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x620⟩,
    ⟨extendPacket4 0xe0, extendPacket4 0x1e40⟩], [
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0x8, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x9, extendPacket4 0x505⟩,
      ⟨extendPacket4 0xaa, extendPacket4 0xc, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x16, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x23, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x1afb⟩,
      ⟨0, 2, extendPacket4 0xa20⟩,
      ⟨0, 3, extendPacket4 0xfdf⟩,
      ⟨0, 4, extendPacket4 0xa20⟩,
      ⟨0, 5, extendPacket4 0x85⟩,
      ⟨1, 2, extendPacket4 0x27f⟩,
      ⟨1, 3, extendPacket4 0x1221⟩,
      ⟨1, 4, extendPacket4 0x200f⟩,
      ⟨1, 5, extendPacket4 0x105e⟩,
      ⟨2, 3, extendPacket4 0x3fe⟩,
      ⟨2, 4, extendPacket4 0x200f⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2f, extendPacket4 0x17, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0xd8, extendPacket4 0x18, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x22, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x3d, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x165f⟩,
      ⟨0, 2, extendPacket4 0x47e⟩,
      ⟨0, 3, extendPacket4 0x4fb⟩,
      ⟨0, 4, extendPacket4 0x2270⟩,
      ⟨0, 5, extendPacket4 0x4fb⟩,
      ⟨1, 2, extendPacket4 0x105e⟩,
      ⟨1, 3, extendPacket4 0x4375⟩,
      ⟨1, 4, extendPacket4 0x522f⟩,
      ⟨1, 5, extendPacket4 0x522f⟩,
      ⟨2, 3, extendPacket4 0x104⟩,
      ⟨2, 4, extendPacket4 0x2270⟩,
      ⟨2, 5, extendPacket4 0x27f⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨4, 5, extendPacket4 0x27f⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5, extendPacket4 0x2b, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0xdd, extendPacket4 0x33, extendPacket4 0x891⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x35, extendPacket4 0x33⟩,
      ⟨extendPacket4 0xd9, extendPacket4 0x41, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x4f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x24f4⟩,
      ⟨0, 2, extendPacket4 0x684⟩,
      ⟨0, 3, extendPacket4 0x2e51⟩,
      ⟨0, 4, extendPacket4 0x2aaa⟩,
      ⟨0, 5, extendPacket4 0x2850⟩,
      ⟨0, 6, extendPacket4 0x260e⟩,
      ⟨1, 2, extendPacket4 0x27f⟩,
      ⟨1, 4, extendPacket4 0x2270⟩,
      ⟨1, 5, extendPacket4 0x27f⟩,
      ⟨1, 6, extendPacket4 0x27f⟩,
      ⟨2, 3, extendPacket4 0x2fa⟩,
      ⟨2, 4, extendPacket4 0x27f⟩,
      ⟨2, 5, extendPacket4 0x27f⟩,
      ⟨2, 6, extendPacket4 0x27f⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x2fa⟩,
      ⟨4, 5, extendPacket4 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x39, extendPacket4 0x1, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xc0, extendPacket4 0x10, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0xd3, extendPacket4 0x2d, extendPacket4 0x2d00⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x51, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x59, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x1420⟩,
      ⟨0, 2, extendPacket4 0x2ed4⟩,
      ⟨0, 3, extendPacket4 0x2e51⟩,
      ⟨0, 4, extendPacket4 0x684⟩,
      ⟨0, 5, extendPacket4 0x2ed4⟩,
      ⟨0, 6, extendPacket4 0xa20⟩,
      ⟨1, 2, extendPacket4 0x601⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨1, 4, extendPacket4 0x601⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨1, 6, extendPacket4 0x1221⟩,
      ⟨2, 3, extendPacket4 0x181⟩,
      ⟨3, 4, extendPacket4 0x37b⟩,
      ⟨3, 5, extendPacket4 0x181⟩,
      ⟨3, 6, extendPacket4 0x181⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xa4, extendPacket4 0x12, extendPacket4 0x6018⟩,
      ⟨extendPacket4 0xd7, extendPacket4 0x5f, extendPacket4 0x55⟩,
      ⟨extendPacket4 0xa0, extendPacket4 0x60, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x64, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x65, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0xbc, extendPacket4 0x1a, extendPacket4 0x120c⟩], [
      ⟨0, 1, extendPacket4 0x6685⟩,
      ⟨0, 2, extendPacket4 0x2aaa⟩,
      ⟨0, 3, extendPacket4 0x27f⟩,
      ⟨0, 4, extendPacket4 0x22f5⟩,
      ⟨0, 5, extendPacket4 0x200f⟩,
      ⟨0, 6, extendPacket4 0x47e⟩,
      ⟨1, 2, extendPacket4 0x4271⟩,
      ⟨1, 3, extendPacket4 0x10db⟩,
      ⟨1, 4, extendPacket4 0x7220⟩,
      ⟨1, 5, extendPacket4 0x5050⟩,
      ⟨1, 6, extendPacket4 0x5050⟩,
      ⟨2, 3, extendPacket4 0x85⟩,
      ⟨2, 4, extendPacket4 0x2270⟩,
      ⟨2, 5, extendPacket4 0xa20⟩,
      ⟨2, 6, extendPacket4 0x2270⟩,
      ⟨3, 4, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x27f⟩,
      ⟨4, 6, extendPacket4 0x27f⟩,
      ⟨5, 6, extendPacket4 0x85f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xdc, extendPacket4 0x6a, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x6c, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x72, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x7a, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0x1c, extendPacket4 0x1212⟩], [
      ⟨0, 2, extendPacket4 0x684⟩,
      ⟨0, 4, extendPacket4 0x260e⟩,
      ⟨0, 5, extendPacket4 0x8da⟩,
      ⟨0, 6, extendPacket4 0x208a⟩,
      ⟨1, 2, extendPacket4 0x1221⟩,
      ⟨1, 3, extendPacket4 0x27f⟩,
      ⟨1, 4, extendPacket4 0x3051⟩,
      ⟨1, 5, extendPacket4 0x1221⟩,
      ⟨1, 6, extendPacket4 0x3051⟩,
      ⟨2, 3, extendPacket4 0x85⟩,
      ⟨2, 4, extendPacket4 0x27f⟩,
      ⟨2, 5, extendPacket4 0x27f⟩,
      ⟨2, 6, extendPacket4 0x27f⟩,
      ⟨3, 4, extendPacket4 0x2fa⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x2fa⟩,
      ⟨4, 5, extendPacket4 0x85f⟩,
      ⟨4, 6, extendPacket4 0x27f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x60, extendPacket4 0x70, extendPacket4 0x660⟩,
      ⟨extendPacket4 0xd2, extendPacket4 0x74, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0xce, extendPacket4 0xe, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x15, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x53, extendPacket4 0x1d, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x1420⟩,
      ⟨0, 3, extendPacket4 0x181⟩,
      ⟨0, 4, extendPacket4 0x684⟩,
      ⟨0, 5, extendPacket4 0xe5e⟩,
      ⟨0, 6, extendPacket4 0x2c2e⟩,
      ⟨1, 2, extendPacket4 0x601⟩,
      ⟨1, 3, extendPacket4 0x15a1⟩,
      ⟨1, 4, extendPacket4 0x601⟩,
      ⟨1, 5, extendPacket4 0x1e00⟩,
      ⟨1, 6, extendPacket4 0x1420⟩,
      ⟨2, 5, extendPacket4 0xa20⟩,
      ⟨2, 6, extendPacket4 0x2270⟩,
      ⟨3, 4, extendPacket4 0x37b⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2a, extendPacket4 0x3c, extendPacket4 0x186⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x47, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x4e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x5d, extendPacket4 0x3, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x684⟩,
      ⟨0, 2, extendPacket4 0x85⟩,
      ⟨0, 4, extendPacket4 0x208a⟩,
      ⟨0, 5, extendPacket4 0x8da⟩,
      ⟨0, 6, extendPacket4 0x601⟩,
      ⟨1, 2, extendPacket4 0x105e⟩,
      ⟨1, 3, extendPacket4 0x104⟩,
      ⟨1, 6, extendPacket4 0x322e⟩,
      ⟨2, 4, extendPacket4 0x200f⟩,
      ⟨2, 5, extendPacket4 0x85f⟩,
      ⟨2, 6, extendPacket4 0x200f⟩,
      ⟨3, 4, extendPacket4 0x104⟩,
      ⟨3, 5, extendPacket4 0x104⟩,
      ⟨3, 6, extendPacket4 0x104⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x25, extendPacket4 0x7b, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x64, extendPacket4 0x2, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0xf9, extendPacket4 0x11, extendPacket4 0x3480⟩,
      ⟨extendPacket4 0xcb, extendPacket4 0x25, extendPacket4 0x40a1⟩], [
      ⟨0, 1, extendPacket4 0x7421⟩,
      ⟨0, 2, extendPacket4 0x85⟩,
      ⟨0, 3, extendPacket4 0xc21⟩,
      ⟨0, 4, extendPacket4 0x2cab⟩,
      ⟨0, 6, extendPacket4 0xc21⟩,
      ⟨1, 2, extendPacket4 0x4271⟩,
      ⟨1, 3, extendPacket4 0x601⟩,
      ⟨1, 4, extendPacket4 0x1221⟩,
      ⟨1, 5, extendPacket4 0x4470⟩,
      ⟨1, 6, extendPacket4 0x601⟩,
      ⟨2, 5, extendPacket4 0xa20⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨4, 5, extendPacket4 0xa20⟩,
      ⟨5, 6, extendPacket4 0xa20⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xb2, extendPacket4 0x4, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x79, extendPacket4 0x21, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x61, extendPacket4 0x29, extendPacket4 0x1221⟩], [
      ⟨0, 1, extendPacket4 0x1420⟩,
      ⟨0, 2, extendPacket4 0xa20⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 5, extendPacket4 0x684⟩,
      ⟨1, 2, extendPacket4 0x1420⟩,
      ⟨1, 3, extendPacket4 0x1221⟩,
      ⟨1, 5, extendPacket4 0x1e00⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259
