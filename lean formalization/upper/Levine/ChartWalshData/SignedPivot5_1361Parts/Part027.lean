import Levine.ChartWalshData.SignedPivot5_1361Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot5_1361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 9 2 [0x310031010100f1, 0xcc00cc007c00cc], 7, ![
    ⟨extendPacket3 0x132013200b20132, extendPacket3 0x6202620264026202⟩,
    ⟨extendPacket3 0x840084006c0064, extendPacket3 0x7a287a2806887908⟩,
    ⟨extendPacket3 0x111011100180111, extendPacket3 0x510151017f845101⟩,
    ⟨extendPacket3 0xf000f000c80198, extendPacket3 0x32403247c907984⟩,
    ⟨extendPacket3 0x1c001c0004800c0, extendPacket3 0x74007407ec00310⟩,
    ⟨extendPacket3 0xc000c000e00168, extendPacket3 0x310031003207aa0⟩,
    ⟨extendPacket3 0x1880188011901c0, extendPacket3 0x798079802e810740⟩], [
    ⟨16, [
      ⟨extendPacket3 0x23002300480023, extendPacket3 0x5000500100005, extendPacket3 0x3003300352803300⟩,
      ⟨extendPacket3 0x165016500240047, extendPacket3 0xe000e00120007, extendPacket3 0x2805280548480a0a⟩,
      ⟨extendPacket3 0x440044003c01f2, extendPacket3 0x22002200160011, extendPacket3 0x1818181803482112⟩,
      ⟨extendPacket3 0x1860186002a0196, extendPacket3 0x2b002b001d0013, extendPacket3 0x1e001e19801818⟩], [
      ⟨0, 1, extendPacket3 0x72fa72fa60010272⟩,
      ⟨0, 2, extendPacket3 0x408b408b19f8202e⟩,
      ⟨0, 3, extendPacket3 0x20a620a600000000⟩,
      ⟨0, 4, extendPacket3 0x202e⟩,
      ⟨0, 5, extendPacket3 0x25e025e00000000⟩,
      ⟨1, 2, extendPacket3 0x5b015b01223a195c⟩,
      ⟨1, 3, extendPacket3 0x88808880ae50000⟩,
      ⟨1, 4, extendPacket3 0x2b0195c⟩,
      ⟨1, 5, extendPacket3 0xb030b0303940000⟩,
      ⟨2, 3, extendPacket3 0x1d501d51b480000⟩,
      ⟨2, 4, extendPacket3 0x1f90000⟩,
      ⟨2, 5, extendPacket3 0x1302130200000000⟩,
      ⟨3, 5, extendPacket3 0x1d501d500000000⟩,
      ⟨4, 5, extendPacket3 0x3940000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f201f200180089, extendPacket3 0x2100210004000c, extendPacket3 0x2112211278002805⟩,
      ⟨extendPacket3 0x1300130016000e, extendPacket3 0x2d002d000b001b, extendPacket3 0x330033018182094⟩,
      ⟨extendPacket3 0x320032000e0049, extendPacket3 0x310031000f001c, extendPacket3 0x4242424260180891⟩,
      ⟨extendPacket3 0x184018400180089, extendPacket3 0x3200320004000c, extendPacket3 0x6060606000000000⟩], [
      ⟨0, 1, extendPacket3 0x70a470a460014300⟩,
      ⟨0, 2, extendPacket3 0x115c115c1801615c⟩,
      ⟨0, 3, extendPacket3 0x600123a5⟩,
      ⟨0, 4, extendPacket3 0x215f215f0000015d⟩,
      ⟨1, 2, extendPacket3 0x272027210894172⟩,
      ⟨1, 3, extendPacket3 0x27202720ae521d7⟩,
      ⟨1, 4, extendPacket3 0x272027200002a70⟩,
      ⟨1, 5, extendPacket3 0x10a510a500000000⟩,
      ⟨2, 3, extendPacket3 0x1ab100a4⟩,
      ⟨2, 4, extendPacket3 0x15d⟩,
      ⟨2, 5, extendPacket3 0x115c115c00000000⟩,
      ⟨3, 4, extendPacket3 0x32f⟩,
      ⟨3, 5, extendPacket3 0x1f901f900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e101e10032002d, extendPacket3 0xc000c0019001e, extendPacket3 0x1221122124425005⟩,
      ⟨extendPacket3 0x1e301e300ec01e1, extendPacket3 0x150015001a002c, extendPacket3 0x1441144104c85005⟩,
      ⟨extendPacket3 0x20002003e002d, extendPacket3 0x1900190023001e, extendPacket3 0x6600660208a0000⟩], [
      ⟨0, 1, extendPacket3 0x52705270045f4300⟩,
      ⟨0, 2, extendPacket3 0x42d542d50000225c⟩,
      ⟨0, 3, extendPacket3 0x208a2301⟩,
      ⟨0, 4, extendPacket3 0x20576001⟩,
      ⟨0, 5, extendPacket3 0x20576001⟩,
      ⟨1, 2, extendPacket3 0x4172417228022173⟩,
      ⟨1, 3, extendPacket3 0x88821d7⟩,
      ⟨1, 4, extendPacket3 0x3a703a700dd3003⟩,
      ⟨1, 5, extendPacket3 0xdd32d5⟩,
      ⟨2, 3, extendPacket3 0x1089108900000000⟩,
      ⟨2, 4, extendPacket3 0x14c914c90000032f⟩,
      ⟨2, 5, extendPacket3 0x15d⟩,
      ⟨3, 4, extendPacket3 0x44004400000032f⟩,
      ⟨3, 5, extendPacket3 0x15d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1361
