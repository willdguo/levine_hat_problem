import Levine.ChartWalshData.SignedPivot4_5591Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5591 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5591 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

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

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xc40056007400c6, 0x8a0018003a0088], 6, ![
    ⟨extendPacket1 0x1100d900d90011, extendPacket1 0x554130c130c15541⟩,
    ⟨extendPacket1 0xe2006200620062, extendPacket1 0x7d02690269026902⟩,
    ⟨extendPacket1 0x20002000680020, extendPacket1 0x164016470e40164⟩,
    ⟨extendPacket1 0x3000bc00300030, extendPacket1 0x170128801700170⟩,
    ⟨extendPacket1 0x74007800f40074, extendPacket1 0x770870f063087708⟩,
    ⟨extendPacket1 0xc80080008000c8, extendPacket1 0x6580140014006580⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1100d9000a0073, extendPacket1 0x1000100060003, extendPacket1 0x144120c119803003⟩,
      ⟨extendPacket1 0xe2000700e90074, extendPacket1 0x2000b00090010, extendPacket1 0x2d00480311113300⟩,
      ⟨extendPacket1 0x740078008b0007, extendPacket1 0x100010000b0013, extendPacket1 0x3300606008910303⟩,
      ⟨extendPacket1 0x96001a000a0073, extendPacket1 0x12001200060003, extendPacket1 0xa0a08a200000000⟩,
      ⟨extendPacket1 0x8700d9000a0073, extendPacket1 0x13000100060003, extendPacket1 0x4b000000000000⟩], [
      ⟨0, 1, extendPacket1 0x25cb68cf1d1d311c⟩,
      ⟨0, 2, extendPacket1 0x14800000⟩,
      ⟨0, 3, extendPacket1 0x201314800000⟩,
      ⟨0, 4, extendPacket1 0x314b00cc00001201⟩,
      ⟨1, 2, extendPacket1 0x6109180000⟩,
      ⟨1, 3, extendPacket1 0x680309180000⟩,
      ⟨1, 4, extendPacket1 0x2a80680300002282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591
