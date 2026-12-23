import Levine.ChartWalshData.SignedPivot4_3168Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3168 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3168 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x310053], 7, ![
    ⟨extendPacket0 0x820011, extendPacket0 0x45625541⟩,
    ⟨extendPacket0 0x740074, extendPacket0 0x7d087d08⟩,
    ⟨extendPacket0 0xc80008, extendPacket0 0x59807f80⟩,
    ⟨extendPacket0 0x110062, extendPacket0 0x55416302⟩,
    ⟨extendPacket0 0x400020, extendPacket0 0x5040060⟩,
    ⟨extendPacket0 0x700050, extendPacket0 0x5700510⟩,
    ⟨extendPacket0 0xc00080, extendPacket0 0x26002304⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc80011, extendPacket0 0x40001, extendPacket0 0x19804141⟩,
      ⟨extendPacket0 0x110019, extendPacket0 0x80005, extendPacket0 0x55000a41⟩,
      ⟨extendPacket0 0x2f0007, extendPacket0 0xf000b, extendPacket0 0x4834b00⟩,
      ⟨extendPacket0 0x1b0011, extendPacket0 0x1d0001, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0xe974114⟩,
      ⟨0, 2, extendPacket0 0x40d80061⟩,
      ⟨0, 3, extendPacket0 0x4114⟩,
      ⟨0, 4, extendPacket0 0x530000⟩,
      ⟨1, 2, extendPacket0 0x16960917⟩,
      ⟨1, 3, extendPacket0 0x18010b91⟩,
      ⟨1, 4, extendPacket0 0x48030000⟩,
      ⟨2, 3, extendPacket0 0x1cc0319⟩,
      ⟨3, 4, extendPacket0 0x530000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc20008, extendPacket0 0x110004, extendPacket0 0x661e00⟩,
      ⟨extendPacket0 0x510016, extendPacket0 0x18000a, extendPacket0 0x50051e00⟩,
      ⟨extendPacket0 0x40008, extendPacket0 0x220004, extendPacket0 0x18600000⟩,
      ⟨extendPacket0 0x2b0008, extendPacket0 0x2d0004, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x18011410⟩,
      ⟨0, 2, extendPacket0 0x41471410⟩,
      ⟨0, 3, extendPacket0 0x11771410⟩,
      ⟨0, 4, extendPacket0 0x1fe0000⟩,
      ⟨0, 5, extendPacket0 0x41260000⟩,
      ⟨1, 2, extendPacket0 0x9170917⟩,
      ⟨1, 3, extendPacket0 0x18520b91⟩,
      ⟨1, 4, extendPacket0 0x50020000⟩,
      ⟨1, 5, extendPacket0 0x11240000⟩,
      ⟨2, 3, extendPacket0 0x530319⟩,
      ⟨3, 4, extendPacket0 0x19f0000⟩,
      ⟨3, 5, extendPacket0 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa001e, extendPacket0 0x15000e, extendPacket0 0x9246180⟩,
      ⟨extendPacket0 0x250028, extendPacket0 0x1a0014, extendPacket0 0x28056180⟩,
      ⟨extendPacket0 0x15001e, extendPacket0 0x2a000e, extendPacket0 0x21210000⟩], [
      ⟨0, 1, extendPacket0 0x9444114⟩,
      ⟨0, 2, extendPacket0 0x62d0000⟩,
      ⟨0, 3, extendPacket0 0x1cc4114⟩,
      ⟨0, 4, extendPacket0 0x1ad4114⟩,
      ⟨0, 5, extendPacket0 0x610000⟩,
      ⟨1, 2, extendPacket0 0x9170286⟩,
      ⟨1, 3, extendPacket0 0x9442691⟩,
      ⟨1, 4, extendPacket0 0x23972111⟩,
      ⟨1, 5, extendPacket0 0x23a50000⟩,
      ⟨2, 3, extendPacket0 0x499⟩,
      ⟨2, 4, extendPacket0 0x61f019f⟩,
      ⟨3, 4, extendPacket0 0x19f0000⟩,
      ⟨3, 5, extendPacket0 0x610000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168


namespace Levine.ChartWalshPrice.SignedPivot4_3168

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3168 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3168 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3168
