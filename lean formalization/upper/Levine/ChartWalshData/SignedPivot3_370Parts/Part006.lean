import Levine.ChartWalshData.SignedPivot3_370Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x22], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x44, extendPacket3 0x7d58⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x22, extendPacket3 0x6602⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x520⟩], [
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x9, extendPacket3 0x1414⟩,
      ⟨extendPacket3 0x45, extendPacket3 0xb, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x780⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x26, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x27, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x113c⟩,
      ⟨0, 2, extendPacket3 0x146b⟩,
      ⟨0, 3, extendPacket3 0x1169⟩,
      ⟨0, 4, extendPacket3 0x780⟩,
      ⟨0, 5, extendPacket3 0x158b⟩,
      ⟨1, 2, extendPacket3 0x2857⟩,
      ⟨1, 3, extendPacket3 0x2857⟩,
      ⟨1, 5, extendPacket3 0x894⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 5, extendPacket3 0xa0a⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x6, extendPacket3 0x2d0⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x23, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x1169⟩,
      ⟨0, 2, extendPacket3 0xf08⟩,
      ⟨0, 4, extendPacket3 0x780⟩,
      ⟨0, 5, extendPacket3 0x158b⟩,
      ⟨1, 2, extendPacket3 0x2d7⟩,
      ⟨1, 5, extendPacket3 0x894⟩,
      ⟨2, 5, extendPacket3 0xa0a⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x9, extendPacket3 0xd, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x10, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x14, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x2a, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x2b, extendPacket3 0x528⟩], [
      ⟨0, 1, extendPacket3 0x758a⟩,
      ⟨0, 2, extendPacket3 0x1fc8⟩,
      ⟨0, 3, extendPacket3 0x5500⟩,
      ⟨0, 4, extendPacket3 0x5500⟩,
      ⟨0, 5, extendPacket3 0x51e2⟩,
      ⟨1, 2, extendPacket3 0x2241⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x2a80⟩,
      ⟨1, 5, extendPacket3 0x8c1⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0x780⟩,
      ⟨2, 5, extendPacket3 0xa0a⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1c, extendPacket3 0x2e, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x2f, extendPacket3 0x2a8⟩], [
      ⟨0, 1, extendPacket3 0x888⟩,
      ⟨0, 2, extendPacket3 0x888⟩,
      ⟨0, 4, extendPacket3 0x780⟩,
      ⟨0, 5, extendPacket3 0x4e2⟩,
      ⟨1, 5, extendPacket3 0x8c1⟩,
      ⟨2, 5, extendPacket3 0xa0a⟩,
      ⟨4, 5, extendPacket3 0x780⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x44, extendPacket3 0x2, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x4d, extendPacket3 0xf, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0x33, extendPacket3 0x11, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x66, extendPacket3 0x12, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x388b⟩,
      ⟨0, 2, extendPacket3 0x4e63⟩,
      ⟨0, 3, extendPacket3 0x416b⟩,
      ⟨0, 4, extendPacket3 0x146b⟩,
      ⟨1, 2, extendPacket3 0x49⟩,
      ⟨1, 3, extendPacket3 0x49⟩,
      ⟨1, 4, extendPacket3 0x284b⟩,
      ⟨2, 3, extendPacket3 0x32b⟩,
      ⟨2, 4, extendPacket3 0x629⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 370 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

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

end Levine.ChartWalshPrice.SignedPivot3_370
