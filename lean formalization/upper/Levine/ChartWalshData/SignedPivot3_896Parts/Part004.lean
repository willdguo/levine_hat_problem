import Levine.ChartWalshData.SignedPivot3_896Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 896 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_896


namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 896 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x61006100430061, 0x44004400250042], 5, ![
    ⟨extendPacket0 0x12001200710004, extendPacket0 0x667266724a017878⟩,
    ⟨extendPacket0 0x8000800080008, extendPacket0 0x7f807f807f807f80⟩,
    ⟨extendPacket0 0x10001000100010, extendPacket0 0x14001400140014⟩,
    ⟨extendPacket0 0x31003100240031, extendPacket0 0x560156017b385601⟩,
    ⟨extendPacket0 0x64006400520072, extendPacket0 0x673867387a727932⟩], [
    ⟨8, [
      ⟨extendPacket0 0x12001200070004, extendPacket0 0x1000100190001, extendPacket0 0x6600660009097800⟩,
      ⟨extendPacket0 0x8000800240021, extendPacket0 0x200020008000c, extendPacket0 0x1e001e0018185005⟩,
      ⟨extendPacket0 0x21002100550029, extendPacket0 0xc000c0009000e, extendPacket0 0x5005500511112805⟩,
      ⟨extendPacket0 0x29002900070004, extendPacket0 0xe000e00190001, extendPacket0 0x2805280500000000⟩], [
      ⟨0, 1, extendPacket0 0x3615361511023a14⟩,
      ⟨0, 2, extendPacket0 0x6001600100007800⟩,
      ⟨0, 3, extendPacket0 0x7080708001886280⟩,
      ⟨0, 4, extendPacket0 0x8950000⟩,
      ⟨1, 2, extendPacket0 0x181f181f0000001e⟩,
      ⟨1, 3, extendPacket0 0x1801180100001801⟩,
      ⟨3, 4, extendPacket0 0x1880000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x23002300610025, extendPacket0 0x900090005000d, extendPacket0 0x3300330a14002d⟩,
      ⟨extendPacket0 0x2b002b005d002d, extendPacket0 0xb000b000b000f, extendPacket0 0x3300330891002d⟩,
      ⟨extendPacket0 0x230023004d0025, extendPacket0 0x90009000f000d, extendPacket0 0x2850000⟩], [
      ⟨0, 1, extendPacket0 0x123e123e0a00123e⟩,
      ⟨0, 2, extendPacket0 0x88b0000⟩,
      ⟨0, 3, extendPacket0 0x328032800a001a80⟩,
      ⟨1, 2, extendPacket0 0x196001e⟩,
      ⟨1, 3, extendPacket0 0x2201220100001801⟩,
      ⟨2, 3, extendPacket0 0x1960000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_896


namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 896 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 896 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_896


namespace Levine.ChartWalshPrice.SignedPivot3_896

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 896 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_896
