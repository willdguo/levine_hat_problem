import Levine.ChartWalshData.SignedPivot4_2875Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2875 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2875 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2875 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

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

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x43], 7, ![
    ⟨extendPacket3 0x61, extendPacket3 0x5411⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7818⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x3980⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x60⟩,
    ⟨extendPacket3 0xc2, extendPacket3 0x2142⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket3 0x61, extendPacket3 0x1, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x2, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x71, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0xbc, extendPacket3 0xe, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x25, extendPacket3 0x4c80⟩], [
      ⟨0, 1, extendPacket3 0x5280⟩,
      ⟨0, 2, extendPacket3 0xe94⟩,
      ⟨0, 3, extendPacket3 0x1d⟩,
      ⟨0, 5, extendPacket3 0x4408⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x181c⟩,
      ⟨2, 3, extendPacket3 0x895⟩,
      ⟨2, 5, extendPacket3 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x88, extendPacket3 0x4, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0xac, extendPacket3 0x6, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x4a, extendPacket3 0x24, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0x34, extendPacket3 0x8a2⟩], [
      ⟨0, 5, extendPacket3 0x1094⟩,
      ⟨1, 2, extendPacket3 0x19f⟩,
      ⟨1, 4, extendPacket3 0x7f⟩,
      ⟨1, 5, extendPacket3 0x895⟩,
      ⟨2, 4, extendPacket3 0x8ea⟩,
      ⟨4, 5, extendPacket3 0x62⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x45, extendPacket3 0x3, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x2f, extendPacket3 0x34cb⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x3d, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x44, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0xa0, extendPacket3 0x50, extendPacket3 0x660⟩], [
      ⟨0, 2, extendPacket3 0x1e1d⟩,
      ⟨0, 3, extendPacket3 0x601⟩,
      ⟨0, 4, extendPacket3 0x62⟩,
      ⟨0, 5, extendPacket3 0x1695⟩,
      ⟨0, 6, extendPacket3 0x1094⟩,
      ⟨1, 2, extendPacket3 0x319c⟩,
      ⟨1, 3, extendPacket3 0x388b⟩,
      ⟨1, 5, extendPacket3 0x29ff⟩,
      ⟨1, 6, extendPacket3 0x895⟩,
      ⟨2, 4, extendPacket3 0x8ea⟩,
      ⟨2, 6, extendPacket3 0x601⟩,
      ⟨3, 4, extendPacket3 0x62⟩,
      ⟨4, 5, extendPacket3 0x62⟩,
      ⟨4, 6, extendPacket3 0x663⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14, extendPacket3 0x1a, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x35, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x6283⟩,
      ⟨0, 2, extendPacket3 0x5a08⟩,
      ⟨0, 3, extendPacket3 0x5280⟩,
      ⟨0, 4, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x5280⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨1, 5, extendPacket3 0x2802⟩,
      ⟨2, 4, extendPacket3 0x90a⟩,
      ⟨4, 5, extendPacket3 0x182⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2f, extendPacket3 0x37, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x4c, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x63, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x7a82⟩,
      ⟨0, 2, extendPacket3 0x4209⟩,
      ⟨0, 3, extendPacket3 0x5280⟩,
      ⟨0, 4, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x5280⟩,
      ⟨0, 6, extendPacket3 0x1089⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨1, 6, extendPacket3 0x2802⟩,
      ⟨2, 4, extendPacket3 0x90a⟩,
      ⟨2, 5, extendPacket3 0x2802⟩,
      ⟨2, 6, extendPacket3 0x90a⟩,
      ⟨4, 5, extendPacket3 0x182⟩,
      ⟨5, 6, extendPacket3 0x182⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x28, extendPacket3 0x54, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x61, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x6b, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x601⟩,
      ⟨0, 2, extendPacket3 0x4d02⟩,
      ⟨0, 3, extendPacket3 0x4209⟩,
      ⟨0, 4, extendPacket3 0x4408⟩,
      ⟨0, 5, extendPacket3 0x4408⟩,
      ⟨0, 6, extendPacket3 0x4214⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 5, extendPacket3 0x2802⟩,
      ⟨1, 6, extendPacket3 0x4415⟩,
      ⟨2, 3, extendPacket3 0x90a⟩,
      ⟨2, 4, extendPacket3 0x90a⟩,
      ⟨2, 5, extendPacket3 0x2108⟩,
      ⟨2, 6, extendPacket3 0x601⟩,
      ⟨3, 5, extendPacket3 0x182⟩,
      ⟨4, 6, extendPacket3 0x601⟩,
      ⟨5, 6, extendPacket3 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x2c, extendPacket3 0x46, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x71, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x73, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xe9, extendPacket3 0x5, extendPacket3 0x4c80⟩], [
      ⟨0, 1, extendPacket3 0x601⟩,
      ⟨0, 2, extendPacket3 0x458a⟩,
      ⟨0, 4, extendPacket3 0x4408⟩,
      ⟨0, 5, extendPacket3 0x4408⟩,
      ⟨0, 6, extendPacket3 0x61c⟩,
      ⟨1, 2, extendPacket3 0x2980⟩,
      ⟨1, 5, extendPacket3 0x2802⟩,
      ⟨1, 6, extendPacket3 0x4214⟩,
      ⟨2, 4, extendPacket3 0x90a⟩,
      ⟨2, 5, extendPacket3 0x2108⟩,
      ⟨2, 6, extendPacket3 0xe89⟩,
      ⟨4, 6, extendPacket3 0x601⟩,
      ⟨5, 6, extendPacket3 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
