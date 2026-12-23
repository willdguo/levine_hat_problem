import Levine.ChartWalshData.SignedPivot4_2813Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2813 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2813 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2813 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xcc], 7, ![
    ⟨extendPacket2 0xb9, extendPacket2 0x2c81⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x6102⟩,
    ⟨extendPacket2 0xfc, extendPacket2 0x88⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x704⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x79a0⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x710⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x79c0⟩], [
    ⟨16, [
      ⟨extendPacket2 0xf1, extendPacket2 0x19, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x24, extendPacket2 0x618⟩,
      ⟨extendPacket2 0xf2, extendPacket2 0x2a, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x35, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0xff, extendPacket2 0x37, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x39, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x2063⟩,
      ⟨0, 2, extendPacket2 0x4fc⟩,
      ⟨0, 3, extendPacket2 0x2662⟩,
      ⟨0, 4, extendPacket2 0x58a⟩,
      ⟨0, 5, extendPacket2 0xe9⟩,
      ⟨1, 2, extendPacket2 0x6177⟩,
      ⟨1, 3, extendPacket2 0x4062⟩,
      ⟨1, 4, extendPacket2 0x3003⟩,
      ⟨1, 5, extendPacket2 0x4114⟩,
      ⟨2, 4, extendPacket2 0x1089⟩,
      ⟨2, 5, extendPacket2 0x176⟩,
      ⟨3, 4, extendPacket2 0x1302⟩,
      ⟨3, 5, extendPacket2 0x176⟩,
      ⟨4, 5, extendPacket2 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x45, extendPacket2 0x5, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x41, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0x42, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x4d, extendPacket2 0x5280⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x5a, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x5c, extendPacket2 0x528⟩], [
      ⟨0, 1, extendPacket2 0x4fc⟩,
      ⟨0, 2, extendPacket2 0xe9⟩,
      ⟨0, 3, extendPacket2 0x2662⟩,
      ⟨0, 4, extendPacket2 0x149c⟩,
      ⟨0, 6, extendPacket2 0x25e9⟩,
      ⟨1, 2, extendPacket2 0x6001⟩,
      ⟨1, 3, extendPacket2 0x4663⟩,
      ⟨1, 4, extendPacket2 0x30ea⟩,
      ⟨1, 6, extendPacket2 0xe9⟩,
      ⟨2, 3, extendPacket2 0x38b⟩,
      ⟨2, 4, extendPacket2 0x11ff⟩,
      ⟨2, 6, extendPacket2 0x19f⟩,
      ⟨3, 4, extendPacket2 0x1302⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf, extendPacket2 0x47, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0xfd, extendPacket2 0x6d, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xf0, extendPacket2 0x70, extendPacket2 0x550⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x72, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x74, extendPacket2 0x78⟩], [
      ⟨0, 1, extendPacket2 0x6562⟩,
      ⟨0, 2, extendPacket2 0x208a⟩,
      ⟨0, 3, extendPacket2 0x58a⟩,
      ⟨0, 4, extendPacket2 0x208a⟩,
      ⟨0, 5, extendPacket2 0x2500⟩,
      ⟨1, 2, extendPacket2 0x619e⟩,
      ⟨1, 3, extendPacket2 0x4501⟩,
      ⟨1, 4, extendPacket2 0x71fe⟩,
      ⟨1, 5, extendPacket2 0x2063⟩,
      ⟨2, 4, extendPacket2 0xe9⟩,
      ⟨2, 5, extendPacket2 0x19f⟩,
      ⟨2, 6, extendPacket2 0x176⟩,
      ⟨3, 4, extendPacket2 0x1089⟩,
      ⟨4, 5, extendPacket2 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0x6, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x22, extendPacket2 0xa, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x17, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x1b, extendPacket2 0x303⟩], [
      ⟨0, 2, extendPacket2 0x415⟩,
      ⟨0, 3, extendPacket2 0x268b⟩,
      ⟨0, 4, extendPacket2 0x58a⟩,
      ⟨1, 2, extendPacket2 0x6177⟩,
      ⟨1, 3, extendPacket2 0x4062⟩,
      ⟨3, 4, extendPacket2 0x38b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf3, extendPacket2 0x43, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0xfe, extendPacket2 0x5e, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x63, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x69, extendPacket2 0x55⟩], [
      ⟨0, 1, extendPacket2 0x2063⟩,
      ⟨0, 2, extendPacket2 0x2476⟩,
      ⟨0, 3, extendPacket2 0x27fd⟩,
      ⟨0, 4, extendPacket2 0x2500⟩,
      ⟨0, 5, extendPacket2 0x2063⟩,
      ⟨1, 2, extendPacket2 0x2063⟩,
      ⟨1, 3, extendPacket2 0x2277⟩,
      ⟨1, 4, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0x2277⟩,
      ⟨1, 6, extendPacket2 0xe9⟩,
      ⟨2, 3, extendPacket2 0x214⟩,
      ⟨3, 4, extendPacket2 0x214⟩,
      ⟨3, 5, extendPacket2 0x214⟩,
      ⟨3, 6, extendPacket2 0xe9⟩,
      ⟨4, 5, extendPacket2 0x1089⟩,
      ⟨5, 6, extendPacket2 0xe9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd, extendPacket2 0x1d, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x2e, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x33, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x249f⟩,
      ⟨0, 2, extendPacket2 0xe9⟩,
      ⟨0, 3, extendPacket2 0x2115⟩,
      ⟨0, 4, extendPacket2 0x208a⟩,
      ⟨0, 5, extendPacket2 0x19f⟩,
      ⟨1, 2, extendPacket2 0x19f⟩,
      ⟨1, 3, extendPacket2 0x2476⟩,
      ⟨1, 4, extendPacket2 0x2063⟩,
      ⟨2, 4, extendPacket2 0xe9⟩,
      ⟨2, 5, extendPacket2 0x19f⟩,
      ⟨3, 4, extendPacket2 0x176⟩,
      ⟨3, 5, extendPacket2 0x176⟩,
      ⟨4, 5, extendPacket2 0x176⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813
