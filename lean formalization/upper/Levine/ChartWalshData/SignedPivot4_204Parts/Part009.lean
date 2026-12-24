import Levine.ChartWalshData.SignedPivot4_204Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3], 7, ![
    ⟨extendPacket5 0x71, extendPacket5 0x5421⟩,
    ⟨extendPacket5 0xa4, extendPacket5 0x1208⟩,
    ⟨extendPacket5 0xc8, extendPacket5 0x1480⟩,
    ⟨extendPacket5 0x12, extendPacket5 0x6662⟩,
    ⟨extendPacket5 0x90, extendPacket5 0x6a64⟩,
    ⟨extendPacket5 0xa0, extendPacket5 0x6a70⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket5 0xb9, extendPacket5 0x5, extendPacket5 0x40a1⟩,
      ⟨extendPacket5 0xc7, extendPacket5 0xb, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x1a, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x22, extendPacket5 0x6060⟩,
      ⟨extendPacket5 0xc0, extendPacket5 0x40, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x44, extendPacket5 0x6180⟩], [
      ⟨0, 1, extendPacket5 0x551d⟩,
      ⟨0, 2, extendPacket5 0x1089⟩,
      ⟨0, 3, extendPacket5 0x37⟩,
      ⟨0, 4, extendPacket5 0x10e8⟩,
      ⟨0, 5, extendPacket5 0x4120⟩,
      ⟨0, 6, extendPacket5 0x140a⟩,
      ⟨1, 2, extendPacket5 0x1714⟩,
      ⟨1, 3, extendPacket5 0x2121⟩,
      ⟨1, 4, extendPacket5 0x1089⟩,
      ⟨1, 6, extendPacket5 0x1a83⟩,
      ⟨2, 3, extendPacket5 0x2121⟩,
      ⟨2, 6, extendPacket5 0x79d⟩,
      ⟨3, 4, extendPacket5 0x923⟩,
      ⟨3, 5, extendPacket5 0x2140⟩,
      ⟨3, 6, extendPacket5 0x2208⟩,
      ⟨4, 6, extendPacket5 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb, extendPacket5 0x2d, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x2d, extendPacket5 0x37, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x38, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x4b, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x51, extendPacket5 0x505⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x5e, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0x4594⟩,
      ⟨0, 2, extendPacket5 0x4120⟩,
      ⟨0, 3, extendPacket5 0x13a0⟩,
      ⟨0, 5, extendPacket5 0x552a⟩,
      ⟨0, 6, extendPacket5 0x468a⟩,
      ⟨1, 2, extendPacket5 0x483⟩,
      ⟨1, 3, extendPacket5 0x3281⟩,
      ⟨1, 4, extendPacket5 0x923⟩,
      ⟨1, 5, extendPacket5 0x13a0⟩,
      ⟨1, 6, extendPacket5 0x914⟩,
      ⟨2, 3, extendPacket5 0x26bc⟩,
      ⟨2, 4, extendPacket5 0x483⟩,
      ⟨3, 5, extendPacket5 0x2121⟩,
      ⟨3, 6, extendPacket5 0x2121⟩,
      ⟨4, 6, extendPacket5 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d, extendPacket5 0x7, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x8, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x34, extendPacket5 0x12, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x15, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x1c, extendPacket5 0x1806⟩], [
      ⟨0, 1, extendPacket5 0x143d⟩,
      ⟨0, 3, extendPacket5 0x348⟩,
      ⟨0, 4, extendPacket5 0x10df⟩,
      ⟨1, 2, extendPacket5 0x79d⟩,
      ⟨1, 3, extendPacket5 0x3281⟩,
      ⟨1, 4, extendPacket5 0xa0a⟩,
      ⟨2, 3, extendPacket5 0x37⟩,
      ⟨2, 4, extendPacket5 0xda0⟩,
      ⟨3, 4, extendPacket5 0x2cb6⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3b, extendPacket5 0x1d, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x25, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x2a, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x33, extendPacket5 0x59, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x1714⟩,
      ⟨0, 2, extendPacket5 0x37⟩,
      ⟨0, 3, extendPacket5 0x4b4⟩,
      ⟨0, 4, extendPacket5 0x1d48⟩,
      ⟨0, 5, extendPacket5 0x10e8⟩,
      ⟨0, 6, extendPacket5 0x37⟩,
      ⟨1, 6, extendPacket5 0x1a83⟩,
      ⟨2, 3, extendPacket5 0x268b⟩,
      ⟨2, 4, extendPacket5 0xda0⟩,
      ⟨2, 5, extendPacket5 0x483⟩,
      ⟨3, 4, extendPacket5 0x2c81⟩,
      ⟨3, 5, extendPacket5 0x2121⟩,
      ⟨3, 6, extendPacket5 0x223f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x43, extendPacket5 0x2409⟩], [
      ⟨0, 1, extendPacket5 0x1714⟩,
      ⟨0, 2, extendPacket5 0x143d⟩,
      ⟨0, 3, extendPacket5 0x79d⟩,
      ⟨0, 6, extendPacket5 0x483⟩,
      ⟨1, 2, extendPacket5 0x140a⟩,
      ⟨1, 3, extendPacket5 0x329⟩,
      ⟨1, 4, extendPacket5 0x923⟩,
      ⟨1, 6, extendPacket5 0xa0a⟩,
      ⟨2, 3, extendPacket5 0x2121⟩,
      ⟨3, 6, extendPacket5 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3f, extendPacket5 0x3f, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x69, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x483⟩,
      ⟨0, 2, extendPacket5 0x37⟩,
      ⟨0, 3, extendPacket5 0x10e8⟩,
      ⟨0, 4, extendPacket5 0x146b⟩,
      ⟨0, 6, extendPacket5 0x37⟩,
      ⟨1, 2, extendPacket5 0x1714⟩,
      ⟨1, 3, extendPacket5 0x32b6⟩,
      ⟨1, 4, extendPacket5 0x923⟩,
      ⟨1, 6, extendPacket5 0x1a83⟩,
      ⟨2, 3, extendPacket5 0x223f⟩,
      ⟨3, 4, extendPacket5 0x25a2⟩,
      ⟨3, 6, extendPacket5 0x223f⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xb2, extendPacket5 0x28, extendPacket5 0xc12⟩,
      ⟨extendPacket5 0x94, extendPacket5 0x32, extendPacket5 0x120c⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0x4c, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x66, extendPacket5 0x618⟩,
      ⟨extendPacket5 0x25, extendPacket5 0x73, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0xab, extendPacket5 0xd, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x37⟩,
      ⟨0, 2, extendPacket5 0x483⟩,
      ⟨0, 3, extendPacket5 0x4d5⟩,
      ⟨0, 4, extendPacket5 0xd97⟩,
      ⟨0, 5, extendPacket5 0x1089⟩,
      ⟨0, 6, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x140a⟩,
      ⟨1, 3, extendPacket5 0x3281⟩,
      ⟨1, 4, extendPacket5 0x1089⟩,
      ⟨1, 5, extendPacket5 0x37⟩,
      ⟨1, 6, extendPacket5 0xa0a⟩,
      ⟨2, 3, extendPacket5 0x223f⟩,
      ⟨2, 5, extendPacket5 0x37⟩,
      ⟨2, 6, extendPacket5 0x483⟩,
      ⟨3, 4, extendPacket5 0x2c81⟩,
      ⟨3, 5, extendPacket5 0x2116⟩,
      ⟨3, 6, extendPacket5 0x225e⟩,
      ⟨4, 6, extendPacket5 0xa3d⟩,
      ⟨5, 6, extendPacket5 0x37⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x37, extendPacket5 0x7b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x63, extendPacket5 0x9, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0xe1, extendPacket5 0x11, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x9f, extendPacket5 0x1f, extendPacket5 0x5005⟩], [
      ⟨0, 1, extendPacket5 0x4b4⟩,
      ⟨0, 2, extendPacket5 0x4117⟩,
      ⟨0, 3, extendPacket5 0x329⟩,
      ⟨0, 4, extendPacket5 0x483⟩,
      ⟨0, 5, extendPacket5 0x45a3⟩,
      ⟨0, 6, extendPacket5 0x52b7⟩,
      ⟨1, 2, extendPacket5 0x1714⟩,
      ⟨1, 3, extendPacket5 0x37⟩,
      ⟨1, 4, extendPacket5 0x1397⟩,
      ⟨1, 6, extendPacket5 0x1a83⟩,
      ⟨2, 3, extendPacket5 0x329⟩,
      ⟨2, 4, extendPacket5 0x37⟩,
      ⟨3, 4, extendPacket5 0x2cb6⟩,
      ⟨3, 5, extendPacket5 0x483⟩,
      ⟨3, 6, extendPacket5 0x37⟩,
      ⟨4, 5, extendPacket5 0x923⟩,
      ⟨4, 6, extendPacket5 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x3c, extendPacket5 0x56, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x6e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0xda, extendPacket5 0xc, extendPacket5 0x2222⟩], [
      ⟨0, 1, extendPacket5 0x1714⟩,
      ⟨0, 2, extendPacket5 0x140a⟩,
      ⟨0, 3, extendPacket5 0x1714⟩,
      ⟨0, 4, extendPacket5 0x4e2⟩,
      ⟨0, 5, extendPacket5 0x10e8⟩,
      ⟨1, 2, extendPacket5 0x1714⟩,
      ⟨1, 3, extendPacket5 0x319f⟩,
      ⟨1, 4, extendPacket5 0x329⟩,
      ⟨1, 5, extendPacket5 0x1089⟩,
      ⟨2, 3, extendPacket5 0x79d⟩,
      ⟨2, 4, extendPacket5 0x483⟩,
      ⟨2, 5, extendPacket5 0x483⟩,
      ⟨3, 5, extendPacket5 0x25a2⟩,
      ⟨3, 6, extendPacket5 0x223f⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x38, extendPacket5 0x74, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x7c, extendPacket5 0x1e0⟩,
      ⟨extendPacket5 0x90, extendPacket5 0x10, extendPacket5 0x6060⟩], [
      ⟨0, 1, extendPacket5 0x1714⟩,
      ⟨0, 2, extendPacket5 0x552a⟩,
      ⟨0, 3, extendPacket5 0x4b4⟩,
      ⟨0, 5, extendPacket5 0x4120⟩,
      ⟨0, 6, extendPacket5 0x423e⟩,
      ⟨1, 2, extendPacket5 0x1714⟩,
      ⟨2, 3, extendPacket5 0x26dd⟩,
      ⟨3, 5, extendPacket5 0x2140⟩,
      ⟨3, 6, extendPacket5 0x2140⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet5 = true)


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
def block5 : Section.Block 4 204 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204
