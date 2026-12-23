import Levine.ChartWalshData.SignedPivot4_2068Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068


namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2068 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068


namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2068 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xd3], 7, ![
    ⟨extendPacket0 0xd1, extendPacket0 0x4241⟩,
    ⟨extendPacket0 0x94, extendPacket0 0x6c68⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6880⟩,
    ⟨extendPacket0 0x82, extendPacket0 0x7262⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x24⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x1410⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket0 0x45, extendPacket0 0x3, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x5, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x16, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0xc, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0x40ee⟩,
      ⟨0, 2, extendPacket0 0x4388⟩,
      ⟨0, 3, extendPacket0 0x348⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0xbee⟩,
      ⟨2, 3, extendPacket0 0x8a6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x53, extendPacket0 0x9, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xad, extendPacket0 0x17, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0xa2, extendPacket0 0x18, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x6bc1⟩,
      ⟨0, 2, extendPacket0 0x4803⟩,
      ⟨0, 3, extendPacket0 0x40ee⟩,
      ⟨0, 4, extendPacket0 0x2e⟩,
      ⟨1, 3, extendPacket0 0x1afc⟩,
      ⟨1, 4, extendPacket0 0x282c⟩,
      ⟨2, 3, extendPacket0 0x19b4⟩,
      ⟨2, 4, extendPacket0 0x8a6⟩,
      ⟨3, 4, extendPacket0 0x2e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0x1f, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x21, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x22, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x27, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x4e7d⟩,
      ⟨0, 2, extendPacket0 0x4803⟩,
      ⟨0, 5, extendPacket0 0x518⟩,
      ⟨1, 2, extendPacket0 0x57d⟩,
      ⟨1, 3, extendPacket0 0xed8⟩,
      ⟨1, 4, extendPacket0 0xddb⟩,
      ⟨1, 5, extendPacket0 0xddb⟩,
      ⟨2, 3, extendPacket0 0x888⟩,
      ⟨2, 4, extendPacket0 0x888⟩,
      ⟨2, 5, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0x6, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x15, extendPacket0 0x8c4⟩,
      ⟨extendPacket0 0x36, extendPacket0 0x1a, extendPacket0 0xc0c⟩], [
      ⟨0, 1, extendPacket0 0x366⟩,
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 4, extendPacket0 0x2e⟩,
      ⟨1, 2, extendPacket0 0xdbe⟩,
      ⟨1, 3, extendPacket0 0xebd⟩,
      ⟨1, 4, extendPacket0 0xdbe⟩,
      ⟨2, 4, extendPacket0 0x8a6⟩,
      ⟨3, 4, extendPacket0 0x65⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068


namespace Levine.ChartWalshPrice.SignedPivot4_2068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2068 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2068 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2068
