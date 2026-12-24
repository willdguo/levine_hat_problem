import Levine.ChartWalshData.SignedPivot4_4699Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4699 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4699 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4699 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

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

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x37003700de00b100c2005100d700d6], 7, ![
    ⟨extendPacket2 0x110011003900e2003100a200310071, extendPacket2 0x554155412b8137025401232254014021⟩,
    ⟨extendPacket2 0xe200e200ea00d400f400f400a200a2, extendPacket2 0x37023702488228482908290823222322⟩,
    ⟨extendPacket2 0x8000800f400080008000800080008, extendPacket2 0x7f807f8029087f807f807f807f807f80⟩,
    ⟨extendPacket2 0x8000800088001100c0003100c000c0, extendPacket2 0x440444043b8455415024540150245024⟩,
    ⟨extendPacket2 0xd400d4002000a00020002000200020, extendPacket2 0x28482848014045440140014001400140⟩,
    ⟨extendPacket2 0x4000400048004000a2008000f400f4, extendPacket2 0x142014206ba014202322440429082908⟩,
    ⟨extendPacket2 0xb000b00090009000d000d000900090, extendPacket2 0x45504550441044105030503044104410⟩], [
    ⟨16, [
      ⟨extendPacket2 0x110011009100a00011000800080013, extendPacket2 0x1000100190010001100040004000b, extendPacket2 0x14411441114444444141550034803300⟩,
      ⟨extendPacket2 0x91009100a200a200a2001100110028, extendPacket2 0x90009002200210020001800110014, extendPacket2 0x11441144222222222222550055007800⟩,
      ⟨extendPacket2 0x45004500130048009b004700420027, extendPacket2 0x190019002b00240025001b001a0023, extendPacket2 0x90909093003618008a2004b60064209⟩,
      ⟨extendPacket2 0xa200a2000d00020047004f004a0045, extendPacket2 0x220022002d00310033001f001e0029, extendPacket2 0x22222222028506604b4b004b01860909⟩,
      ⟨extendPacket2 0x220022000a000a004f000800080013, extendPacket2 0x2a002a003a0035003700040004000b, extendPacket2 0x606060601e00186208a000000000000⟩,
      ⟨extendPacket2 0x140014009100a00011000800080013, extendPacket2 0x38003800190010001100040004000b, extendPacket2 0x28282828000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x40cc40cc03ef000075c10bc045e820ad⟩,
      ⟨0, 2, extendPacket2 0x225208a034809421414483a⟩,
      ⟨0, 3, extendPacket2 0x57d057d2208000000000000442210a3⟩,
      ⟨0, 4, extendPacket2 0xc3f0c3f01ca07ff14140000141440b2⟩,
      ⟨0, 5, extendPacket2 0x40cc40cc0000210d40a30000000040b2⟩,
      ⟨1, 2, extendPacket2 0x2fcb034825f7695d⟩,
      ⟨1, 3, extendPacket2 0x630e630e515b000010a3000021403361⟩,
      ⟨1, 4, extendPacket2 0x21402140016d000021400000220820ad⟩,
      ⟨1, 5, extendPacket2 0x5240524000020c70974000000000a2d⟩,
      ⟨2, 3, extendPacket2 0xa700000000554b04b7182b⟩,
      ⟨2, 4, extendPacket2 0x40950e8b554b0282180c⟩,
      ⟨2, 5, extendPacket2 0x91b091b000041120974000000000942⟩,
      ⟨3, 4, extendPacket2 0x1004000010a3000000000000⟩,
      ⟨3, 5, extendPacket2 0x503650365036000000000000000001ca⟩,
      ⟨4, 5, extendPacket2 0x4ee04ee016d04b701fc000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x80008007c00110008002800a2004d, extendPacket2 0x40004000c0008000400140002002d, extendPacket2 0x78007800120c414107801e0022224209⟩,
      ⟨extendPacket2 0x270027009b001900050022009b000f, extendPacket2 0x1300130023000c000b002100070037, extendPacket2 0x4803480308a220c10505060608a22409⟩,
      ⟨extendPacket2 0x2f002f00bc0042000d001300050043, extendPacket2 0x17001700240011000f002900290043, extendPacket2 0x3003300302a860060285300328052211⟩,
      ⟨extendPacket2 0x80008002a004a00080045000d0021, extendPacket2 0x40004002a00150004002a002d0049, extendPacket2 0x180601860000280502854411⟩], [
      ⟨0, 1, extendPacket2 0x73f473f4403229851414214023c20000⟩,
      ⟨0, 2, extendPacket2 0x4b554b550000499a07c9175c114f0000⟩,
      ⟨0, 3, extendPacket2 0xbc021400000054f14320000⟩,
      ⟨0, 4, extendPacket2 0x50365036000021400000220800000027⟩,
      ⟨0, 5, extendPacket2 0x437a0000000007cd000040b2⟩,
      ⟨1, 2, extendPacket2 0x91b091b00002140028209420be62208⟩,
      ⟨1, 3, extendPacket2 0x11ce000010a30dc722080348⟩,
      ⟨1, 4, extendPacket2 0x214021400000000000002802000020ad⟩,
      ⟨1, 5, extendPacket2 0x16d000009740dc7214020ad⟩,
      ⟨1, 6, extendPacket2 0x2698⟩,
      ⟨2, 3, extendPacket2 0x11ce409507ff14141c9c0000⟩,
      ⟨2, 4, extendPacket2 0x9420942000040950000141400000c18⟩,
      ⟨2, 5, extendPacket2 0x16d0000097400000bc00612⟩,
      ⟨2, 6, extendPacket2 0x4405⟩,
      ⟨3, 5, extendPacket2 0x1004000000001414000001ca⟩,
      ⟨3, 6, extendPacket2 0x490⟩,
      ⟨4, 5, extendPacket2 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4d004d001e0008002800a200280008, extendPacket2 0x1d001d000600040014000100140004, extendPacket2 0x2850285208a78002a8022222a803300⟩,
      ⟨extendPacket2 0x50005002700270014001900190091, extendPacket2 0x3900390007000b001a001c00150019, extendPacket2 0x2d002d0a0a4803282820c120c11144⟩,
      ⟨extendPacket2 0x1c001c0019002f001c004d00470042, extendPacket2 0x3c003c0011000f001e002e0033001a, extendPacket2 0x2a802a82a80300302a802850a0a2244⟩,
      ⟨extendPacket2 0x4d004d001e000800280002004f0008, extendPacket2 0x1d001d000600040014003100370004, extendPacket2 0x66004b0000⟩], [
      ⟨0, 1, extendPacket2 0x46a046a023c238a11414000026990000⟩,
      ⟨0, 2, extendPacket2 0x8d108d1220841120000277508880000⟩,
      ⟨0, 3, extendPacket2 0x1124000023f000001084⟩,
      ⟨0, 4, extendPacket2 0x88808882a80000000002172000001ca⟩,
      ⟨0, 5, extendPacket2 0x45b145b100000000000007ff04910000⟩,
      ⟨1, 2, extendPacket2 0x9e548502fcb028206133361⟩,
      ⟨1, 3, extendPacket2 0x45b145b10000280238a104850000328c⟩,
      ⟨1, 4, extendPacket2 0x3482140⟩,
      ⟨1, 5, extendPacket2 0x311031100000000097404850bc00000⟩,
      ⟨2, 3, extendPacket2 0x52405240000415f0282141400001169⟩,
      ⟨2, 4, extendPacket2 0x59005900000000000001ca0a0a1206⟩,
      ⟨2, 5, extendPacket2 0x4b704b700000000097404850c190000⟩,
      ⟨2, 6, extendPacket2 0x142600000000⟩,
      ⟨3, 4, extendPacket2 0x54f00000000⟩,
      ⟨3, 5, extendPacket2 0x40954095000000000000048500000000⟩,
      ⟨3, 6, extendPacket2 0x142600000000⟩,
      ⟨4, 5, extendPacket2 0x54f09420000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a002a0007007c0019009b0014001b, extendPacket2 0x2e002e001700160015000d0038000f, extendPacket2 0x10a410a40942120c2a8008a250280483⟩,
      ⟨extendPacket2 0xd000d004200130025002a0025002f, extendPacket2 0x3d003d001a0039001b002500390027, extendPacket2 0x10a410a44242122128051806002d0483⟩,
      ⟨extendPacket2 0x2a002a00480025002d007c002d001b, extendPacket2 0x2e002e0020003a001f0026003d000f, extendPacket2 0x4b00002d0285120c50050000⟩,
      ⟨extendPacket2 0x2a002a0007007c0019002c0014001b, extendPacket2 0x2e002e00170016001500460038000f, extendPacket2 0x2a800000000⟩], [
      ⟨0, 1, extendPacket2 0x52b452b402821711000002b000004178⟩,
      ⟨0, 2, extendPacket2 0x282028200001221115f0485415f114e⟩,
      ⟨0, 3, extendPacket2 0x52405240348122114220032143210a3⟩,
      ⟨0, 4, extendPacket2 0x11301130034830290000000000000000⟩,
      ⟨0, 5, extendPacket2 0x52405240bc0122101fc060701ca0027⟩,
      ⟨0, 6, extendPacket2 0x122100000000⟩,
      ⟨1, 2, extendPacket2 0x409540950942004d2a80169600005011⟩,
      ⟨1, 3, extendPacket2 0x52405244032004d28020942000010a3⟩,
      ⟨1, 4, extendPacket2 0x409521400000000000000000⟩,
      ⟨1, 5, extendPacket2 0x5240524409504fa00000c0d00000027⟩,
      ⟨1, 6, extendPacket2 0x1ca00000000⟩,
      ⟨2, 3, extendPacket2 0x169601ca14140490⟩,
      ⟨2, 4, extendPacket2 0x19301930942004d0000000000000000⟩,
      ⟨2, 5, extendPacket2 0x490⟩,
      ⟨2, 6, extendPacket2 0x1ca00000000⟩,
      ⟨3, 4, extendPacket2 0x4b704b701ca10ee0000000000000000⟩,
      ⟨4, 5, extendPacket2 0x4b704b70000004d0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699
