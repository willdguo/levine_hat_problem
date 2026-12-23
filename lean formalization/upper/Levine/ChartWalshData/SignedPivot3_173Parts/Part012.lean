import Levine.ChartWalshData.SignedPivot3_173Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_173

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
    ⟨extendPacket8 0x31, extendPacket8 0x5401⟩,
    ⟨extendPacket8 0x52, extendPacket8 0x7602⟩,
    ⟨extendPacket8 0x64, extendPacket8 0x6948⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x150⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x1060⟩], [
    ⟨16, [
      ⟨extendPacket8 0x11, extendPacket8 0x21, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x44, extendPacket8 0x24, extendPacket8 0x6018⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x29, extendPacket8 0x2211⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0x618⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x4590⟩,
      ⟨0, 3, extendPacket8 0x51b⟩,
      ⟨1, 2, extendPacket8 0x78⟩,
      ⟨1, 3, extendPacket8 0x601⟩,
      ⟨1, 4, extendPacket8 0x601⟩,
      ⟨1, 5, extendPacket8 0x78⟩,
      ⟨2, 3, extendPacket8 0x2270⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨3, 5, extendPacket8 0x78⟩,
      ⟨4, 5, extendPacket8 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1e, extendPacket8 0x2e, extendPacket8 0x6180⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x31, extendPacket8 0x550⟩,
      ⟨extendPacket8 0x9, extendPacket8 0x39, extendPacket8 0x2d0⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x42, extendPacket8 0x6600⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x6482⟩,
      ⟨0, 3, extendPacket8 0x4590⟩,
      ⟨0, 5, extendPacket8 0x4408⟩,
      ⟨0, 6, extendPacket8 0x4408⟩,
      ⟨1, 2, extendPacket8 0x601⟩,
      ⟨1, 3, extendPacket8 0x799⟩,
      ⟨1, 4, extendPacket8 0x601⟩,
      ⟨1, 5, extendPacket8 0x2208⟩,
      ⟨1, 6, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x2390⟩,
      ⟨3, 4, extendPacket8 0x198⟩,
      ⟨3, 5, extendPacket8 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa, extendPacket8 0x5a, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x5d, extendPacket8 0x1089⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x63, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x4, extendPacket8 0x64, extendPacket8 0x1818⟩], [
      ⟨0, 1, extendPacket8 0x408b⟩,
      ⟨0, 2, extendPacket8 0x54ab⟩,
      ⟨0, 3, extendPacket8 0x10a3⟩,
      ⟨0, 4, extendPacket8 0x10a3⟩,
      ⟨0, 5, extendPacket8 0x10db⟩,
      ⟨0, 6, extendPacket8 0x78⟩,
      ⟨1, 2, extendPacket8 0x6ef0⟩,
      ⟨1, 3, extendPacket8 0x208a⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨1, 5, extendPacket8 0x20f2⟩,
      ⟨2, 3, extendPacket8 0x2af8⟩,
      ⟨2, 4, extendPacket8 0x287a⟩,
      ⟨2, 5, extendPacket8 0x287a⟩,
      ⟨2, 6, extendPacket8 0x1143⟩,
      ⟨3, 6, extendPacket8 0x78⟩,
      ⟨4, 6, extendPacket8 0x78⟩,
      ⟨5, 6, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf, extendPacket8 0xf, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x17, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x18, extendPacket8 0x780⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x2112⟩,
      ⟨0, 3, extendPacket8 0x483⟩,
      ⟨0, 4, extendPacket8 0x483⟩,
      ⟨1, 2, extendPacket8 0x2591⟩,
      ⟨1, 3, extendPacket8 0x268b⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨2, 3, extendPacket8 0x2390⟩,
      ⟨2, 4, extendPacket8 0x2112⟩,
      ⟨3, 4, extendPacket8 0x198⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xe, extendPacket8 0x3e, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x15, extendPacket8 0x45, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0x4a, extendPacket8 0x8a2⟩], [
      ⟨0, 2, extendPacket8 0x3c5a⟩,
      ⟨0, 6, extendPacket8 0x78⟩,
      ⟨1, 2, extendPacket8 0x2e7b⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨1, 5, extendPacket8 0x282⟩,
      ⟨1, 6, extendPacket8 0x20f2⟩,
      ⟨2, 3, extendPacket8 0x2af8⟩,
      ⟨2, 4, extendPacket8 0x198⟩,
      ⟨2, 5, extendPacket8 0x208a⟩,
      ⟨2, 6, extendPacket8 0x113b⟩,
      ⟨3, 4, extendPacket8 0x198⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨3, 6, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1d, extendPacket8 0x4d, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x52, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x55, extendPacket8 0x2409⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0x4590⟩,
      ⟨0, 3, extendPacket8 0x4113⟩,
      ⟨0, 4, extendPacket8 0x408b⟩,
      ⟨1, 3, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x2208⟩,
      ⟨2, 4, extendPacket8 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2c, extendPacket8 0x4c, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x6b, extendPacket8 0x4b0⟩,
      ⟨extendPacket8 0xc, extendPacket8 0x6c, extendPacket8 0x618⟩], [
      ⟨0, 1, extendPacket8 0x4408⟩,
      ⟨0, 2, extendPacket8 0x4590⟩,
      ⟨0, 3, extendPacket8 0x198⟩,
      ⟨0, 5, extendPacket8 0x78⟩,
      ⟨0, 6, extendPacket8 0x78⟩,
      ⟨1, 2, extendPacket8 0x4391⟩,
      ⟨1, 3, extendPacket8 0x198⟩,
      ⟨1, 5, extendPacket8 0x78⟩,
      ⟨1, 6, extendPacket8 0x78⟩,
      ⟨2, 3, extendPacket8 0x282⟩,
      ⟨2, 5, extendPacket8 0x78⟩,
      ⟨2, 6, extendPacket8 0x1e0⟩,
      ⟨3, 5, extendPacket8 0x282⟩,
      ⟨5, 6, extendPacket8 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x13, extendPacket8 0x73, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x74, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x7b, extendPacket8 0x4803⟩], [
      ⟨0, 1, extendPacket8 0x5028⟩,
      ⟨0, 2, extendPacket8 0x79b2⟩,
      ⟨0, 3, extendPacket8 0x4113⟩,
      ⟨1, 2, extendPacket8 0x910⟩,
      ⟨1, 3, extendPacket8 0x2112⟩,
      ⟨2, 3, extendPacket8 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x7, extendPacket8 0x7, extendPacket8 0x4b00⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x8, extendPacket8 0x4b00⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0x6d92⟩,
      ⟨0, 3, extendPacket8 0x4408⟩,
      ⟨1, 2, extendPacket8 0xf11⟩,
      ⟨1, 3, extendPacket8 0x601⟩,
      ⟨2, 3, extendPacket8 0x910⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1f, extendPacket8 0x1f, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x26, extendPacket8 0x140a⟩], [
      ⟨0, 1, extendPacket8 0x208a⟩,
      ⟨0, 2, extendPacket8 0x208a⟩,
      ⟨0, 3, extendPacket8 0x1420⟩,
      ⟨0, 4, extendPacket8 0x1420⟩,
      ⟨0, 5, extendPacket8 0x1420⟩,
      ⟨1, 2, extendPacket8 0x2390⟩,
      ⟨1, 3, extendPacket8 0x2112⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨1, 5, extendPacket8 0x208a⟩,
      ⟨2, 3, extendPacket8 0x2208⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨2, 5, extendPacket8 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x1c, extendPacket8 0x7c, extendPacket8 0x4c8⟩,
      ⟨extendPacket8 0x52, extendPacket8 0x2, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x64, extendPacket8 0x4, extendPacket8 0x4848⟩,
      ⟨extendPacket8 0x39, extendPacket8 0x9, extendPacket8 0x2a80⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x1d30⟩,
      ⟨0, 3, extendPacket8 0x198⟩,
      ⟨1, 2, extendPacket8 0x6001⟩,
      ⟨1, 3, extendPacket8 0x601⟩,
      ⟨1, 4, extendPacket8 0x2409⟩,
      ⟨1, 5, extendPacket8 0x2409⟩,
      ⟨1, 6, extendPacket8 0x2409⟩,
      ⟨2, 3, extendPacket8 0x299a⟩,
      ⟨2, 4, extendPacket8 0x216a⟩,
      ⟨2, 5, extendPacket8 0x216a⟩,
      ⟨2, 6, extendPacket8 0x31c9⟩,
      ⟨3, 4, extendPacket8 0x198⟩,
      ⟨3, 5, extendPacket8 0x1e0⟩,
      ⟨3, 6, extendPacket8 0x198⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x4a, extendPacket8 0x1a, extendPacket8 0x186⟩,
      ⟨extendPacket8 0x45, extendPacket8 0x15, extendPacket8 0x505⟩,
      ⟨extendPacket8 0x26, extendPacket8 0x16, extendPacket8 0x606⟩,
      ⟨extendPacket8 0x29, extendPacket8 0x19, extendPacket8 0x285⟩], [
      ⟨0, 1, extendPacket8 0x2208⟩,
      ⟨0, 2, extendPacket8 0x2591⟩,
      ⟨0, 3, extendPacket8 0x483⟩,
      ⟨1, 2, extendPacket8 0x2713⟩,
      ⟨1, 3, extendPacket8 0x268b⟩,
      ⟨2, 3, extendPacket8 0x2112⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x55, extendPacket8 0x5, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x5d, extendPacket8 0xd, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x42, extendPacket8 0x12, extendPacket8 0x6600⟩], [
      ⟨0, 1, extendPacket8 0x6600⟩,
      ⟨0, 2, extendPacket8 0x4590⟩,
      ⟨0, 3, extendPacket8 0x4113⟩,
      ⟨0, 4, extendPacket8 0x4408⟩,
      ⟨1, 3, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x2208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 3 173 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
