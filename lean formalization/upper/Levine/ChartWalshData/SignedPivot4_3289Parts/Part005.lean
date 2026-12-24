import Levine.ChartWalshData.SignedPivot4_3289Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3289 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3289


namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3289 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xd2, 0xf9], 6, ![
    ⟨extendPacket0 0x7c, extendPacket0 0x188⟩,
    ⟨extendPacket0 0xb1, extendPacket0 0x5f01⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x28, extendPacket0 0x7fe0⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x610⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x73c4⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0x5, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x87, extendPacket0 0xf, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x2b, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x32, extendPacket0 0x55⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x3a, extendPacket0 0x1111⟩], [
      ⟨0, 1, extendPacket0 0x12bc⟩,
      ⟨0, 3, extendPacket0 0x318⟩,
      ⟨0, 5, extendPacket0 0x64⟩,
      ⟨1, 2, extendPacket0 0x210b⟩,
      ⟨1, 3, extendPacket0 0x22db⟩,
      ⟨1, 4, extendPacket0 0x1108⟩,
      ⟨1, 5, extendPacket0 0x435b⟩,
      ⟨2, 3, extendPacket0 0x4043⟩,
      ⟨3, 4, extendPacket0 0x251⟩,
      ⟨3, 5, extendPacket0 0x455⟩,
      ⟨4, 5, extendPacket0 0x604⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x83, extendPacket0 0x16, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x1c, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x23, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x8a, extendPacket0 0x24, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x4a33⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x3d0⟩,
      ⟨0, 4, extendPacket0 0x181⟩,
      ⟨0, 5, extendPacket0 0x1e5⟩,
      ⟨1, 2, extendPacket0 0x2807⟩,
      ⟨1, 3, extendPacket0 0x3846⟩,
      ⟨1, 4, extendPacket0 0x821⟩,
      ⟨1, 5, extendPacket0 0x845⟩,
      ⟨2, 4, extendPacket0 0x2026⟩,
      ⟨2, 5, extendPacket0 0x2026⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28, extendPacket0 0x8, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x11, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x19, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x1bb0⟩,
      ⟨0, 3, extendPacket0 0x299⟩,
      ⟨0, 4, extendPacket0 0x181⟩,
      ⟨1, 3, extendPacket0 0x3d0⟩,
      ⟨1, 4, extendPacket0 0x1804⟩,
      ⟨1, 5, extendPacket0 0x660⟩,
      ⟨3, 4, extendPacket0 0x251⟩,
      ⟨4, 5, extendPacket0 0x660⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3289


namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3289 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3289


namespace Levine.ChartWalshPrice.SignedPivot4_3289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3289 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3289
