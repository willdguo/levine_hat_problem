import Levine.ChartWalshData.SignedPivot4_4342Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4342 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4342 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4342 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4342 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xb30074003600c3, 0x2c0028006a002c], 6, ![
    ⟨extendPacket0 0x1100d100390041, extendPacket0 0x554131012b815111⟩,
    ⟨extendPacket0 0x74008200a20024, extendPacket0 0x7d68066207227938⟩,
    ⟨extendPacket0 0x82008000800010, extendPacket0 0x662600460040014⟩,
    ⟨extendPacket0 0x400094005c00c0, extendPacket0 0x444186803a86440⟩,
    ⟨extendPacket0 0x90005000700042, extendPacket0 0x6010045005106222⟩,
    ⟨extendPacket0 0xe800e800c800e8, extendPacket0 0x1a801a801bc01a80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11008200220024, extendPacket0 0x1000200060002, extendPacket0 0x1441066066004830⟩,
      ⟨extendPacket0 0x820051001b0003, extendPacket0 0x4000500070011, extendPacket0 0x660500540a10033⟩,
      ⟨extendPacket0 0x510002005c0027, extendPacket0 0x9000600080013, extendPacket0 0x5005606002a84803⟩,
      ⟨extendPacket0 0x25000300150024, extendPacket0 0xb001300190002, extendPacket0 0x2424330024090000⟩,
      ⟨extendPacket0 0x12000100220024, extendPacket0 0x14001500060002, extendPacket0 0x6600050500000000⟩], [
      ⟨0, 1, extendPacket0 0x6424279423150895⟩,
      ⟨0, 2, extendPacket0 0x4110610062830000⟩,
      ⟨0, 3, extendPacket0 0x55d9000022ad0000⟩,
      ⟨0, 4, extendPacket0 0x44010892707407c⟩,
      ⟨1, 2, extendPacket0 0x2174644904380000⟩,
      ⟨1, 3, extendPacket0 0x217414c104f10000⟩,
      ⟨1, 4, extendPacket0 0x606406e0072808a2⟩,
      ⟨2, 3, extendPacket0 0x10a300000000⟩,
      ⟨2, 4, extendPacket0 0x2a8200500000000⟩,
      ⟨3, 4, extendPacket0 0x462002a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342
