import Levine.ChartWalshData.SignedPivot5_2234Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2234 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2234 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x200000000000000000000000000000000000000000000000000000000000000000000008002000000000000000a0000000a82028a8a, 0x400000000000000000000000000000000000000000000000000000000048008000000000000000c00004008c404c8cc, 0x20000000000001000000000000000000000000000000000000000000000000000000000000200000000000000060000400200004246, 0x10000000000000000000100000000000000000000000000010000000000000000000000000000010000000000000000000000040004000c000, 0x100000000000400000000000000000000000000001000000000000000000000000000001002000000000000000a0000000002024008, 0x100000000000000000000000000004100800000000000000000000000004040008, 0x100000010000000000000000000000000000000000000000100000000000000000000000000000900200000000000000060000000004028000, 0x40000000000000000000000000001000000000000000000000000000000800000000000000000000000400086008000, 0x10000001000000000000100000000000000000000000000100000000000000000000000000000000080000000000000000000240024002000a, 0x1000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000c0000000000000000, 0x10000000000000000000000000000000000000001000000000000000000000000000004800200000000000000060002000280068002, 0x6000bc0, 0x200000000000000000000000000000000000000000000000000000000000000000000008008000000000000000a0002000a0402814a, 0x10000000000000000000000000000000000000000000000000000000000000000000000000000c000040080000c30c, 0x20000000000040000000000000000000000000000000000000000000000000000000004000200000000000000040002000240064986]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2234 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2234 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2234 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234

namespace Levine.ChartWalshPrice.SignedPivot5_2234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2234 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x730073007300f200fc00f700ff00fd], 8, ![
    ⟨extendPacket0 0x71007100710031003100b100b10052, extendPacket0 0x54215421542155015501770177016742⟩,
    ⟨extendPacket0 0x164016401640164005200d200d200b1, extendPacket0 0x21082108210821086742454245427701⟩,
    ⟨extendPacket0 0x18801880188010801e4010801e401e4, extendPacket0 0x5800580058027800308278003080308⟩,
    ⟨extendPacket0 0x920092009200d20090009000900090, extendPacket0 0x44624462446245422204220422042204⟩,
    ⟨extendPacket0 0x5000500050009000a001e400a000a0, extendPacket0 0x1240124012422042250030822502250⟩,
    ⟨extendPacket0 0x600060006000a000c000a000c000c0, extendPacket0 0x1700170017022502320225023202320⟩,
    ⟨extendPacket0 0x800080008000c0018800c001880188, extendPacket0 0x22002200220023200580232005800580⟩,
    ⟨extendPacket0 0x1000100010001000100010001000100, extendPacket0 0x58005800580058005800580058005800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x920092009200310031010800210021, extendPacket0 0x8000800080001000100040009000a, extendPacket0 0x44224422442255005500078005055005⟩,
      ⟨extendPacket0 0xf000f000f01080001002100420011, extendPacket0 0xf000f000f000400190009000a0012, extendPacket0 0x4c804c804c807800505550044445050⟩,
      ⟨extendPacket0 0x2100210021008f0002004200110081, extendPacket0 0x1100110011000f002a000a0011001a, extendPacket0 0x50055005500504836006424241410055⟩,
      ⟨extendPacket0 0x2e002e002e01a9000f008f00210021, extendPacket0 0x1e001e001e0015004700170009000a, extendPacket0 0x186018601865005300310c200000000⟩,
      ⟨extendPacket0 0x110011001100420031010800210021, extendPacket0 0x21002100210018000100040009000a, extendPacket0 0x11111111111106060000000000000000⟩,
      ⟨extendPacket0 0x8c008c008c00310031010800210021, extendPacket0 0x26002600260001000100040009000a, extendPacket0 0x780078007800000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x528052805280483719f53464f440000⟩,
      ⟨0, 2, extendPacket0 0x4b404b404b452b61f171f9427202065⟩,
      ⟨0, 3, extendPacket0 0x48344834483401ab4f151c824b954851⟩,
      ⟨0, 4, extendPacket0 0x503550355035563504833ba2480349a8⟩,
      ⟨0, 5, extendPacket0 0x18531853185300004c80000000000000⟩,
      ⟨0, 6, extendPacket0 0x1801000000000000⟩,
      ⟨1, 2, extendPacket0 0x483277202ef07150000⟩,
      ⟨1, 3, extendPacket0 0x1ab01ab01ab048321cf005203c419aa⟩,
      ⟨1, 4, extendPacket0 0x37003700370000000007c703c41801⟩,
      ⟨1, 5, extendPacket0 0x19c019c019c0000268b000000000000⟩,
      ⟨1, 6, extendPacket0 0x2036000000000000⟩,
      ⟨2, 3, extendPacket0 0x370037003701ab0000000023a323a3⟩,
      ⟨2, 4, extendPacket0 0x19c019c019c031f03c70483000003c6⟩,
      ⟨2, 5, extendPacket0 0x370037003700000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x3700370037031f026c23a30000023f⟩,
      ⟨3, 5, extendPacket0 0x650065006500000395000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1a901a901a9002e0174001f00810043, extendPacket0 0x1500150015001e000c001f00190013, extendPacket0 0x500550055005208a210c048344113003⟩,
      ⟨extendPacket0 0x10401040104001f0003001100120023, extendPacket0 0x2200220022001f0033002100220023, extendPacket0 0x780078007804832112441144223003⟩,
      ⟨extendPacket0 0x830083008301c4000e017a00030043, extendPacket0 0x29002900290022005e002600330013, extendPacket0 0x1122112211220348001e409200330000⟩,
      ⟨extendPacket0 0x1e001e001e01a80174001f00810043, extendPacket0 0x2e002e002e0024000c001f00190013, extendPacket0 0x410a410a410a05500000000000000000⟩,
      ⟨extendPacket0 0x410041004100430174001f00810043, extendPacket0 0x31003100310029000c001f00190013, extendPacket0 0x550055005522110000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4c804c804c800483225a4e6f4d2b0000⟩,
      ⟨0, 2, extendPacket0 0x18011801180123a30716048300000000⟩,
      ⟨0, 3, extendPacket0 0x500250025002057a000004834d2b0000⟩,
      ⟨0, 4, extendPacket0 0x5002500250020483005204834c8023a3⟩,
      ⟨0, 5, extendPacket0 0x51fb51fb51fb04d1000004d14d2b225a⟩,
      ⟨1, 2, extendPacket0 0x51f051f051f243f06ef485100000000⟩,
      ⟨1, 3, extendPacket0 0x1ce01ce01ce0528203601ab01f90000⟩,
      ⟨1, 4, extendPacket0 0x22082208048303961801⟩,
      ⟨1, 5, extendPacket0 0x370037003720ee21cf031603c41801⟩,
      ⟨1, 6, extendPacket0 0x52000000000000⟩,
      ⟨2, 3, extendPacket0 0x3700370037000023a301ab00000000⟩,
      ⟨2, 4, extendPacket0 0x3700370037000001f9048300000000⟩,
      ⟨2, 5, extendPacket0 0x52000001f900000000⟩,
      ⟨2, 6, extendPacket0 0x23e000000000000⟩,
      ⟨3, 4, extendPacket0 0x1f901f901f90000023e000000520000⟩,
      ⟨3, 5, extendPacket0 0x2b40000000000000000⟩,
      ⟨3, 6, extendPacket0 0x23e000000000000⟩,
      ⟨4, 5, extendPacket0 0x370037003700000052000001f903c6⟩,
      ⟨4, 6, extendPacket0 0x52000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2234
