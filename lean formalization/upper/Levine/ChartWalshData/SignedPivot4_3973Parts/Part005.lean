import Levine.ChartWalshData.SignedPivot4_3973Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3973 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3973 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3973 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3973 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xc100f1, 0x140024, 0x280018], 5, ![
    ⟨extendPacket0 0x2a00c2, extendPacket0 0x19822062⟩,
    ⟨extendPacket0 0xc00019, extendPacket0 0x46042ac1⟩,
    ⟨extendPacket0 0x3c003c, extendPacket0 0x7880788⟩,
    ⟨extendPacket0 0x8100c0, extendPacket0 0x14514604⟩,
    ⟨extendPacket0 0xe80098, extendPacket0 0x39e03e90⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a0019, extendPacket0 0x10002, extendPacket0 0x198020c1⟩,
      ⟨extendPacket0 0xfc0002, extendPacket0 0x60009, extendPacket0 0x408c2442⟩,
      ⟨extendPacket0 0x81001b, extendPacket0 0x8000b, extendPacket0 0x14410483⟩,
      ⟨extendPacket0 0x7d0019, extendPacket0 0xe0002, extendPacket0 0x5050000⟩,
      ⟨extendPacket0 0x20019, extendPacket0 0x130002, extendPacket0 0x60600000⟩,
      ⟨extendPacket0 0x140019, extendPacket0 0x160002, extendPacket0 0x28280000⟩], [
      ⟨0, 1, extendPacket0 0x4b000043⟩,
      ⟨0, 2, extendPacket0 0xb040000⟩,
      ⟨0, 3, extendPacket0 0x11682050⟩,
      ⟨0, 4, extendPacket0 0x28a820c9⟩,
      ⟨1, 2, extendPacket0 0x44a30000⟩,
      ⟨1, 3, extendPacket0 0x26d0099⟩,
      ⟨1, 4, extendPacket0 0x4409244c⟩,
      ⟨2, 3, extendPacket0 0x2c70000⟩,
      ⟨2, 4, extendPacket0 0x20eb0000⟩,
      ⟨3, 4, extendPacket0 0x4c60000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
