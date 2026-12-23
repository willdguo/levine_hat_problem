import Levine.ChartWalshData.SignedPivot4_153Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_153

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_153


namespace Levine.ChartWalshPrice.SignedPivot4_153

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 153 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_153


namespace Levine.ChartWalshPrice.SignedPivot4_153

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 153 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x740074007400420041003300410071, 0x4a004a004a00b900f8004400720042], 6, ![
    ⟨extendPacket0 0x310031003100a40092001100040004, extendPacket0 0x55415541554112680c62555178787878⟩,
    ⟨extendPacket0 0xd200d200d200b100a4008800880088, extendPacket0 0xd220d220d223f411268158015801580⟩,
    ⟨extendPacket0 0xd800d800d800900090009200920011, extendPacket0 0x14c414c414c46a046a040c620c625551⟩,
    ⟨extendPacket0 0x240024002400a000a0003000300030, extendPacket0 0x7868786878686a106a10001400140014⟩,
    ⟨extendPacket0 0xe800e800e800d200f10044005100d2, extendPacket0 0x14d014d014d00d223e01793854110d22⟩,
    ⟨extendPacket0 0x800080008000880088008000800080, extendPacket0 0x6a006a006a00158015806a006a006a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3100310031001500360011001a005a, extendPacket0 0x10001000100030003000100060012, extendPacket0 0x41414141414121210a0a144108a208a2⟩,
      ⟨extendPacket0 0xa000a000a00210002001a004b004b, extendPacket0 0x60006000600060005000600160016, extendPacket0 0x942094209420505222210c208a208a2⟩,
      ⟨extendPacket0 0x3b003b003b00420034000b001a005a, extendPacket0 0x70007000700140006000700060012, extendPacket0 0x48034803480324242828048300000000⟩], [
      ⟨0, 1, extendPacket0 0x4d174d174d172015002a108914171117⟩,
      ⟨0, 2, extendPacket0 0x46434643464300632802114300001b00⟩,
      ⟨0, 4, extendPacket0 0x3b4000000001e000000⟩,
      ⟨1, 2, extendPacket0 0x5490549054921df2208054900001094⟩,
      ⟨1, 4, extendPacket0 0x24bc0000000010940000⟩,
      ⟨2, 4, extendPacket0 0x21d00000000002a002a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_153


namespace Levine.ChartWalshPrice.SignedPivot4_153

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 153 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 153 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_153
