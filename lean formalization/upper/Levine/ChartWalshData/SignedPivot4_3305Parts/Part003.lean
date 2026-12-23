import Levine.ChartWalshData.SignedPivot4_3305Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3305 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3305 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3305 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3305 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x9400940094009400f100d500d500b1, 0xf900f900f900f8005c00b800b90022], 6, ![
    ⟨extendPacket0 0x62006200620091006a00e200e200d4, extendPacket0 0x60026002600274411f82410241025f68⟩,
    ⟨extendPacket0 0x9900990099006200fc001900110008, extendPacket0 0xbc10bc10bc1600220882ac155417f80⟩,
    ⟨extendPacket0 0x48004800480048001900c800c80011, extendPacket0 0x79847984798479842ac1588458845541⟩,
    ⟨extendPacket0 0x2800280028002800c80028002800e2, extendPacket0 0x7fe07fe07fe07fe058847fe07fe04102⟩,
    ⟨extendPacket0 0x7c007c007c007c0050005800580040, extendPacket0 0x1880188018801880610799079900604⟩,
    ⟨extendPacket0 0xd800d800d800d800a000fc00fc00d0, extendPacket0 0x58905890589058902160208820882710⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a002a002a002a0019002a002a0085, extendPacket0 0x50005000500060004000500050015, extendPacket0 0x18601860186018620c119801980002d⟩,
      ⟨extendPacket0 0x28002800280028008f00280028008d, extendPacket0 0x80008000800080007000800080017, extendPacket0 0x78007800780078010c219801980002d⟩,
      ⟨extendPacket0 0x600060006000600023002a002a0085, extendPacket0 0xc000c000c000c0015000500050015, extendPacket0 0x6600660066006603003000000000000⟩,
      ⟨extendPacket0 0x20002000200020019002a002a0085, extendPacket0 0xd000d000d000e0004000500050015, extendPacket0 0x660066006600660000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x14c014c014c704432b308884104032f⟩,
      ⟨0, 2, extendPacket0 0x60106010601014a80061513059b90506⟩,
      ⟨0, 3, extendPacket0 0x20262026202630120000410400000000⟩,
      ⟨0, 4, extendPacket0 0x10060000000007d3⟩,
      ⟨0, 5, extendPacket0 0x60ad60ad60ad60ac0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x13381338133811190272088850020307⟩,
      ⟨1, 3, extendPacket0 0x1900190019020270000088811060000⟩,
      ⟨1, 4, extendPacket0 0x20a6000000000307⟩,
      ⟨1, 5, extendPacket0 0x11a411a411a460ac0000000000000000⟩,
      ⟨2, 3, extendPacket0 0x24062406240613850000500208880000⟩,
      ⟨2, 4, extendPacket0 0x8f000000000648⟩,
      ⟨2, 5, extendPacket0 0x61806180618000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305
