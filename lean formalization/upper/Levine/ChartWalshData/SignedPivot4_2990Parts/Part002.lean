import Levine.ChartWalshData.SignedPivot4_2990Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990


namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2990 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990


namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2990 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x3c], 7, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x6a, extendPacket0 0x1a82⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x488⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x304⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x520⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7c90⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x7ac0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xa, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x15, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x17, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x1053⟩,
      ⟨0, 2, extendPacket0 0xda⟩,
      ⟨0, 3, extendPacket0 0x362⟩,
      ⟨1, 2, extendPacket0 0x1a9d⟩,
      ⟨1, 3, extendPacket0 0x1801⟩,
      ⟨1, 4, extendPacket0 0x1053⟩,
      ⟨2, 3, extendPacket0 0x780⟩,
      ⟨2, 4, extendPacket0 0xda⟩,
      ⟨3, 4, extendPacket0 0x75a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x24, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x28, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x2e, extendPacket0 0x198⟩], [
      ⟨1, 2, extendPacket0 0x1a9d⟩,
      ⟨1, 3, extendPacket0 0x1801⟩,
      ⟨1, 4, extendPacket0 0x51c⟩,
      ⟨1, 5, extendPacket0 0x438⟩,
      ⟨2, 3, extendPacket0 0x3b8⟩,
      ⟨3, 5, extendPacket0 0xda⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b, extendPacket0 0x1b, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1d, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x4051⟩,
      ⟨0, 2, extendPacket0 0x4051⟩,
      ⟨1, 2, extendPacket0 0x6a4⟩,
      ⟨1, 4, extendPacket0 0x438⟩,
      ⟨2, 3, extendPacket0 0x362⟩,
      ⟨2, 4, extendPacket0 0x124⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990


namespace Levine.ChartWalshPrice.SignedPivot4_2990

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2990 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2990 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2990
