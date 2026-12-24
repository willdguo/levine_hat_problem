import Levine.ChartWalshData.SignedPivot4_4152Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4152 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4152 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4152 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4152 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x310031003100810011001100110031, 0x5600560062005a0066007200620052], 6, ![
    ⟨extendPacket0 0x420042007400740022000400040074, extendPacket0 0x78667866660866086602787878786608⟩,
    ⟨extendPacket0 0x880088008800620088008800880088, extendPacket0 0x38803880388078023880388038803880⟩,
    ⟨extendPacket0 0xd100d100910020009100d1009100d1, extendPacket0 0xc410c411241006412410c4112410c41⟩,
    ⟨extendPacket0 0x340034004200700060002200220042, extendPacket0 0x7808780878661e701e64660266027866⟩,
    ⟨extendPacket0 0x700070007000480044006000600070, extendPacket0 0x1e701e701e70618066781e641e641e70⟩,
    ⟨extendPacket0 0x800080008000d10080008000800080, extendPacket0 0x4700470047000c414700470047004700⟩], [
    ⟨16, [
      ⟨extendPacket0 0x59005900190016005b000400040059, extendPacket0 0x6000600060003000f000100010006, extendPacket0 0x144114412a800a0a02852850304820c1⟩,
      ⟨extendPacket0 0x1b001b005b0004005d005900190004, extendPacket0 0x70007000e00090016000600060011, extendPacket0 0xc210c2112212828089120c120c12850⟩,
      ⟨extendPacket0 0xa100a1000400120006005d001d005d, extendPacket0 0x1400140011000a0019000700070017, extendPacket0 0x12211221282822220a14089110890891⟩,
      ⟨extendPacket0 0x60006001d0016005b000400040059, extendPacket0 0x19001900170003000f000100010006, extendPacket0 0xa140a14108900000000000000000000⟩,
      ⟨extendPacket0 0x5f005f00190016005b000400040059, extendPacket0 0x1f001f00060003000f000100010006, extendPacket0 0x550055000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x185418540b8b208a3b842092208a2593⟩,
      ⟨0, 2, extendPacket0 0x109c109c30190000334d3053284b0053⟩,
      ⟨0, 3, extendPacket0 0x61006123a1022c0061000000000000⟩,
      ⟨0, 4, extendPacket0 0x1e611e610000000023b1000000000000⟩,
      ⟨1, 2, extendPacket0 0x530053034a0000280e184c184c2d00⟩,
      ⟨1, 3, extendPacket0 0x307808270884000000000061⟩,
      ⟨1, 4, extendPacket0 0x320032388b000020920000000020b8⟩,
      ⟨2, 3, extendPacket0 0x1801180108c10000004d000000000000⟩,
      ⟨2, 4, extendPacket0 0x3100310006100000055000000000053⟩,
      ⟨3, 4, extendPacket0 0x3220322006100000055000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152
