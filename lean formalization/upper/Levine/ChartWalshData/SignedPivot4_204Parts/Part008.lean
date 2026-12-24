import Levine.ChartWalshData.SignedPivot4_204Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x33], 7, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x3e51⟩,
    ⟨extendPacket4 0x84, extendPacket4 0x1218⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x1480⟩,
    ⟨extendPacket4 0x92, extendPacket4 0xc02⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x6a60⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket4 0xb4, extendPacket4 0x12, extendPacket4 0x120c⟩,
      ⟨extendPacket4 0xa2, extendPacket4 0x18, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x1a, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x2d, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x37, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x19cb⟩,
      ⟨0, 2, extendPacket4 0x140a⟩,
      ⟨0, 3, extendPacket4 0x7cb⟩,
      ⟨0, 4, extendPacket4 0x4ff⟩,
      ⟨0, 5, extendPacket4 0x49e⟩,
      ⟨1, 2, extendPacket4 0x140a⟩,
      ⟨1, 5, extendPacket4 0x7c⟩,
      ⟨2, 3, extendPacket4 0x140a⟩,
      ⟨2, 4, extendPacket4 0x1d⟩,
      ⟨3, 4, extendPacket4 0x483⟩,
      ⟨3, 5, extendPacket4 0x4e2⟩,
      ⟨4, 5, extendPacket4 0x7c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x34, extendPacket4 0x32, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x38, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x4b, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x51, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x5e, extendPacket4 0x6006⟩], [
      ⟨0, 1, extendPacket4 0x355⟩,
      ⟨0, 2, extendPacket4 0x287e⟩,
      ⟨0, 3, extendPacket4 0x26f7⟩,
      ⟨0, 4, extendPacket4 0x7b7⟩,
      ⟨0, 5, extendPacket4 0x2696⟩,
      ⟨0, 6, extendPacket4 0x2696⟩,
      ⟨1, 4, extendPacket4 0x334⟩,
      ⟨1, 5, extendPacket4 0x334⟩,
      ⟨1, 6, extendPacket4 0x334⟩,
      ⟨2, 3, extendPacket4 0x923⟩,
      ⟨2, 4, extendPacket4 0x1d⟩,
      ⟨2, 5, extendPacket4 0x4141⟩,
      ⟨3, 4, extendPacket4 0x49e⟩,
      ⟨3, 5, extendPacket4 0x4120⟩,
      ⟨3, 6, extendPacket4 0x329⟩,
      ⟨4, 6, extendPacket4 0x329⟩,
      ⟨5, 6, extendPacket4 0x4209⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x5, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0xc7, extendPacket4 0xb, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x22, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x3f3c⟩,
      ⟨0, 2, extendPacket4 0x61⟩,
      ⟨0, 3, extendPacket4 0x31d4⟩,
      ⟨0, 5, extendPacket4 0x1a9e⟩,
      ⟨1, 2, extendPacket4 0x1417⟩,
      ⟨1, 3, extendPacket4 0x1d⟩,
      ⟨1, 5, extendPacket4 0x348⟩,
      ⟨2, 3, extendPacket4 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d, extendPacket4 0x27, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x28, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x41, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x38, extendPacket4 0x54, extendPacket4 0x6180⟩], [
      ⟨0, 2, extendPacket4 0x2c9c⟩,
      ⟨0, 3, extendPacket4 0x32e0⟩,
      ⟨0, 4, extendPacket4 0x26ea⟩,
      ⟨0, 5, extendPacket4 0x329c⟩,
      ⟨0, 6, extendPacket4 0x31a8⟩,
      ⟨1, 2, extendPacket4 0x1094⟩,
      ⟨1, 5, extendPacket4 0x4214⟩,
      ⟨2, 3, extendPacket4 0x1d29⟩,
      ⟨2, 4, extendPacket4 0x483⟩,
      ⟨2, 5, extendPacket4 0x483⟩,
      ⟨2, 6, extendPacket4 0x7aa⟩,
      ⟨3, 5, extendPacket4 0x4141⟩,
      ⟨4, 5, extendPacket4 0x4141⟩,
      ⟨4, 6, extendPacket4 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x29, extendPacket4 0x15, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xc0, extendPacket4 0x40, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x44, extendPacket4 0x6180⟩], [
      ⟨0, 1, extendPacket4 0x1742⟩,
      ⟨0, 2, extendPacket4 0x19d6⟩,
      ⟨0, 4, extendPacket4 0x2fa8⟩,
      ⟨0, 5, extendPacket4 0x4214⟩,
      ⟨0, 6, extendPacket4 0x6e88⟩,
      ⟨1, 2, extendPacket4 0x1417⟩,
      ⟨1, 5, extendPacket4 0x355⟩,
      ⟨2, 4, extendPacket4 0x483⟩,
      ⟨2, 5, extendPacket4 0x4141⟩,
      ⟨2, 6, extendPacket4 0x7aa⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4c, extendPacket4 0x6, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x16, extendPacket4 0xa, extendPacket4 0x618⟩], [
      ⟨0, 2, extendPacket4 0xa0a⟩,
      ⟨0, 3, extendPacket4 0x13a0⟩,
      ⟨1, 2, extendPacket4 0x1d⟩,
      ⟨1, 3, extendPacket4 0x1d⟩,
      ⟨2, 3, extendPacket4 0x1d29⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3f, extendPacket4 0x1f, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x4e, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x348⟩,
      ⟨0, 2, extendPacket4 0xda0⟩,
      ⟨0, 3, extendPacket4 0x140a⟩,
      ⟨0, 4, extendPacket4 0x2208⟩,
      ⟨0, 5, extendPacket4 0x4214⟩,
      ⟨0, 6, extendPacket4 0x601c⟩,
      ⟨1, 4, extendPacket4 0x329⟩,
      ⟨1, 5, extendPacket4 0x355⟩,
      ⟨1, 6, extendPacket4 0x1d⟩,
      ⟨2, 3, extendPacket4 0x1d29⟩,
      ⟨2, 4, extendPacket4 0x483⟩,
      ⟨2, 6, extendPacket4 0x483⟩,
      ⟨3, 4, extendPacket4 0x483⟩,
      ⟨3, 6, extendPacket4 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x3b, extendPacket4 0x3d, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x37, extendPacket4 0x5b, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x63, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x9d, extendPacket4 0x7, extendPacket4 0x20c1⟩], [
      ⟨0, 1, extendPacket4 0x483⟩,
      ⟨0, 2, extendPacket4 0x2140⟩,
      ⟨0, 3, extendPacket4 0x7c⟩,
      ⟨0, 4, extendPacket4 0x348⟩,
      ⟨0, 5, extendPacket4 0x601c⟩,
      ⟨0, 6, extendPacket4 0x6060⟩,
      ⟨1, 2, extendPacket4 0x483⟩,
      ⟨1, 3, extendPacket4 0x49e⟩,
      ⟨1, 4, extendPacket4 0x329⟩,
      ⟨1, 5, extendPacket4 0x1d⟩,
      ⟨2, 3, extendPacket4 0x483⟩,
      ⟨2, 4, extendPacket4 0x483⟩,
      ⟨2, 5, extendPacket4 0x483⟩,
      ⟨3, 5, extendPacket4 0x483⟩,
      ⟨3, 6, extendPacket4 0x483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 204 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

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

end Levine.ChartWalshPrice.SignedPivot4_204
