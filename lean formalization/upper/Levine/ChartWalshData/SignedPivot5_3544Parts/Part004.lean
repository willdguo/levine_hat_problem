import Levine.ChartWalshData.SignedPivot5_3544Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3544 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3544 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3544 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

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

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0x1ea003700ab01d8], 8, ![
    ⟨extendPacket1 0x1f1015100b901f1, extendPacket1 0x2601044108812601⟩,
    ⟨extendPacket1 0xfc01a201b401a2, extendPacket1 0x248814020a081402⟩,
    ⟨extendPacket1 0x1a2014800ea00fc, extendPacket1 0x14022e803a822488⟩,
    ⟨extendPacket1 0x1c8008001c801c8, extendPacket1 0xc8422040c840c84⟩,
    ⟨extendPacket1 0x1d8003001d80090, extendPacket1 0xc9000500c902210⟩,
    ⟨extendPacket1 0x180011400c80180, extendPacket1 0x722028485ca07220⟩,
    ⟨extendPacket1 0xa0018000a001e8, extendPacket1 0x2240722022400cc0⟩,
    ⟨extendPacket1 0x140014001400140, extendPacket1 0x5100510051005100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x53001900530053, extendPacket1 0x5000500050003, extendPacket1 0x300320c130033003⟩,
      ⟨extendPacket1 0x390045002f003f, extendPacket1 0x90021000f0017, extendPacket1 0x2805240930033003⟩,
      ⟨extendPacket1 0x29005c00530053, extendPacket1 0x11002400050003, extendPacket1 0x89104c800000000⟩,
      ⟨extendPacket1 0x1b2001900530053, extendPacket1 0x1c000500050003, extendPacket1 0x1414000000000000⟩,
      ⟨extendPacket1 0x1b001900530053, extendPacket1 0x2d000500050003, extendPacket1 0x483000000000000⟩], [
      ⟨0, 1, extendPacket1 0xa750000⟩,
      ⟨0, 2, extendPacket1 0x3554048313680231⟩,
      ⟨0, 3, extendPacket1 0x247600000c0b0000⟩,
      ⟨0, 4, extendPacket1 0x41f00000000044f⟩,
      ⟨0, 5, extendPacket1 0x41f005915160000⟩,
      ⟨1, 2, extendPacket1 0x31d71122⟩,
      ⟨1, 3, extendPacket1 0x48300000ac20000⟩,
      ⟨1, 4, extendPacket1 0x483000000001122⟩,
      ⟨1, 5, extendPacket1 0x483000000000000⟩,
      ⟨2, 3, extendPacket1 0x11be0000332a0000⟩,
      ⟨2, 4, extendPacket1 0x153d000000002647⟩,
      ⟨2, 5, extendPacket1 0x41f20ac00000000⟩,
      ⟨3, 4, extendPacket1 0x814000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544
