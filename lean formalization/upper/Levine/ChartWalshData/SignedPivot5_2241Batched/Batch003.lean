import Levine.ChartWalshData.SignedPivot5_2241Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2241 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2241 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2241 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0xd40192], 8, ![
    ⟨extendPacket1 0x1510151, extendPacket1 0xa410a41⟩,
    ⟨extendPacket1 0x19201a4, extendPacket1 0x1a420408⟩,
    ⟨extendPacket1 0x1c801c8, extendPacket1 0x2800280⟩,
    ⟨extendPacket1 0xb00192, extendPacket1 0x22441a42⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x500050⟩,
    ⟨extendPacket1 0x1a40180, extendPacket1 0x4087c20⟩,
    ⟨extendPacket1 0x12000b0, extendPacket1 0x5e602244⟩,
    ⟨extendPacket1 0x1c001c0, extendPacket1 0x7d007d00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x5a0151, extendPacket1 0x60001, extendPacket1 0x10c20a41⟩,
      ⟨extendPacket1 0xb00167, extendPacket1 0x8000b, extendPacket1 0x2244140a⟩,
      ⟨extendPacket1 0x290012, extendPacket1 0xd0028, extendPacket1 0x2854242⟩,
      ⟨extendPacket1 0x1670004, extendPacket1 0x230032, extendPacket1 0x140a7800⟩,
      ⟨extendPacket1 0x450045, extendPacket1 0x290043, extendPacket1 0x24092409⟩], [
      ⟨0, 1, extendPacket1 0x13f20057⟩,
      ⟨0, 2, extendPacket1 0x2a70000⟩,
      ⟨0, 3, extendPacket1 0x23d413f2⟩,
      ⟨0, 4, extendPacket1 0xba4⟩,
      ⟨0, 5, extendPacket1 0x772a80⟩,
      ⟨0, 6, extendPacket1 0x923⟩,
      ⟨1, 2, extendPacket1 0x13f20000⟩,
      ⟨1, 3, extendPacket1 0x57f⟩,
      ⟨1, 5, extendPacket1 0x140a4803⟩,
      ⟨1, 6, extendPacket1 0x528⟩,
      ⟨2, 3, extendPacket1 0x2a70000⟩,
      ⟨3, 4, extendPacket1 0x13a5⟩,
      ⟨3, 5, extendPacket1 0x245b5002⟩,
      ⟨4, 5, extendPacket1 0x6004⟩,
      ⟨5, 6, extendPacket1 0x2850⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x151004c, extendPacket1 0x10016, extendPacket1 0xa410618⟩,
      ⟨extendPacket1 0x90024, extendPacket1 0x1d0022, extendPacket1 0x8912828⟩,
      ⟨extendPacket1 0x1f0048, extendPacket1 0x2f0024, extendPacket1 0x4c86600⟩,
      ⟨extendPacket1 0x4c01a0, extendPacket1 0x340030, extendPacket1 0x6184830⟩], [
      ⟨0, 1, extendPacket1 0x2d002d0⟩,
      ⟨0, 2, extendPacket1 0x9230974⟩,
      ⟨0, 3, extendPacket1 0x9230000⟩,
      ⟨0, 4, extendPacket1 0xbf30ba4⟩,
      ⟨0, 5, extendPacket1 0x52802d0⟩,
      ⟨1, 2, extendPacket1 0x2d00528⟩,
      ⟨1, 4, extendPacket1 0x57f⟩,
      ⟨1, 5, extendPacket1 0x5282d2f⟩,
      ⟨2, 4, extendPacket1 0x2a70057⟩,
      ⟨2, 5, extendPacket1 0x2a76c0f⟩,
      ⟨3, 4, extendPacket1 0x2d00000⟩,
      ⟨3, 5, extendPacket1 0x5280000⟩,
      ⟨4, 5, extendPacket1 0x55f4177⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2241 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2241 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2241 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241
