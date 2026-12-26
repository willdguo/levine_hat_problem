import Levine.ChartWalshData.SignedPivot4_532Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x23002d0025002b], 7, ![
    ⟨extendPacket5 0xb1007a00920059, extendPacket5 0x44211c8277222f81⟩,
    ⟨extendPacket5 0x44005900b100ac, extendPacket5 0x7d282f8144211688⟩,
    ⟨extendPacket5 0x800a400080072, extendPacket5 0x7f8069087f806302⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0x7200c000a400c0, extendPacket5 0x6302141069081410⟩,
    ⟨extendPacket5 0xc000e800c000e8, extendPacket5 0x14106ba014106ba0⟩,
    ⟨extendPacket5 0x80008000800080, extendPacket5 0x1140114011401140⟩], [
    ⟨16, [
      ⟨extendPacket5 0x4c00e3003300eb, extendPacket5 0x60013000b0015, extendPacket5 0x2a8211203034803⟩,
      ⟨extendPacket5 0xe5000e003b0025, extendPacket5 0xb001d000f001b, extendPacket5 0x2805619e04832d00⟩,
      ⟨extendPacket5 0xed002d0026000e, extendPacket5 0xf001e0019001e, extendPacket5 0x4209500506066018⟩,
      ⟨extendPacket5 0x260036002e0036, extendPacket5 0x1a0025001d0026, extendPacket5 0xc0c140a0186140a⟩,
      ⟨extendPacket5 0x2e005c00e60003, extendPacket5 0x1e002c00390035, extendPacket5 0x618002a8001e1111⟩,
      ⟨extendPacket5 0x25002600ee00eb, extendPacket5 0x2b002d003d0015, extendPacket5 0x5050606001e0000⟩,
      ⟨extendPacket5 0x30005003300eb, extendPacket5 0x31002e000b0015, extendPacket5 0x33002d00000000⟩,
      ⟨extendPacket5 0xe600e3003300eb, extendPacket5 0x3a0013000b0015, extendPacket5 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket5 0x39391f22125018d0⟩,
      ⟨0, 2, extendPacket5 0x61b4cb300232cb2⟩,
      ⟨0, 3, extendPacket5 0x49910f100000888⟩,
      ⟨0, 4, extendPacket5 0x408b14410611057a⟩,
      ⟨0, 5, extendPacket5 0x10d8119801e9408b⟩,
      ⟨1, 2, extendPacket5 0x2772682a01e94022⟩,
      ⟨1, 3, extendPacket5 0x1ca208a000000a9⟩,
      ⟨1, 4, extendPacket5 0x2b6305d900001058⟩,
      ⟨1, 5, extendPacket5 0x57a0169146201ca⟩,
      ⟨2, 3, extendPacket5 0x282016900004141⟩,
      ⟨2, 4, extendPacket5 0x499057a01ca0163⟩,
      ⟨2, 5, extendPacket5 0x1ca055901ca⟩,
      ⟨3, 4, extendPacket5 0x1ca041300000419⟩,
      ⟨3, 5, extendPacket5 0x499000000000000⟩,
      ⟨4, 5, extendPacket5 0x419⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3500230023002b, extendPacket5 0x23000300030005, extendPacket5 0x909030330034c80⟩,
      ⟨extendPacket5 0x3d00ed002b00e5, extendPacket5 0x27000e0007000b, extendPacket5 0x1089420904830909⟩,
      ⟨extendPacket5 0xb001e00180035, extendPacket5 0x350015000c0013, extendPacket5 0x4c80208a19802409⟩,
      ⟨extendPacket5 0x3100e8001500e8, extendPacket5 0x41002000120020, extendPacket5 0x550061802d006180⟩], [
      ⟨0, 1, extendPacket5 0x22ab11183d20⟩,
      ⟨0, 2, extendPacket5 0x414101ca1cea4dd0⟩,
      ⟨0, 3, extendPacket5 0x111809eb⟩,
      ⟨0, 4, extendPacket5 0x416800a32c9134cb⟩,
      ⟨0, 5, extendPacket5 0x40a200000000208a⟩,
      ⟨0, 6, extendPacket5 0x4412000000000000⟩,
      ⟨1, 2, extendPacket5 0x1cc9634908ab0000⟩,
      ⟨1, 3, extendPacket5 0x221000000a9⟩,
      ⟨1, 4, extendPacket5 0x8a12140000000a9⟩,
      ⟨1, 5, extendPacket5 0x15a2208a00000000⟩,
      ⟨1, 6, extendPacket5 0x1112000000000000⟩,
      ⟨2, 3, extendPacket5 0x402808880000⟩,
      ⟨2, 4, extendPacket5 0x499016909420000⟩,
      ⟨2, 5, extendPacket5 0x414100004141⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x80033003e003b, extendPacket5 0x4000b0015000d, extendPacket5 0x1e003300208a4803⟩,
      ⟨extendPacket5 0x36003d001d001e, extendPacket5 0x12001600160016, extendPacket5 0x1e00108902a8410a⟩,
      ⟨extendPacket5 0x8004c0012001d, extendPacket5 0x4002400410023, extendPacket5 0x2a822221089⟩,
      ⟨extendPacket5 0x80015003e0028, extendPacket5 0x4002600150030, extendPacket5 0x212100001980⟩], [
      ⟨0, 1, extendPacket5 0x372007f80419⟩,
      ⟨0, 2, extendPacket5 0x10f1269b09eb⟩,
      ⟨0, 3, extendPacket5 0x10f100000821⟩,
      ⟨0, 4, extendPacket5 0x4b01441222b1c60⟩,
      ⟨0, 5, extendPacket5 0x49c9⟩,
      ⟨0, 6, extendPacket5 0x222b0000⟩,
      ⟨1, 2, extendPacket5 0x1d03220804b0408b⟩,
      ⟨1, 3, extendPacket5 0x23c200000000⟩,
      ⟨1, 4, extendPacket5 0x1b31158b01ca14e8⟩,
      ⟨1, 5, extendPacket5 0x22ab000001ca⟩,
      ⟨2, 3, extendPacket5 0x4022⟩,
      ⟨2, 4, extendPacket5 0x348016900004022⟩,
      ⟨2, 5, extendPacket5 0x1ca00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18002800080026, extendPacket5 0xc00300004002e, extendPacket5 0x618078001e001e00⟩,
      ⟨extendPacket5 0x3e002400360038, extendPacket5 0x16004400110038, extendPacket5 0x618078001e001e00⟩], [
      ⟨0, 1, extendPacket5 0x4412152800000942⟩,
      ⟨0, 2, extendPacket5 0x57a191017090c38⟩,
      ⟨0, 3, extendPacket5 0x40a2000000000000⟩,
      ⟨0, 4, extendPacket5 0x45d81cc91f810a0a⟩,
      ⟨0, 5, extendPacket5 0x191000000000⟩,
      ⟨0, 6, extendPacket5 0x119800000000⟩,
      ⟨1, 2, extendPacket5 0x4b0214000001310⟩,
      ⟨1, 3, extendPacket5 0x20a3000000000000⟩,
      ⟨1, 4, extendPacket5 0x214035a200001441⟩,
      ⟨1, 5, extendPacket5 0x214000000000⟩,
      ⟨1, 6, extendPacket5 0x208a00000000⟩,
      ⟨2, 3, extendPacket5 0x1ca000000000000⟩,
      ⟨2, 4, extendPacket5 0x499414109420000⟩,
      ⟨2, 5, extendPacket5 0x414100000000⟩,
      ⟨2, 6, extendPacket5 0x480300000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_532
