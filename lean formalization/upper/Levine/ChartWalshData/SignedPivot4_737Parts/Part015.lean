import Levine.ChartWalshData.SignedPivot4_737Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 4 737 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0x6e], 7, ![
    ⟨extendPacket10 0x39, extendPacket10 0x2a81⟩,
    ⟨extendPacket10 0x7a, extendPacket10 0x1882⟩,
    ⟨extendPacket10 0xa4, extendPacket10 0x6008⟩,
    ⟨extendPacket10 0x10, extendPacket10 0x4⟩,
    ⟨extendPacket10 0xc8, extendPacket10 0x6690⟩,
    ⟨extendPacket10 0x80, extendPacket10 0x1820⟩,
    ⟨extendPacket10 0xe0, extendPacket10 0x1940⟩], [
    ⟨16, [
      ⟨extendPacket10 0x29, extendPacket10 0x9, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0x24, extendPacket10 0x24, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x1d, extendPacket10 0x25, extendPacket10 0x1089⟩,
      ⟨extendPacket10 0x22, extendPacket10 0x3a, extendPacket10 0x2222⟩,
      ⟨extendPacket10 0x1b, extendPacket10 0x3b, extendPacket10 0x4803⟩], [
      ⟨0, 1, extendPacket10 0x1273⟩,
      ⟨0, 2, extendPacket10 0x28e9⟩,
      ⟨0, 3, extendPacket10 0x28e9⟩,
      ⟨0, 4, extendPacket10 0x4209⟩,
      ⟨0, 5, extendPacket10 0x2208⟩,
      ⟨1, 2, extendPacket10 0x6001⟩,
      ⟨1, 5, extendPacket10 0x8f0⟩,
      ⟨2, 3, extendPacket10 0x6001⟩,
      ⟨2, 4, extendPacket10 0x6001⟩,
      ⟨2, 5, extendPacket10 0x863⟩,
      ⟨3, 5, extendPacket10 0x863⟩,
      ⟨4, 5, extendPacket10 0x863⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x11, extendPacket10 0x51, extendPacket10 0x550⟩,
      ⟨extendPacket10 0x23, extendPacket10 0x63, extendPacket10 0x3300⟩,
      ⟨extendPacket10 0xa, extendPacket10 0x6a, extendPacket10 0x1860⟩,
      ⟨extendPacket10 0xc, extendPacket10 0x74, extendPacket10 0x618⟩,
      ⟨extendPacket10 0x25, extendPacket10 0x7d, extendPacket10 0x2828⟩], [
      ⟨0, 1, extendPacket10 0x2208⟩,
      ⟨0, 2, extendPacket10 0x2208⟩,
      ⟨0, 3, extendPacket10 0x8f0⟩,
      ⟨0, 4, extendPacket10 0x2618⟩,
      ⟨0, 5, extendPacket10 0x8f0⟩,
      ⟨0, 6, extendPacket10 0x1062⟩,
      ⟨1, 3, extendPacket10 0x10f1⟩,
      ⟨1, 5, extendPacket10 0x8f0⟩,
      ⟨1, 6, extendPacket10 0x140⟩,
      ⟨2, 3, extendPacket10 0x2019⟩,
      ⟨2, 4, extendPacket10 0x410⟩,
      ⟨2, 5, extendPacket10 0x863⟩,
      ⟨3, 6, extendPacket10 0x863⟩,
      ⟨4, 5, extendPacket10 0xc73⟩,
      ⟨4, 6, extendPacket10 0x140⟩,
      ⟨5, 6, extendPacket10 0x140⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x39, extendPacket10 0x1, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0x43, extendPacket10 0x3, extendPacket10 0x3003⟩,
      ⟨extendPacket10 0x16, extendPacket10 0x16, extendPacket10 0x1e00⟩,
      ⟨extendPacket10 0x2f, extendPacket10 0x17, extendPacket10 0x483⟩], [
      ⟨0, 1, extendPacket10 0x3818⟩,
      ⟨0, 2, extendPacket10 0xae1⟩,
      ⟨0, 4, extendPacket10 0x601⟩,
      ⟨1, 2, extendPacket10 0x1062⟩,
      ⟨1, 4, extendPacket10 0x1a83⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xf1, extendPacket10 0x11, extendPacket10 0x4411⟩,
      ⟨extendPacket10 0x6c, extendPacket10 0x14, extendPacket10 0x618⟩,
      ⟨extendPacket10 0x6, extendPacket10 0x1e, extendPacket10 0xa0a⟩,
      ⟨extendPacket10 0xb, extendPacket10 0x33, extendPacket10 0x4803⟩], [
      ⟨0, 1, extendPacket10 0x1273⟩,
      ⟨0, 2, extendPacket10 0x8f0⟩,
      ⟨0, 3, extendPacket10 0x2af8⟩,
      ⟨0, 4, extendPacket10 0x410⟩,
      ⟨0, 5, extendPacket10 0x388b⟩,
      ⟨1, 2, extendPacket10 0x408b⟩,
      ⟨1, 3, extendPacket10 0x93⟩,
      ⟨1, 5, extendPacket10 0x93⟩,
      ⟨2, 3, extendPacket10 0x2019⟩,
      ⟨2, 4, extendPacket10 0x410⟩,
      ⟨2, 5, extendPacket10 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x7, extendPacket10 0x47, extendPacket10 0x4b00⟩,
      ⟨extendPacket10 0x2e, extendPacket10 0x4e, extendPacket10 0x6180⟩,
      ⟨extendPacket10 0x28, extendPacket10 0x50, extendPacket10 0x2a80⟩], [
      ⟨0, 1, extendPacket10 0x3818⟩,
      ⟨0, 2, extendPacket10 0x6ae0⟩,
      ⟨0, 3, extendPacket10 0x8f0⟩,
      ⟨0, 4, extendPacket10 0x2208⟩,
      ⟨0, 6, extendPacket10 0x1122⟩,
      ⟨1, 4, extendPacket10 0xae1⟩,
      ⟨2, 3, extendPacket10 0x6001⟩,
      ⟨3, 6, extendPacket10 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xd, extendPacket10 0x2d, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x17, extendPacket10 0x4f, extendPacket10 0x4848⟩,
      ⟨extendPacket10 0x1a, extendPacket10 0x62, extendPacket10 0x1860⟩], [
      ⟨0, 2, extendPacket10 0x8f0⟩,
      ⟨0, 3, extendPacket10 0x8f0⟩,
      ⟨0, 5, extendPacket10 0x8f0⟩,
      ⟨0, 6, extendPacket10 0x1062⟩,
      ⟨1, 2, extendPacket10 0x50e9⟩,
      ⟨1, 3, extendPacket10 0x10f1⟩,
      ⟨1, 5, extendPacket10 0x8f0⟩,
      ⟨1, 6, extendPacket10 0x1801⟩,
      ⟨2, 5, extendPacket10 0x487b⟩,
      ⟨2, 6, extendPacket10 0x487b⟩,
      ⟨3, 5, extendPacket10 0x863⟩,
      ⟨3, 6, extendPacket10 0x863⟩,
      ⟨5, 6, extendPacket10 0x863⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0xf0, extendPacket10 0x48, extendPacket10 0x1144⟩,
      ⟨extendPacket10 0x8a, extendPacket10 0x4a, extendPacket10 0x186⟩,
      ⟨extendPacket10 0x1, extendPacket10 0x59, extendPacket10 0x5050⟩,
      ⟨extendPacket10 0x1c, extendPacket10 0x7c, extendPacket10 0x618⟩,
      ⟨extendPacket10 0x53, extendPacket10 0xb, extendPacket10 0x3003⟩,
      ⟨extendPacket10 0x8d, extendPacket10 0xd, extendPacket10 0x285⟩,
      ⟨extendPacket10 0xce, extendPacket10 0xe, extendPacket10 0x208a⟩,
      ⟨extendPacket10 0xf7, extendPacket10 0xf, extendPacket10 0x5005⟩,
      ⟨extendPacket10 0x8b, extendPacket10 0x13, extendPacket10 0x483⟩], [
      ⟨0, 1, extendPacket10 0x1801⟩,
      ⟨0, 2, extendPacket10 0x6092⟩,
      ⟨0, 3, extendPacket10 0x93⟩,
      ⟨0, 4, extendPacket10 0x4619⟩,
      ⟨0, 5, extendPacket10 0x2208⟩,
      ⟨0, 6, extendPacket10 0xa72⟩,
      ⟨1, 2, extendPacket10 0x507a⟩,
      ⟨1, 3, extendPacket10 0x93⟩,
      ⟨1, 4, extendPacket10 0x1c82⟩,
      ⟨1, 6, extendPacket10 0x923⟩,
      ⟨2, 4, extendPacket10 0x449b⟩,
      ⟨2, 5, extendPacket10 0x2019⟩,
      ⟨2, 6, extendPacket10 0x4018⟩,
      ⟨3, 4, extendPacket10 0x483⟩,
      ⟨4, 5, extendPacket10 0x410⟩,
      ⟨4, 6, extendPacket10 0xce0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
