import Levine.ChartWalshData.SignedPivot3_96Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 96 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 96 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x42004200420011, 0x1c001c00180042], 5, ![
    ⟨extendPacket0 0x39003900390024, extendPacket0 0x2a812a812a817828⟩,
    ⟨extendPacket0 0x2c002c00240008, extendPacket0 0x7a807a878287f80⟩,
    ⟨extendPacket0 0x18001800180031, extendPacket0 0x7f847f847f845501⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x50005000500050⟩,
    ⟨extendPacket0 0x7a007a007a0062, extendPacket0 0x4a204a204a27b26⟩], [
    ⟨16, [
      ⟨extendPacket0 0x150015001d0008, extendPacket0 0x3000300030002, extendPacket0 0x909090910891980⟩,
      ⟨extendPacket0 0x18001800180015, extendPacket0 0x4000400040005, extendPacket0 0x1980198019800909⟩,
      ⟨extendPacket0 0xd000d0005001d, extendPacket0 0x7000700070007, extendPacket0 0x1089108909091089⟩], [
      ⟨0, 1, extendPacket0 0x98609861886088a⟩,
      ⟨0, 2, extendPacket0 0x1801180101831982⟩,
      ⟨1, 2, extendPacket0 0x1108110811080183⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 96 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 96 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96
