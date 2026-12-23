import Levine.ChartWalshData.SignedPivot4_4722Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4722 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4722 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4722 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4722 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x190012], 7, ![
    ⟨extendPacket0 0x6200e1, extendPacket0 0x71220411⟩,
    ⟨extendPacket0 0x7c0024, extendPacket0 0x10a87938⟩,
    ⟨extendPacket0 0x310088, extendPacket0 0x54013980⟩,
    ⟨extendPacket0 0xc000b2, extendPacket0 0x50042132⟩,
    ⟨extendPacket0 0x200020, extendPacket0 0x1400140⟩,
    ⟨extendPacket0 0x5800c0, extendPacket0 0x69905004⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x46004600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e0024, extendPacket0 0x30002, extendPacket0 0x61801818⟩,
      ⟨extendPacket0 0x2f0088, extendPacket0 0x70004, extendPacket0 0x30031980⟩,
      ⟨extendPacket0 0xbc00b2, extendPacket0 0xa0008, extendPacket0 0x408c2112⟩,
      ⟨extendPacket0 0x11001e, extendPacket0 0x14000e, extendPacket0 0x4141208a⟩,
      ⟨extendPacket0 0x820024, extendPacket0 0x190002, extendPacket0 0x660000⟩,
      ⟨extendPacket0 0x240024, extendPacket0 0x220002, extendPacket0 0x50280000⟩], [
      ⟨0, 1, extendPacket0 0x11770000⟩,
      ⟨0, 2, extendPacket0 0x622f0000⟩,
      ⟨0, 3, extendPacket0 0x436f0000⟩,
      ⟨0, 4, extendPacket0 0x436f0000⟩,
      ⟨0, 5, extendPacket0 0x52800000⟩,
      ⟨1, 2, extendPacket0 0x1025388e⟩,
      ⟨1, 3, extendPacket0 0x428f001b⟩,
      ⟨1, 5, extendPacket0 0x2a0000⟩,
      ⟨2, 3, extendPacket0 0x1ca⟩,
      ⟨2, 4, extendPacket0 0x115d0000⟩,
      ⟨3, 4, extendPacket0 0x115d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe00004, extendPacket0 0x180012, extendPacket0 0x11445028⟩,
      ⟨extendPacket0 0xd10021, extendPacket0 0x1c0021, extendPacket0 0x5055005⟩,
      ⟨extendPacket0 0x150005, extendPacket0 0x260023, extendPacket0 0x528002d⟩,
      ⟨extendPacket0 0x1a0004, extendPacket0 0x310012, extendPacket0 0x11220000⟩,
      ⟨extendPacket0 0x40004, extendPacket0 0x320012, extendPacket0 0x780000⟩,
      ⟨extendPacket0 0x2b0004, extendPacket0 0x350012, extendPacket0 0x330000⟩], [
      ⟨0, 1, extendPacket0 0x4345529b⟩,
      ⟨0, 2, extendPacket0 0x62b0000⟩,
      ⟨0, 3, extendPacket0 0x53600630⟩,
      ⟨0, 4, extendPacket0 0x10250000⟩,
      ⟨0, 5, extendPacket0 0x115d0000⟩,
      ⟨0, 6, extendPacket0 0x54190000⟩,
      ⟨1, 2, extendPacket0 0x16bc5351⟩,
      ⟨1, 3, extendPacket0 0x52324b55⟩,
      ⟨1, 4, extendPacket0 0x1ca52aa⟩,
      ⟨1, 5, extendPacket0 0x15243ec⟩,
      ⟨2, 3, extendPacket0 0x100f0959⟩,
      ⟨2, 4, extendPacket0 0x160e0000⟩,
      ⟨2, 5, extendPacket0 0x699534a⟩,
      ⟨3, 4, extendPacket0 0x1520000⟩,
      ⟨3, 6, extendPacket0 0x5419440d⟩,
      ⟨4, 5, extendPacket0 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf001a, extendPacket0 0x17001c, extendPacket0 0x48308a2⟩,
      ⟨extendPacket0 0xb001b, extendPacket0 0x25002d, extendPacket0 0x4830483⟩,
      ⟨extendPacket0 0xf0025, extendPacket0 0x170033, extendPacket0 0xc21⟩], [
      ⟨0, 1, extendPacket0 0x1520f43⟩,
      ⟨0, 2, extendPacket0 0x7cb⟩,
      ⟨0, 3, extendPacket0 0x62b⟩,
      ⟨0, 4, extendPacket0 0x2a0601⟩,
      ⟨0, 5, extendPacket0 0x2a0000⟩,
      ⟨1, 2, extendPacket0 0x6010973⟩,
      ⟨1, 3, extendPacket0 0x1e0⟩,
      ⟨1, 4, extendPacket0 0xb20893⟩,
      ⟨1, 5, extendPacket0 0x1e00973⟩,
      ⟨2, 3, extendPacket0 0x959⟩,
      ⟨2, 4, extendPacket0 0x6010888⟩,
      ⟨2, 5, extendPacket0 0x60101ca⟩,
      ⟨3, 4, extendPacket0 0x1b⟩,
      ⟨3, 5, extendPacket0 0x1b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722
