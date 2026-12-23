import Levine.ChartWalshData.SignedPivot3_523Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 7 3 [0x77007700770077005e006d00510078], 6, ![
    ⟨extendPacket3 0x110011001100110019006200220019, extendPacket3 0x55415541554155412ac1614267222ac1⟩,
    ⟨extendPacket3 0x220022002200220062001900740062, extendPacket3 0x672267226722672261422ac17f486142⟩,
    ⟨extendPacket3 0x8000800080008007c007c0008007c, extendPacket3 0x7f807f807f807f8000c800c87f8000c8⟩,
    ⟨extendPacket3 0x600060006000600020002800110028, extendPacket3 0x72407240724072401447ec455417ec4⟩,
    ⟨extendPacket3 0x300030003000300038003800200030, extendPacket3 0x1500150015001507ed07ed001440150⟩,
    ⟨extendPacket3 0x740074007400740048004800700048, extendPacket3 0x7f487f487f487f4879e079e0073079e0⟩], [
    ⟨16, [
      ⟨extendPacket3 0x190019001900190042002100110031, extendPacket3 0x5000500050005000a001200080009, extendPacket3 0x20c120c120c120c16006441114415005⟩,
      ⟨extendPacket3 0x2a002a002a002a001f001b00190018, extendPacket3 0x6000600060006001f002b000c0018, extendPacket3 0x8a208a208a208a2208a048320c14b00⟩,
      ⟨extendPacket3 0x21002100210021002a007000130001, extendPacket3 0x110011001100110022003000190019, extendPacket3 0x441144114411441108a2033030031111⟩,
      ⟨extendPacket3 0x1a001a001a001a000a0012001b0006, extendPacket3 0x16001600160016002a0031001d001e, extendPacket3 0x10c210c210c210c20066424204830a14⟩,
      ⟨extendPacket3 0xb000b000b000b0014000c00110031, extendPacket3 0x17001700170017002c003400080009, extendPacket3 0x4b004b004b004b0484801e000000000⟩,
      ⟨extendPacket3 0x140014001400140042002100110031, extendPacket3 0x28002800280028000a001200080009, extendPacket3 0x78007800780078000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x245c245c245c245c09ae033710c40a20⟩,
      ⟨0, 2, extendPacket3 0x145f145f145f145f2aaa0000258e2802⟩,
      ⟨0, 3, extendPacket3 0x113011301130113029e2058b00004026⟩,
      ⟨0, 4, extendPacket3 0x554b554b554b554b208a01222759019f⟩,
      ⟨0, 5, extendPacket3 0x500250025002500200c6404900000000⟩,
      ⟨1, 2, extendPacket3 0x38ad38ad38ad38ad416b00c2000020f5⟩,
      ⟨1, 3, extendPacket3 0x60016001600160012033408b000000ad⟩,
      ⟨1, 4, extendPacket3 0x53605360536053600c600bd12134059⟩,
      ⟨1, 5, extendPacket3 0x2115211521152115404d015d00000000⟩,
      ⟨2, 3, extendPacket3 0x9310931093109310000000000000205⟩,
      ⟨2, 4, extendPacket3 0x59005900590059026e000001d200d2⟩,
      ⟨2, 5, extendPacket3 0x9170917091709170159012200000000⟩,
      ⟨3, 4, extendPacket3 0x46b00001024⟩,
      ⟨3, 5, extendPacket3 0x7f054900000000⟩,
      ⟨4, 5, extendPacket3 0x15d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x11001100110011002100190070002a, extendPacket3 0x10001000100010011000200200022, extendPacket3 0x1441144114411441441120c1033008a2⟩,
      ⟨extendPacket3 0x80008000800080018001e00040002, extendPacket3 0x4000400040004001800050022002a, extendPacket3 0x66006600660066004b00208a28282424⟩,
      ⟨extendPacket3 0x1200120012001200010007000c001b, extendPacket3 0x12001200120012001900070026002b, extendPacket3 0x42424242424242420505004b06180483⟩,
      ⟨extendPacket3 0x30003000300030006001900150005, extendPacket3 0x13001300130013001e0002002a002d, extendPacket3 0x30033003300330030a1400002d002805⟩], [
      ⟨0, 1, extendPacket3 0x71177117711771170a2020370bc028af⟩,
      ⟨0, 2, extendPacket3 0x4404440444044404280220f50f242a07⟩,
      ⟨0, 3, extendPacket3 0x19f0000245c0c8c⟩,
      ⟨0, 4, extendPacket3 0x554b554b554b554b4032000000000000⟩,
      ⟨1, 2, extendPacket3 0x220422042204220420f500bd004d0000⟩,
      ⟨1, 3, extendPacket3 0x404d00000a12019f⟩,
      ⟨1, 4, extendPacket3 0x274d274d274d274d00b9000000000000⟩,
      ⟨1, 5, extendPacket3 0x320000⟩,
      ⟨2, 3, extendPacket3 0xc6000003480205⟩,
      ⟨2, 4, extendPacket3 0x211000000000000⟩,
      ⟨2, 5, extendPacket3 0x320000⟩,
      ⟨3, 4, extendPacket3 0x410000000000000⟩,
      ⟨3, 5, extendPacket3 0x132⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x420042004200420019000900310019, extendPacket3 0xa000a000a000a0001001a00180001, extendPacket3 0x600660066006600620c12094500520c1⟩,
      ⟨extendPacket3 0x4c004c004c004c001e000e001d001e, extendPacket3 0x340034003400340006001d002e0006, extendPacket3 0x198019801980198208a20945280208a⟩,
      ⟨extendPacket3 0x1700170017001700070009000e0007, extendPacket3 0x3b003b003b003b0007001a00370007, extendPacket3 0x410a410a410a410a004b00000186004b⟩,
      ⟨extendPacket3 0xe000e000e000e0019000900170019, extendPacket3 0x3e003e003e003e0001001a003b0001, extendPacket3 0x20942094209420940000000003030000⟩], [
      ⟨0, 1, extendPacket3 0x11161116111611162033204841142027⟩,
      ⟨0, 2, extendPacket3 0x34803480348034800b920f5438e00ad⟩,
      ⟨0, 3, extendPacket3 0xbd019f0000⟩,
      ⟨0, 4, extendPacket3 0x4404440444044404000000bd47150000⟩,
      ⟨0, 5, extendPacket3 0x439a439a439a439a0000000060010000⟩,
      ⟨1, 2, extendPacket3 0x319c319c319c319c20f500c2111620f5⟩,
      ⟨1, 3, extendPacket3 0x41402d70000⟩,
      ⟨1, 4, extendPacket3 0x247a247a247a247a0000041410c40000⟩,
      ⟨1, 5, extendPacket3 0x216a216a216a216a0000000030030000⟩,
      ⟨2, 3, extendPacket3 0x19f019f019f019f00000215029a0000⟩,
      ⟨2, 4, extendPacket3 0x215019f0000⟩,
      ⟨2, 5, extendPacket3 0x590059005900590000000000000000⟩,
      ⟨3, 4, extendPacket3 0x7f007f007f007f0000000004d60000⟩,
      ⟨3, 5, extendPacket3 0x7f007f007f007f00000000004d0000⟩,
      ⟨4, 5, extendPacket3 0x4d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5000500050005001300170008004c, extendPacket3 0x29002900290029002b001f00040014, extendPacket3 0x528052805280528030342421e000198⟩,
      ⟨extendPacket3 0x1c001c001c001c007000020002001a, extendPacket3 0x2c002c002c002c0030002900110032, extendPacket3 0x52805280528052803304242060601e0⟩,
      ⟨extendPacket3 0x5000500050005000b0017000a0004, extendPacket3 0x290029002900290033001f00150034, extendPacket3 0x33000018060078⟩], [
      ⟨0, 1, extendPacket3 0x1130113011301130034841d610c401e0⟩,
      ⟨0, 2, extendPacket3 0x658065806580658000060c30f1600d2⟩,
      ⟨0, 3, extendPacket3 0x237b000003480000⟩,
      ⟨0, 4, extendPacket3 0x211408b060101e0⟩,
      ⟨0, 5, extendPacket3 0x28e028e028e028e0126408b000000d2⟩,
      ⟨1, 2, extendPacket3 0x113011301130113000002222000001e0⟩,
      ⟨1, 3, extendPacket3 0x216a000000000000⟩,
      ⟨1, 4, extendPacket3 0x19f026a18010000⟩,
      ⟨1, 5, extendPacket3 0xb90348000001e0⟩,
      ⟨2, 3, extendPacket3 0x3480000⟩,
      ⟨2, 4, extendPacket3 0x4d0000⟩,
      ⟨2, 5, extendPacket3 0x59005900590059000000000000007f⟩,
      ⟨4, 5, extendPacket3 0xd2⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd000d000d000d0012001c0006001f, extendPacket3 0x2d002d002d002d0032002c0033001f, extendPacket3 0x120c120c120c120c06600528140a04c8⟩,
      ⟨extendPacket3 0x6000600060006000c0005001f001c, extendPacket3 0x3a003a003a003a0034002e003f002c, extendPacket3 0x120c120c120c120c06600528140a04c8⟩], [
      ⟨0, 1, extendPacket3 0x34803480348034802a840f408c54114⟩,
      ⟨0, 2, extendPacket3 0x125e125e125e125e000020f50c132058⟩,
      ⟨0, 3, extendPacket3 0x41144114411441140000000004d64422⟩,
      ⟨0, 4, extendPacket3 0x140614061406140600000000000001e0⟩,
      ⟨0, 5, extendPacket3 0x28e028e028e028e00000000000000d2⟩,
      ⟨1, 2, extendPacket3 0x122112211221122101e02048115b21b8⟩,
      ⟨1, 3, extendPacket3 0x411441144114411400004422138c0549⟩,
      ⟨1, 4, extendPacket3 0x4a904a904a904a904a9000000000000⟩,
      ⟨1, 5, extendPacket3 0x5900590059005900b9012200000000⟩,
      ⟨2, 3, extendPacket3 0x260026002600260000000003480000⟩,
      ⟨2, 4, extendPacket3 0x6010000000000ad⟩,
      ⟨2, 5, extendPacket3 0x59005900590059012600000000014d⟩,
      ⟨3, 4, extendPacket3 0x2600260026002600000000000004a9⟩,
      ⟨3, 5, extendPacket3 0x549⟩,
      ⟨4, 5, extendPacket3 0x28e028e028e028e0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 523 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523
