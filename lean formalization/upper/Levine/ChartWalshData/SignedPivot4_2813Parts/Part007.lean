import Levine.ChartWalshData.SignedPivot4_2813Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2813 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2813 ledger0.rates packet2 = true)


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
def block2 : Section.Block 4 2813 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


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
theorem paid2 : Section.Scores.paid block2 = true :=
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
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xad], 7, ![
    ⟨extendPacket3 0xe2, extendPacket3 0x6102⟩,
    ⟨extendPacket3 0xb9, extendPacket3 0x2c81⟩,
    ⟨extendPacket3 0xfc, extendPacket3 0x88⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x7884⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x79a0⟩,
    ⟨extendPacket3 0xd8, extendPacket3 0x7890⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x640⟩], [
    ⟨16, [
      ⟨extendPacket3 0x61, extendPacket3 0x22, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x2d, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x42, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0xfb, extendPacket3 0x43, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x5c, extendPacket3 0x44, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x4e, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x28bf⟩,
      ⟨0, 2, extendPacket3 0x208a⟩,
      ⟨0, 3, extendPacket3 0x2037⟩,
      ⟨0, 5, extendPacket3 0x4036⟩,
      ⟨0, 6, extendPacket3 0x4036⟩,
      ⟨1, 2, extendPacket3 0x2c43⟩,
      ⟨1, 3, extendPacket3 0x34ff⟩,
      ⟨1, 5, extendPacket3 0x1475⟩,
      ⟨1, 6, extendPacket3 0x441⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 5, extendPacket3 0xbd⟩,
      ⟨2, 6, extendPacket3 0x2fd⟩,
      ⟨3, 5, extendPacket3 0xbd⟩,
      ⟨3, 6, extendPacket3 0x6bc⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0x5, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x6, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x9, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x71, extendPacket3 0xa, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x17, extendPacket3 0x3480⟩], [
      ⟨0, 1, extendPacket3 0x45e8⟩,
      ⟨0, 2, extendPacket3 0x619e⟩,
      ⟨0, 3, extendPacket3 0x7117⟩,
      ⟨1, 2, extendPacket3 0x28bf⟩,
      ⟨1, 3, extendPacket3 0x2037⟩,
      ⟨1, 4, extendPacket3 0x2554⟩,
      ⟨2, 3, extendPacket3 0x1801⟩,
      ⟨3, 4, extendPacket3 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x24, extendPacket3 0x24, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0xf2, extendPacket3 0x29, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x36, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0xf7, extendPacket3 0x37, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x3a, extendPacket3 0x5005⟩], [
      ⟨0, 1, extendPacket3 0x408b⟩,
      ⟨0, 2, extendPacket3 0x122⟩,
      ⟨0, 3, extendPacket3 0x19f⟩,
      ⟨0, 4, extendPacket3 0x4036⟩,
      ⟨0, 5, extendPacket3 0x2115⟩,
      ⟨1, 2, extendPacket3 0x28bf⟩,
      ⟨1, 3, extendPacket3 0x2037⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨1, 5, extendPacket3 0x30be⟩,
      ⟨2, 3, extendPacket3 0x1801⟩,
      ⟨2, 4, extendPacket3 0x19f⟩,
      ⟨3, 4, extendPacket3 0x1116⟩,
      ⟨4, 5, extendPacket3 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6a, extendPacket3 0x11, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x1e, extendPacket3 0x909⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x33, extendPacket3 0x33⟩,
      ⟨extendPacket3 0xac, extendPacket3 0x34, extendPacket3 0x198⟩], [
      ⟨0, 1, extendPacket3 0x4803⟩,
      ⟨0, 3, extendPacket3 0x21a8⟩,
      ⟨0, 5, extendPacket3 0x2037⟩,
      ⟨1, 2, extendPacket3 0xbd⟩,
      ⟨1, 3, extendPacket3 0x6889⟩,
      ⟨1, 4, extendPacket3 0x122⟩,
      ⟨1, 5, extendPacket3 0x2037⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 5, extendPacket3 0xbd⟩,
      ⟨4, 5, extendPacket3 0x122⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa2, extendPacket3 0x19, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0xf9, extendPacket3 0x1a, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x1b, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x28bf⟩,
      ⟨0, 3, extendPacket3 0xbd⟩,
      ⟨1, 3, extendPacket3 0x4036⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x47, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x50, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x63, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x6834⟩,
      ⟨0, 2, extendPacket3 0x4036⟩,
      ⟨0, 3, extendPacket3 0x1089⟩,
      ⟨0, 4, extendPacket3 0x6001⟩,
      ⟨0, 5, extendPacket3 0x208a⟩,
      ⟨1, 2, extendPacket3 0x835⟩,
      ⟨1, 4, extendPacket3 0x888⟩,
      ⟨1, 5, extendPacket3 0x1089⟩,
      ⟨3, 4, extendPacket3 0x1089⟩,
      ⟨3, 5, extendPacket3 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x2, extendPacket3 0x59, extendPacket3 0x2244⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x6a, extendPacket3 0x2244⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x7d, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0xd6, extendPacket3 0xd, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x60bc⟩,
      ⟨0, 3, extendPacket3 0xbd⟩,
      ⟨0, 4, extendPacket3 0x208a⟩,
      ⟨0, 5, extendPacket3 0x208a⟩,
      ⟨0, 6, extendPacket3 0x2277⟩,
      ⟨1, 3, extendPacket3 0x4036⟩,
      ⟨1, 4, extendPacket3 0x888⟩,
      ⟨1, 5, extendPacket3 0x888⟩,
      ⟨1, 6, extendPacket3 0x2a42⟩,
      ⟨3, 4, extendPacket3 0x1089⟩,
      ⟨3, 5, extendPacket3 0x1089⟩,
      ⟨3, 6, extendPacket3 0x1034⟩,
      ⟨4, 6, extendPacket3 0x240⟩,
      ⟨5, 6, extendPacket3 0x240⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813
