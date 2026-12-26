import Levine.ChartWalshData.SignedPivot5_3085Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_3085

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3085 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3085 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3085

namespace Levine.ChartWalshPrice.SignedPivot5_3085

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3085

namespace Levine.ChartWalshPrice.SignedPivot5_3085

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3085 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3085

namespace Levine.ChartWalshPrice.SignedPivot5_3085

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3085 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 5 0

def packet0 : Section.Packet :=
  ⟨5, masks 9 5 [0x15e015e015e015e015e015e015e015e015e015e015e015e001e0018001600c10156003101c701a701a101a10093003701310051005101310051016301f30113, 0x980000000000590059004a009800c40000019e019e016800980098013400c400f5], 3, ![
    ⟨extendPacket0 0x10001000100010001000100010001000100010001000100010001000100020001000200060006000400020003000300060006000200020002000300030007, extendPacket0 0x5555555555555555555555555555555555555555555555555555555555556666555566661e1e1e1e78786666333333331e1e1e1e666666666666333333334b4b⟩,
    ⟨extendPacket0 0x600060006000600060006000600060006000600060006000600020008000401910008000b000b018a008901080005000a00da008400040004000800210011, extendPacket0 0x1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e66667f80787805657f804cb34cb349c23ed53ba42d2d19e60cf66c78787878787f8055115541⟩,
    ⟨extendPacket0 0xa000a000a000a000a000a000a000a000a000a000a000a000a00040012001801ab00110013001301c8010100fb00080013001901f800190019001400450023, extendPacket0 0x19e619e619e619e619e619e619e619e619e619e619e619e619e6787866727f941cd35541332733272ea0117159e77f8033272ac12ef02ac12ac1786c2c293377⟩], [
    ⟨16, [
      ⟨extendPacket0 0x60006000600060006000600060006000600060006000600060003001200180001000a000b000b000400020003000600150006000200060006001700460024, extendPacket0 0x20002000200020002000200020002000200020002000200020003000400040001000300020002000100010001000300050001000100030003000500050005, extendPacket0 0x1e001e001e001e001e001e001e001e001e001e001e001e001e00112266005500550009424c804c803030006622221e002409140a6060140a140a004b18182828⟩,
      ⟨extendPacket0 0xa000a000a000a000a000a000a000a000a000a000a000a000b00040013001a003a0013001500150042008900fb0008001f001f0084001f001f001f00640035, extendPacket0 0x40004000400040004000400040004000400040004000400050004000500050006000500050005000600020004000400070005000200070007000700060007, extendPacket0 0x1980198019801980198019801980198019801980198019804830303022221122112203032d002d00222208c408a21e002409140a6060140a140a004b18182828⟩,
      ⟨extendPacket0 0xb000b000b000b000b000b000b000b000b000b000b000b000c0005001a001c003b0019001800180046008b00f8000600150006000200060006001700460024, extendPacket0 0x50005000500050005000500050005000500050005000500060005000600060007000600060006000700030005000300050001000100030003000500050005, extendPacket0 0x4b004b004b004b004b004b004b004b004b004b004b004b004b0210c08a2052844220a4161806180121208a22a80000000000000000000000000000000000000⟩,
      ⟨extendPacket0 0xc000c000c000c000c000c000c000c000c000c000c000c000d0006001b001e0001000a000b000b000400020003000600150006000200060006001700460024, extendPacket0 0x60006000600060006000600060006000600060006000600070006000700070001000300020002000100010001000300050001000100030003000500050005, extendPacket0 0x330033003300330033003300330033003300330033003305280001e4c80410a0000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3592359235923592359235923592359235923592359235926ab241c668b01e2a55390a0a3c222c263816098f4d092a8036282a8062502a802a80286f34d9389f⟩,
      ⟨0, 2, extendPacket0 0x16a216a216a216a216a216a216a216a216a216a216a216a216a2756c16a2482956030053652261327a3504c925aa362858601ca841382c322c322a804d095481⟩,
      ⟨1, 2, extendPacket0 0x6a216a216a216a216a216a216a216a216a216a216a216a216a21557f1433422341190925798a6d9e4829446803113c227a110a0a4223362836282278298f602b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3085

namespace Levine.ChartWalshPrice.SignedPivot5_3085

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3085 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3085 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3085

namespace Levine.ChartWalshPrice.SignedPivot5_3085

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3085 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3085
