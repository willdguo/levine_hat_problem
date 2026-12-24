import Levine.ChartWalshData.SignedPivot4_3582Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3582 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3582 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x210021, 0x9200b2], 6, ![
    ⟨extendPacket0 0x940094, extendPacket0 0x18481848⟩,
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0x820082, extendPacket0 0x6420642⟩,
    ⟨extendPacket0 0xb10071, extendPacket0 0x35015401⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x1240124⟩,
    ⟨extendPacket0 0x900090, extendPacket0 0x60306030⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008, extendPacket0 0x20002, extendPacket0 0x78004c80⟩,
      ⟨extendPacket0 0x160067, extendPacket0 0x5000d, extendPacket0 0xa0a4803⟩,
      ⟨extendPacket0 0x4006f, extendPacket0 0x21000f, extendPacket0 0x30480483⟩,
      ⟨extendPacket0 0x120008, extendPacket0 0x240002, extendPacket0 0x42420000⟩], [
      ⟨0, 1, extendPacket0 0x3a125890⟩,
      ⟨0, 2, extendPacket0 0x4a0000⟩,
      ⟨0, 3, extendPacket0 0x1c82⟩,
      ⟨0, 5, extendPacket0 0x184b0000⟩,
      ⟨1, 2, extendPacket0 0x48184c9a⟩,
      ⟨1, 3, extendPacket0 0x549b⟩,
      ⟨1, 5, extendPacket0 0x6a0b0000⟩,
      ⟨2, 5, extendPacket0 0x4a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e0016, extendPacket0 0x70005, extendPacket0 0x61800a0a⟩,
      ⟨extendPacket0 0xd00004, extendPacket0 0x300021, extendPacket0 0x41144848⟩,
      ⟨extendPacket0 0x690012, extendPacket0 0x3a0024, extendPacket0 0x20944242⟩], [
      ⟨0, 1, extendPacket0 0x61844213⟩,
      ⟨0, 2, extendPacket0 0x4a⟩,
      ⟨0, 5, extendPacket0 0x4a⟩,
      ⟨1, 2, extendPacket0 0x61844819⟩,
      ⟨1, 3, extendPacket0 0x61840000⟩,
      ⟨1, 4, extendPacket0 0x64b60000⟩,
      ⟨1, 5, extendPacket0 0x61b00a0a⟩,
      ⟨2, 5, extendPacket0 0x4a⟩,
      ⟨3, 4, extendPacket0 0x5060000⟩,
      ⟨3, 5, extendPacket0 0x40900000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x65000c, extendPacket0 0x190023, extendPacket0 0x2d01e0⟩,
      ⟨extendPacket0 0x6d001a, extendPacket0 0x1b0026, extendPacket0 0x2d01e0⟩], [
      ⟨0, 1, extendPacket0 0x110c0282⟩,
      ⟨0, 2, extendPacket0 0xa40⟩,
      ⟨0, 3, extendPacket0 0x19840000⟩,
      ⟨0, 4, extendPacket0 0x1b0⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x18010000⟩,
      ⟨1, 4, extendPacket0 0x340000⟩,
      ⟨2, 4, extendPacket0 0x1b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc0063, extendPacket0 0x23002c, extendPacket0 0x1e00033⟩,
      ⟨extendPacket0 0x1a006b, extendPacket0 0x26002e, extendPacket0 0x1e00033⟩], [
      ⟨0, 1, extendPacket0 0x2821440⟩,
      ⟨0, 2, extendPacket0 0xa400000⟩,
      ⟨0, 3, extendPacket0 0x1c82⟩,
      ⟨0, 4, extendPacket0 0x1b10000⟩,
      ⟨1, 2, extendPacket0 0x888004a⟩,
      ⟨1, 3, extendPacket0 0x1801⟩,
      ⟨1, 5, extendPacket0 0x34⟩,
      ⟨2, 4, extendPacket0 0x1b10000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3582 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3582 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3582 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 4 0

def packet1 : Section.Packet :=
  ⟨4, masks 8 4 [0xf100f100f100f100f1005700f10074005100d60092002100f100d200210092, 0x2a002a002a002a002a0068003a002a006800ca00b800fa00ca00f800180044], 6, ![
    ⟨extendPacket1 0xfc00fc00fc00fc00fc00b9003400b9002a00b900b90094003400b9008200b1, extendPacket1 0x668866886688668866884a8178084a8119824a814a81184878084a8106423501⟩,
    ⟨extendPacket1 0xa200a200a200a200a200e200a200e200f4008200fc008200a20094005c0008, extendPacket1 0x626062606260626062607020626070219080642668806420626184806c87f80⟩,
    ⟨extendPacket1 0xb900b900b900b900b900800071008000b9002000e2004800b9004a00800082, extendPacket1 0x4a814a814a814a814a816024540160244a81006407027ea44a8118c260240642⟩,
    ⟨extendPacket1 0x900090009000900090003c0058005000800034004000b9005800e800b90020, extendPacket1 0x6030603060306030603007887eb001306024780801244a817eb01ee44a810064⟩,
    ⟨extendPacket1 0x680068006800680068005800680068005800580068009000680090005800f4, extendPacket1 0x7ec07ec07ec07ec07ec07eb07ec07ec07eb07eb07ec060307ec060307eb01908⟩,
    ⟨extendPacket1 0xc000c000c000c000c000a800c000fc00a800c0009000c000c000c000c00090, extendPacket1 0x610061006100610061001fc0610066881fc06100603061006100610061006030⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa200a200a200a200a2003c001900d0002a001b00450016006c00040067001b, extendPacket1 0x2000200020002000200080014000c000100070003000300090012000b000f, extendPacket1 0x6060606060606060606078020c14114198040a124090a0a04b000780a0a0c21⟩,
      ⟨extendPacket1 0xce00ce00ce00ce00ce00670062006800060034001e0065005c006300650045, extendPacket1 0xb000b000b000b000b000b00220010001b00080006000d00110015000e0011, extendPacket1 0x1e001e001e001e001e0a0a22224c800c0c7800410a282804c800330c0c2409⟩,
      ⟨extendPacket1 0xd100d100d100d100d10061001300d10061000f000500040004001f00060065, extendPacket1 0x140014001400140014001500260011001c000b000b00110019001f00170019, extendPacket1 0x14411441144114411441441103031441500510892d0060600078004b06062828⟩,
      ⟨extendPacket1 0x400040004000400040064000e000a005c0014001b0012006c00040067001b, extendPacket1 0x1900190019001900190018002b00160022000c000d001200090012000b000f, extendPacket1 0x303030303030303030301818018619e604c82828480342420000000000000000⟩,
      ⟨extendPacket1 0x1f001f001f001f001f0011000a00630011001b00450016006c00040067001b, extendPacket1 0x1f001f001f001f001f00210032001b002400070003000300090012000b000f, extendPacket1 0x4b004b004b004b004b41410066003341410000000000000000000000000000⟩,
      ⟨extendPacket1 0x620062006200620062004a001900d0002a001b00450016006c00040067001b, extendPacket1 0x22002200220022002200220014000c000100070003000300090012000b000f, extendPacket1 0x2222222222222222222210c20000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x251425142514251425144ac62d674f1f019941884e19004a026100c900990901⟩,
      ⟨0, 2, extendPacket1 0x6a0b6a0b6a0b6a0b6a0b42a364524aba490449910f8f4b9a1a520a44430e2091⟩,
      ⟨0, 3, extendPacket1 0x21a321a321a321a321a3424e31e3415f598d439b40590888086b08414fd6259b⟩,
      ⟨0, 4, extendPacket1 0x3f583f583f583f583f584e71310152461dc8102c0000000000000034064b0901⟩,
      ⟨0, 5, extendPacket1 0x62836283628362836283415f5100000000000000000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x24b024b024b024b024b4620063342064904000022da491802b0080f41b80c4d⟩,
      ⟨1, 3, extendPacket1 0x340034003400340034074b0e8f0112415f124d241200000601088841c60072⟩,
      ⟨1, 4, extendPacket1 0x24b024b024b024b024b1665026613d0014a00a50000020704b1003400e70f00⟩,
      ⟨1, 5, extendPacket1 0x320032003200320032014a04610000014a0000000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0xc900c900c900c900c9402114e800344015216a013221201a60024b49040000⟩,
      ⟨2, 4, extendPacket1 0x140a140a140a140a140a00d910591074504f00000000212000000034418c02c4⟩,
      ⟨2, 5, extendPacket1 0x60c860c860c860c860c8000055530000415f0000206c000000000000000020a5⟩,
      ⟨3, 4, extendPacket1 0x1072107210721072107210bd02820034048300000000000000d10000418c01fb⟩,
      ⟨3, 5, extendPacket1 0x216a000000000000000000000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x108900d0000004830000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x450045004500450045006200340062006700a2006c001c00d1001e006300a2, extendPacket1 0x500050005000500050006000100060007000600220025001400260019000c, extendPacket1 0x240924092409240924090606780006060a0a060602a801e01441410a22220606⟩,
      ⟨extendPacket1 0x1b001b001b001b001b00050045000b001300630069000a001f0005001e006d, extendPacket1 0x60006000600060006000d0005000b000d001300290026001f002b0023001b, extendPacket1 0xc210c210c210c210c21050524090483030300332a8001e034cb210c208a4224⟩,
      ⟨extendPacket1 0x6c006c006c006c006c0003001d00690015006c0004001c000e0062001c0012, extendPacket1 0x900090009000900090013000d000d0016001800320025002b002c00260024, extendPacket1 0x2a802a802a802a802a8030310890285090904b028280000208a600602a84422⟩,
      ⟨extendPacket1 0x6800680068006800680062006800620067006d006c001c00d1001e006300a2, extendPacket1 0x1000100010001000100006001000060007002d00220025001400260019000c, extendPacket1 0x2a802a802a802a802a8000004c80000000000285000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x25202520252025202520444f00004797014a021326900a401e0041d8021b4212⟩,
      ⟨0, 2, extendPacket1 0x25db25db25db25db25db026f355200fd108900a506c823a25b0b000002510000⟩,
      ⟨0, 3, extendPacket1 0xc900c900c900c900c9401510894320014a02130a0a00001801004e02822426⟩,
      ⟨0, 4, extendPacket1 0x23132313231323132313026f49010000088800910a0a000021580000022f0000⟩,
      ⟨0, 5, extendPacket1 0x910000211468582110021b050a⟩,
      ⟨1, 2, extendPacket1 0xc390c390c390c390c39415f0000440702510426000029a80adb004e216a4254⟩,
      ⟨1, 3, extendPacket1 0x2321232123212321232105100601044a0000045420910000060100fd00004254⟩,
      ⟨1, 4, extendPacket1 0x14a06010000014a04122819000000e3212400004212⟩,
      ⟨1, 5, extendPacket1 0x25500002114025300000000412d⟩,
      ⟨2, 3, extendPacket1 0x40150483404d02510046000000001a83004e41b802b6⟩,
      ⟨2, 4, extendPacket1 0x888088808880888088800000000000010890000038400000000000021200000⟩,
      ⟨2, 5, extendPacket1 0x46000000006ada211060010046⟩,
      ⟨3, 4, extendPacket1 0x2820000000000340132000000e3600100000034⟩,
      ⟨3, 5, extendPacket1 0x2110609820e3⟩,
      ⟨4, 5, extendPacket1 0xad0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe000e000e000e000e0006006c0001000200ce0068006f001b006700020008, extendPacket1 0x2b002b002b002b002b001e0009001d0029001e0010002b0006000700050002, extendPacket1 0x18601860186018601860a0a04b041416060001e528034804c80480360603300⟩,
      ⟨extendPacket1 0xa000a000a000a000a0014005c00150004001a006d00180068001b00040013, extendPacket1 0x320032003200320032002c0011002900320032001b00340010000d0012000d, extendPacket1 0x1860186018601860186484804c8090960600942528034804c80480360603300⟩,
      ⟨extendPacket1 0xe000e000e000e000e001200040014000200010068006f001b006700020008, extendPacket1 0x2b002b002b002b002b003200190034002900350010002b0006000700050002, extendPacket1 0x42420078484800000055000000000000000000000000⟩,
      ⟨extendPacket1 0xe000e000e000e000e0006006c0001000200150068006f001b006700020008, extendPacket1 0x2b002b002b002b002b001e0009001d002900390010002b0006000700050002, extendPacket1 0x909000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2b602b602b602b602b64d541c600000000008884ed01e00490049d702513512⟩,
      ⟨0, 2, extendPacket1 0x6600660066006600660040f81c520ac35354085f000033d049000a4421203790⟩,
      ⟨0, 3, extendPacket1 0x21a321a321a321a321a30000106b480c20205b0b421210460000411147143018⟩,
      ⟨0, 4, extendPacket1 0x219121912191219121914c2a00000ac300001018140a10464900000000000000⟩,
      ⟨0, 5, extendPacket1 0x43124312431243124312490e000042cf0251430a000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x6c806c806c806c806c8025b1438035940c6004600002dd006d008c660d20601⟩,
      ⟨1, 3, extendPacket1 0x60006000600060006025b088800002020230b0000044c000008410282030b⟩,
      ⟨1, 4, extendPacket1 0x60006000600060006000004b10390000000911801044c0601000000e70000⟩,
      ⟨1, 5, extendPacket1 0x2790279027902790279025b0000039000d3230b000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x40211c60000040f2082d000060b00000024b41b80000⟩,
      ⟨2, 4, extendPacket1 0x50a80000000060010282000021200000⟩,
      ⟨2, 5, extendPacket1 0x60c860c860c860c860c840f8000000c9418c0034000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0xed00d000c920200034108941a40000000045a20000⟩,
      ⟨3, 5, extendPacket1 0x216a216a216a216a216a00d9000000c940f24119000000000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x2191219121912191219100ed000000c900e70034000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3582 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3582 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3582 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x21], 7, ![
    ⟨extendPacket2 0x82, extendPacket2 0x642⟩,
    ⟨extendPacket2 0x94, extendPacket2 0x1848⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x1e80⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x6024⟩,
    ⟨extendPacket2 0x71, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x6030⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x6100⟩], [
    ⟨16, [
      ⟨extendPacket2 0xc8, extendPacket2 0x4, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x67, extendPacket2 0x13, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x65, extendPacket2 0x1a, extendPacket2 0xc21⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x21, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x22, extendPacket2 0x1860⟩], [
      ⟨0, 1, extendPacket2 0x8c2⟩,
      ⟨0, 2, extendPacket2 0x601⟩,
      ⟨0, 3, extendPacket2 0x4c9⟩,
      ⟨0, 4, extendPacket2 0x483⟩,
      ⟨0, 5, extendPacket2 0x282⟩,
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 3, extendPacket2 0x8c2⟩,
      ⟨1, 4, extendPacket2 0x4596⟩,
      ⟨1, 5, extendPacket2 0x1801⟩,
      ⟨3, 4, extendPacket2 0x4121⟩,
      ⟨3, 5, extendPacket2 0x4121⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x2b, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0x63, extendPacket2 0x31, extendPacket2 0x2211⟩,
      ⟨extendPacket2 0x61, extendPacket2 0x38, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x44, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x4d, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x282⟩,
      ⟨0, 2, extendPacket2 0x483⟩,
      ⟨0, 3, extendPacket2 0x4115⟩,
      ⟨0, 4, extendPacket2 0x5555⟩,
      ⟨0, 5, extendPacket2 0x483⟩,
      ⟨0, 6, extendPacket2 0x2597⟩,
      ⟨1, 3, extendPacket2 0x4121⟩,
      ⟨1, 4, extendPacket2 0x51d6⟩,
      ⟨1, 5, extendPacket2 0x34⟩,
      ⟨2, 3, extendPacket2 0x2396⟩,
      ⟨2, 4, extendPacket2 0x4714⟩,
      ⟨3, 4, extendPacket2 0x4115⟩,
      ⟨3, 5, extendPacket2 0x2114⟩,
      ⟨3, 6, extendPacket2 0x2114⟩,
      ⟨4, 5, extendPacket2 0x4596⟩,
      ⟨4, 6, extendPacket2 0x6482⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x3, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0x5, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x5c, extendPacket2 0x6, extendPacket2 0x4c8⟩], [
      ⟨0, 1, extendPacket2 0x4a⟩,
      ⟨0, 2, extendPacket2 0x483⟩,
      ⟨1, 2, extendPacket2 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1c, extendPacket2 0x4e, extendPacket2 0x4c8⟩,
      ⟨extendPacket2 0x6f, extendPacket2 0x57, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x65, extendPacket2 0x10c2⟩], [
      ⟨0, 1, extendPacket2 0x1e4a⟩,
      ⟨0, 2, extendPacket2 0x888⟩,
      ⟨0, 3, extendPacket2 0x601⟩,
      ⟨0, 4, extendPacket2 0x140a⟩,
      ⟨0, 5, extendPacket2 0x282⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x4a⟩,
      ⟨1, 4, extendPacket2 0x140a⟩,
      ⟨1, 5, extendPacket2 0x10c3⟩,
      ⟨2, 3, extendPacket2 0x282⟩,
      ⟨2, 5, extendPacket2 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xce, extendPacket2 0x2f, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x6d, extendPacket2 0x5e, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x6b, extendPacket2 0x75, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x140a⟩,
      ⟨0, 3, extendPacket2 0x4b7⟩,
      ⟨0, 4, extendPacket2 0x10c3⟩,
      ⟨0, 5, extendPacket2 0x4c9⟩,
      ⟨0, 6, extendPacket2 0x4a⟩,
      ⟨1, 4, extendPacket2 0x4c9⟩,
      ⟨1, 5, extendPacket2 0x7e⟩,
      ⟨1, 6, extendPacket2 0x4a⟩,
      ⟨3, 4, extendPacket2 0x4b7⟩,
      ⟨3, 5, extendPacket2 0x34⟩,
      ⟨3, 6, extendPacket2 0x34⟩,
      ⟨4, 5, extendPacket2 0x4b7⟩,
      ⟨5, 6, extendPacket2 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x9, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x6060⟩], [
      ⟨0, 1, extendPacket2 0x1440⟩,
      ⟨0, 3, extendPacket2 0x2120⟩,
      ⟨0, 4, extendPacket2 0x519c⟩,
      ⟨1, 3, extendPacket2 0x2120⟩,
      ⟨1, 4, extendPacket2 0x4596⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1e, extendPacket2 0x47, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x66, extendPacket2 0x198⟩,
      ⟨extendPacket2 0xd0, extendPacket2 0x68, extendPacket2 0x4114⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x6c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x96, extendPacket2 0xb, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x888⟩,
      ⟨0, 2, extendPacket2 0xa0a⟩,
      ⟨0, 3, extendPacket2 0x2396⟩,
      ⟨0, 4, extendPacket2 0x4714⟩,
      ⟨0, 5, extendPacket2 0x2c8⟩,
      ⟨0, 6, extendPacket2 0x2396⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x34⟩,
      ⟨1, 4, extendPacket2 0x4596⟩,
      ⟨1, 5, extendPacket2 0x7e⟩,
      ⟨2, 3, extendPacket2 0x23a2⟩,
      ⟨2, 4, extendPacket2 0x4714⟩,
      ⟨2, 5, extendPacket2 0x34⟩,
      ⟨2, 6, extendPacket2 0x2114⟩,
      ⟨3, 4, extendPacket2 0x2120⟩,
      ⟨3, 5, extendPacket2 0x2114⟩,
      ⟨3, 6, extendPacket2 0x6035⟩,
      ⟨4, 5, extendPacket2 0x45a2⟩,
      ⟨4, 6, extendPacket2 0x6482⟩,
      ⟨5, 6, extendPacket2 0x2120⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xe, extendPacket2 0x6f, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x69, extendPacket2 0x7c, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0xca, extendPacket2 0xd, extendPacket2 0x8c4⟩,
      ⟨extendPacket2 0xdc, extendPacket2 0xe, extendPacket2 0x2244⟩], [
      ⟨0, 1, extendPacket2 0xc41⟩,
      ⟨0, 3, extendPacket2 0x2120⟩,
      ⟨0, 4, extendPacket2 0x2c8⟩,
      ⟨0, 5, extendPacket2 0x4fd⟩,
      ⟨0, 6, extendPacket2 0x4c9⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x4121⟩,
      ⟨1, 4, extendPacket2 0x4d54⟩,
      ⟨1, 5, extendPacket2 0x8f6⟩,
      ⟨1, 6, extendPacket2 0x8c2⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨2, 6, extendPacket2 0x282⟩,
      ⟨3, 4, extendPacket2 0x2114⟩,
      ⟨3, 5, extendPacket2 0x6001⟩,
      ⟨3, 6, extendPacket2 0x6001⟩,
      ⟨4, 5, extendPacket2 0x4596⟩,
      ⟨4, 6, extendPacket2 0x6482⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582
