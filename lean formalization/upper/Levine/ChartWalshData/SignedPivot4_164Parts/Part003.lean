import Levine.ChartWalshData.SignedPivot4_164Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 164 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 164 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x41004100410041004100f100410041, 0xfc00fc00fc00fc00bc00bc00f400f2], 6, ![
    ⟨extendPacket0 0x920092009200920092005a009200a4, extendPacket0 0x60426042604260426042188260427e48⟩,
    ⟨extendPacket0 0xac00ac00ac00ac00ac006400080008, extendPacket0 0x1c801c801c801c801c879087f807f80⟩,
    ⟨extendPacket0 0x180018001800180018007100900012, extendPacket0 0x7f847f847f847f847f84542106246662⟩,
    ⟨extendPacket0 0x280028002800280028009000240090, extendPacket0 0x7f907f907f907f907f90062478680624⟩,
    ⟨extendPacket0 0xf100f100f100f100f900a000f100f1, extendPacket0 0x52015201520152012d81063052015201⟩,
    ⟨extendPacket0 0x88008800880088008800c800a000a0, extendPacket0 0x79a079a079a079a079a078c006300630⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3e003e003e003e003e000e00080012, extendPacket0 0x30003000300030003001b00020004, extendPacket0 0x208a208a208a208a208a001e66006060⟩,
      ⟨extendPacket0 0x180018001800180018001b00020034, extendPacket0 0x40004000400040004001d00050009, extendPacket0 0x34803480348034803480003306606060⟩,
      ⟨extendPacket0 0x260026002600260026002500240012, extendPacket0 0x70007000700070007001e00080004, extendPacket0 0x6060606060606060606002d60600000⟩,
      ⟨extendPacket0 0x160016001600160016000e00080012, extendPacket0 0xb000b000b000b000b001b00020004, extendPacket0 0x12121212121212121212000000000000⟩,
      ⟨extendPacket0 0xe000e000e000e000e000e00080012, extendPacket0 0xf000f000f000f000f001b00020004, extendPacket0 0x1e001e001e001e001e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x104b44550000⟩,
      ⟨0, 2, extendPacket0 0x34e134e134e134e134e1104b02a962d4⟩,
      ⟨0, 3, extendPacket0 0x3540c162e2⟩,
      ⟨1, 2, extendPacket0 0x36483648364836483648104b06010000⟩,
      ⟨1, 3, extendPacket0 0x2a902a902a902a902a9000022550000⟩,
      ⟨1, 4, extendPacket0 0x3500000000⟩,
      ⟨2, 3, extendPacket0 0x129c129c129c129c129d021402e302a9⟩,
      ⟨2, 4, extendPacket0 0x21400000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 164 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 164 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164
