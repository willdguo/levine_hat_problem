import Levine.ChartWalshData.SignedPivot5_2703Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2703 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2703 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2703 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2703 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x19200d2019201420012019201c20012, 0xac012d00bd00bd00d900fd00d900c9], 7, ![
    ⟨extendPacket0 0xb100b100b100b1002400b100240024, extendPacket0 0x7c017c017c017c0178287c0178287828⟩,
    ⟨extendPacket0 0x2400240024002400a10024003100a1, extendPacket0 0x78287828782878287c05782855017c05⟩,
    ⟨extendPacket0 0x1f201f200720090007201f2019001f2, extendPacket0 0x18221822602229046022182278041822⟩,
    ⟨extendPacket0 0x4000c00040014001c001c000c001c0, extendPacket0 0x6102f10061057107e107e102f107e10⟩,
    ⟨extendPacket0 0x1e0009001e0007201e00060007201e0, extendPacket0 0x7e4029047e4060227e40064060227e40⟩,
    ⟨extendPacket0 0x11001e0009000880088009000e00088, extendPacket0 0x51047e4029045680568029042f405680⟩,
    ⟨extendPacket0 0x1880108018801e00100018801880100, extendPacket0 0x7802e8007807e405100078007805100⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2400240024002401e401e400240024, extendPacket0 0x20002000200020009000a00010001, extendPacket0 0x50282828282828280618061878002828⟩,
      ⟨extendPacket0 0x1c40132001600050137001601e20016, extendPacket0 0x12000c000e0007000f000e0014000d, extendPacket0 0x660222206180909001e1e0018060a0a⟩,
      ⟨extendPacket0 0x1201a701c4013201c4013501c60012, extendPacket0 0x14000f001200180011001b00150014, extendPacket0 0x66000303066022220660181860062222⟩,
      ⟨extendPacket0 0x1a0000501a001a7013301e400240024, extendPacket0 0x1800130018001b0016000a00010001, extendPacket0 0x28500909285003030066000000000000⟩,
      ⟨extendPacket0 0x13500240024002401e401e400240024, extendPacket0 0x1b0002000200020009000a00010001, extendPacket0 0x18180000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5c9828282802249e04fe0cce00000ca0⟩,
      ⟨0, 2, extendPacket0 0x600404fb0c9c1d51002a18045874002a⟩,
      ⟨0, 3, extendPacket0 0x32d63b8d264e238b0ca202d00000062b⟩,
      ⟨0, 4, extendPacket0 0x500209cb249e204f0873180450022802⟩,
      ⟨0, 5, extendPacket0 0x19800000198000000000198000000000⟩,
      ⟨0, 6, extendPacket0 0x3540000035400000000035400000000⟩,
      ⟨1, 2, extendPacket0 0x20f7084d10d90000000000002828⟩,
      ⟨1, 3, extendPacket0 0xa9b13a50a9d0e66085c060100000c8a⟩,
      ⟨1, 4, extendPacket0 0x2fa09cb08670867085c081f00000c8a⟩,
      ⟨1, 5, extendPacket0 0x19800000198000000000198000000000⟩,
      ⟨1, 6, extendPacket0 0x3540000035400000000035400000000⟩,
      ⟨2, 3, extendPacket0 0x60105c502d00d8802fa06010000002a⟩,
      ⟨2, 4, extendPacket0 0x95902fa00002828002a⟩,
      ⟨3, 4, extendPacket0 0x84b09cb02d000000601081f00000601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703
