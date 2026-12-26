import Levine.ChartWalshData.SignedPivot5_2237Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2237 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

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

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0x92012201220122, 0x1dd007c], 3, ![
    ⟨extendPacket1 0x1000100050001, extendPacket1 0x555555552d2d5555⟩,
    ⟨extendPacket1 0x10500d80009000c, extendPacket1 0x6d0d5cb42ad507f8⟩,
    ⟨extendPacket1 0xf9001500110014, extendPacket1 0x9b12d295551787c⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1000100180014, extendPacket1 0x1000100060004, extendPacket1 0x1414505052807800⟩,
      ⟨extendPacket1 0x1050014001d0018, extendPacket1 0x2000500070006, extendPacket1 0xc0c505052807800⟩,
      ⟨extendPacket1 0x104000100180014, extendPacket1 0x3000100060004, extendPacket1 0x1818000000000000⟩], [
      ⟨0, 1, extendPacket1 0x168d0c0b46917034⟩,
      ⟨0, 2, extendPacket1 0xa0f5c405a130332⟩,
      ⟨1, 2, extendPacket1 0x5706530c0b2915⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2237 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2237 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2237 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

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

end Levine.ChartWalshPrice.SignedPivot5_2237
