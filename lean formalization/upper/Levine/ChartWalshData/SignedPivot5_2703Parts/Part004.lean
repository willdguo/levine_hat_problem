import Levine.ChartWalshData.SignedPivot5_2703Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2703 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2703 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2703 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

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

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0xd900d8], 8, ![
    ⟨extendPacket1 0x7200b1, extendPacket1 0x60227c01⟩,
    ⟨extendPacket1 0x240072, extendPacket1 0x78286022⟩,
    ⟨extendPacket1 0x1310024, extendPacket1 0x4017828⟩,
    ⟨extendPacket1 0x1900190, extendPacket1 0x78047804⟩,
    ⟨extendPacket1 0x1c001c0, extendPacket1 0x7e107e10⟩,
    ⟨extendPacket1 0x1e001e0, extendPacket1 0x7e407e40⟩,
    ⟨extendPacket1 0x880088, extendPacket1 0x56805680⟩,
    ⟨extendPacket1 0x1000100, extendPacket1 0x51005100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e40024, extendPacket1 0x120004, extendPacket1 0x6187800⟩,
      ⟨extendPacket1 0x13701e2, extendPacket1 0x1f000a, extendPacket1 0x1e1806⟩,
      ⟨extendPacket1 0x1c401c6, extendPacket1 0x22000e, extendPacket1 0x6606006⟩,
      ⟨extendPacket1 0x20024, extendPacket1 0x290004, extendPacket1 0x660000⟩], [
      ⟨0, 1, extendPacket1 0x2a7800⟩,
      ⟨0, 2, extendPacket1 0x2a3182⟩,
      ⟨0, 3, extendPacket1 0x28285002⟩,
      ⟨0, 4, extendPacket1 0x2ad20000⟩,
      ⟨0, 5, extendPacket1 0x2fa0000⟩,
      ⟨1, 2, extendPacket1 0x2a2802⟩,
      ⟨1, 3, extendPacket1 0x205e2828⟩,
      ⟨1, 4, extendPacket1 0x28020000⟩,
      ⟨1, 5, extendPacket1 0x8760000⟩,
      ⟨2, 3, extendPacket1 0x85c0877⟩,
      ⟨2, 4, extendPacket1 0x85c0000⟩,
      ⟨3, 4, extendPacket1 0x85c0000⟩,
      ⟨3, 5, extendPacket1 0x85c0000⟩,
      ⟨4, 5, extendPacket1 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x240022, extendPacket1 0x2001a, extendPacket1 0x78000606⟩,
      ⟨extendPacket1 0x1e20006, extendPacket1 0x9001e, extendPacket1 0x18060606⟩,
      ⟨extendPacket1 0x1c60022, extendPacket1 0xb001a, extendPacket1 0x60060000⟩], [
      ⟨0, 1, extendPacket1 0x31820000⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨0, 3, extendPacket1 0x49a82802⟩,
      ⟨1, 2, extendPacket1 0x2802⟩,
      ⟨1, 3, extendPacket1 0x39f42828⟩,
      ⟨2, 3, extendPacket1 0x877⟩,
      ⟨2, 4, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2201c4, extendPacket1 0x190024, extendPacket1 0x6060660⟩,
      ⟨extendPacket1 0x60002, extendPacket1 0x1b002a, extendPacket1 0x6060660⟩], [
      ⟨0, 1, extendPacket1 0x280249a8⟩,
      ⟨0, 2, extendPacket1 0x24a4⟩,
      ⟨0, 3, extendPacket1 0x28283182⟩,
      ⟨0, 6, extendPacket1 0x7800⟩,
      ⟨1, 2, extendPacket1 0x2075⟩,
      ⟨1, 3, extendPacket1 0x20742828⟩,
      ⟨1, 4, extendPacket1 0x6010601⟩,
      ⟨1, 5, extendPacket1 0x2d0⟩,
      ⟨1, 6, extendPacket1 0x6350⟩,
      ⟨2, 5, extendPacket1 0x2d0⟩,
      ⟨3, 4, extendPacket1 0x601⟩,
      ⟨3, 5, extendPacket1 0x2d0⟩,
      ⟨3, 6, extendPacket1 0x1b50⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703
