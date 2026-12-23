import Levine.ChartWalshData.SignedPivot4_2813Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 2813 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2813 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2813 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813


namespace Levine.ChartWalshPrice.SignedPivot4_2813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2813 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xe4006100a200b1, 0x5900380059001c], 6, ![
    ⟨extendPacket0 0x6a00ea00f400e2, extendPacket0 0x18a21e827f086102⟩,
    ⟨extendPacket0 0xb100f400b10074, extendPacket0 0x53017f0853017928⟩,
    ⟨extendPacket0 0xc80068004800b9, extendPacket0 0x78847ec47ea42c81⟩,
    ⟨extendPacket0 0xf400b1006a0040, extendPacket0 0x7f08530118a20124⟩,
    ⟨extendPacket0 0xd00070005000d8, extendPacket0 0x710015001307890⟩,
    ⟨extendPacket0 0xa0008000a000a0, extendPacket0 0x640062006400640⟩], [
    ⟨16, [
      ⟨extendPacket0 0x6a00f4004500a2, extendPacket0 0x1000200030009, extendPacket0 0x8a2550024096006⟩,
      ⟨extendPacket0 0x2f001e002200f9, extendPacket0 0xb0003000c000c, extendPacket0 0x3480410a66002424⟩,
      ⟨extendPacket0 0x61008200110061, extendPacket0 0x12000500220014, extendPacket0 0x4411600641414411⟩,
      ⟨extendPacket0 0xb004500f000f7, extendPacket0 0x13000a00300017, extendPacket0 0x33240903300033⟩,
      ⟨extendPacket0 0x18002d000400a2, extendPacket0 0x14000e00310009, extendPacket0 0x7800500500780000⟩], [
      ⟨0, 1, extendPacket0 0x48a7233a67190122⟩,
      ⟨0, 2, extendPacket0 0x7800100f6562610f⟩,
      ⟨0, 3, extendPacket0 0x54116886600610f⟩,
      ⟨0, 4, extendPacket0 0x9b300000119401a⟩,
      ⟨0, 5, extendPacket0 0x43590000⟩,
      ⟨1, 2, extendPacket0 0x6118211507181923⟩,
      ⟨1, 3, extendPacket0 0x1d40622e00002920⟩,
      ⟨1, 4, extendPacket0 0x154e000000000835⟩,
      ⟨1, 5, extendPacket0 0x5550000⟩,
      ⟨2, 3, extendPacket0 0x2193019f00000c74⟩,
      ⟨2, 4, extendPacket0 0x208a000000001c40⟩,
      ⟨3, 4, extendPacket0 0x541000000000000⟩,
      ⟨4, 5, extendPacket0 0x24d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4500f2000d002f, extendPacket0 0xa001500070007, extendPacket0 0x2409211210890483⟩,
      ⟨extendPacket0 0x2400060015001b, extendPacket0 0x1800170013000d, extendPacket0 0x6018061809090483⟩,
      ⟨extendPacket0 0xff00020018002f, extendPacket0 0x1b002500140007, extendPacket0 0x1111222219800000⟩,
      ⟨extendPacket0 0x11001c000d002f, extendPacket0 0x22002600070007, extendPacket0 0x5500052800000000⟩], [
      ⟨0, 1, extendPacket0 0x108901191e002802⟩,
      ⟨0, 2, extendPacket0 0xbea290c⟩,
      ⟨0, 3, extendPacket0 0x201b⟩,
      ⟨0, 4, extendPacket0 0x991042e136d0000⟩,
      ⟨0, 5, extendPacket0 0x42e00000000⟩,
      ⟨1, 2, extendPacket0 0x208a000006b125c5⟩,
      ⟨1, 3, extendPacket0 0x571a000000002802⟩,
      ⟨1, 4, extendPacket0 0x511b233a012f0000⟩,
      ⟨1, 5, extendPacket0 0x571a233a00000000⟩,
      ⟨2, 3, extendPacket0 0xcc9⟩,
      ⟨2, 4, extendPacket0 0x208a000002cb0000⟩,
      ⟨3, 4, extendPacket0 0x80e000000000000⟩,
      ⟨3, 5, extendPacket0 0x601000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13001800f400ac, extendPacket0 0x7001400010012, extendPacket0 0x33004c802d000198⟩,
      ⟨extendPacket0 0xf4002b00f9000e, extendPacket0 0x800190006001b, extendPacket0 0x33004c802d000198⟩], [
      ⟨0, 1, extendPacket0 0x425441142b56002c⟩,
      ⟨0, 2, extendPacket0 0x60010e892e030000⟩,
      ⟨0, 3, extendPacket0 0x11900f9000002139⟩,
      ⟨0, 4, extendPacket0 0x91⟩,
      ⟨1, 2, extendPacket0 0x325a422207180000⟩,
      ⟨1, 3, extendPacket0 0x34042220000201b⟩,
      ⟨2, 3, extendPacket0 0x2193000000000000⟩,
      ⟨3, 4, extendPacket0 0x91⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2813
