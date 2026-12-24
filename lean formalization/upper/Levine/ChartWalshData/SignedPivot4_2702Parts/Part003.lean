import Levine.ChartWalshData.SignedPivot4_2702Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702


namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2702 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702


namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2702 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x6c], 7, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x4001⟩,
    ⟨extendPacket0 0xaa, extendPacket0 0xa82⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x6b08⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6a84⟩,
    ⟨extendPacket0 0xd8, extendPacket0 0x6a90⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1320⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1540⟩], [
    ⟨16, [
      ⟨extendPacket0 0x27, extendPacket0 0xf, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x6c, extendPacket0 0x14, extendPacket0 0x198⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1e, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x22, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0xfc, extendPacket0 0x2c, extendPacket0 0x120c⟩], [
      ⟨0, 1, extendPacket0 0x81e⟩,
      ⟨0, 2, extendPacket0 0x23e⟩,
      ⟨1, 2, extendPacket0 0x2b54⟩,
      ⟨1, 3, extendPacket0 0x2894⟩,
      ⟨1, 4, extendPacket0 0x23e⟩,
      ⟨1, 5, extendPacket0 0x1a40⟩,
      ⟨2, 3, extendPacket0 0x168⟩,
      ⟨2, 4, extendPacket0 0x3c0⟩,
      ⟨2, 5, extendPacket0 0x1108⟩,
      ⟨3, 4, extendPacket0 0x96⟩,
      ⟨3, 5, extendPacket0 0x119e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x11, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x17, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0xff, extendPacket0 0x1f, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x24, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x2d, extendPacket0 0x10a4⟩], [
      ⟨0, 1, extendPacket0 0x401d⟩,
      ⟨0, 2, extendPacket0 0x401d⟩,
      ⟨0, 5, extendPacket0 0x1060⟩,
      ⟨1, 2, extendPacket0 0x2a3c⟩,
      ⟨1, 3, extendPacket0 0x23e⟩,
      ⟨1, 4, extendPacket0 0x201c⟩,
      ⟨2, 3, extendPacket0 0x2a8⟩,
      ⟨2, 4, extendPacket0 0x401d⟩,
      ⟨2, 5, extendPacket0 0x401d⟩,
      ⟨3, 4, extendPacket0 0x96⟩,
      ⟨3, 5, extendPacket0 0x10f6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0x6, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x9, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x62, extendPacket0 0xa, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x2b, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x4223⟩,
      ⟨0, 2, extendPacket0 0x356⟩,
      ⟨0, 3, extendPacket0 0x96⟩,
      ⟨0, 5, extendPacket0 0x401d⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x22b4⟩,
      ⟨1, 5, extendPacket0 0x81e⟩,
      ⟨2, 3, extendPacket0 0x63c1⟩,
      ⟨2, 5, extendPacket0 0x4b55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702


namespace Levine.ChartWalshPrice.SignedPivot4_2702

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2702 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2702 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2702
