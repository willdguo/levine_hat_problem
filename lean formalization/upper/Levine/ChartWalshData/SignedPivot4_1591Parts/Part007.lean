import Levine.ChartWalshData.SignedPivot4_1591Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1591 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1591 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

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

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x210021002100230061002200330062, 0x760076007600740036007500450054], 6, ![
    ⟨extendPacket2 0x920092009200310092001100510071, extendPacket2 0x5542554255425501554255515f415f11⟩,
    ⟨extendPacket2 0x80008000800080008000800080008, extendPacket2 0x7f807f807f807f807f807f807f807f80⟩,
    ⟨extendPacket2 0x500050005000500070005000920070, extendPacket2 0xa140a140a140a140a440a1455420a44⟩,
    ⟨extendPacket2 0x310031003100b2003100b2003000d2, extendPacket2 0x55015501550155125501551200545f52⟩,
    ⟨extendPacket2 0xc400c400c400c400e400c400c400e4, extendPacket2 0x41484148414841484118414841484118⟩,
    ⟨extendPacket2 0x800080008000800080008000800080, extendPacket2 0x33203320332033203320332033203320⟩], [
    ⟨16, [
      ⟨extendPacket2 0x500050005000390031001100590008, extendPacket2 0x40004000400030008000100030002, extendPacket2 0xa140a140a142a805500550020c16180⟩,
      ⟨extendPacket2 0x310031003100800039000800070023, extendPacket2 0x8000800080020000a000200150029, extendPacket2 0x55005500550033002a801e000a412121⟩,
      ⟨extendPacket2 0x39003900390088000600670022002b, extendPacket2 0xa000a000a002200150019002c002b, extendPacket2 0x2a802a802a804c801e00410a222240a1⟩,
      ⟨extendPacket2 0x5600560056001400230026002a0008, extendPacket2 0x110011001100340029001c002e0002, extendPacket2 0x140a140a140a502821210a0a08a20000⟩,
      ⟨extendPacket2 0x6000600060025002b001100590008, extendPacket2 0x15001500150035002b000100030002, extendPacket2 0x1e001e001e052840a1000000000000⟩,
      ⟨extendPacket2 0x230023002300390031001100590008, extendPacket2 0x290029002900030008000100030002, extendPacket2 0x21212121212100000000000000000000⟩,
      ⟨extendPacket2 0x2b002b002b00390031001100590008, extendPacket2 0x2b002b002b00030008000100030002, extendPacket2 0x40a140a140a100000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x6180618061806e886ba01420088101ab⟩,
      ⟨0, 2, extendPacket2 0x5e005e005e5500142001e203450000⟩,
      ⟨0, 3, extendPacket2 0x1420142014200000142040c20a204120⟩,
      ⟨0, 4, extendPacket2 0x14201420142050281420409c09650000⟩,
      ⟨0, 5, extendPacket2 0x4408440844084120440800002a806180⟩,
      ⟨1, 2, extendPacket2 0xa200a200a2000000a200a2023aa0000⟩,
      ⟨1, 3, extendPacket2 0x92f092f092f0000092f0a2020a020a0⟩,
      ⟨1, 4, extendPacket2 0x6270a200a2003450000⟩,
      ⟨1, 5, extendPacket2 0x20a020a020a02a8020a0000020a020a0⟩,
      ⟨2, 3, extendPacket2 0x1ab00000000⟩,
      ⟨2, 4, extendPacket2 0x5e005e005e00000000004900000000⟩,
      ⟨3, 4, extendPacket2 0x1f500000000⟩,
      ⟨3, 5, extendPacket2 0x78c078c078c0000078c000000000000⟩,
      ⟨4, 5, extendPacket2 0x43840000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x80008000800080008001900690009, extendPacket2 0x200020002000200020003000b0007, extendPacket2 0x2a802a802a801e002a800a4120942a80⟩,
      ⟨extendPacket2 0x120012001200f50012005000f40022, extendPacket2 0x21002100210011002100040018002c, extendPacket2 0x222222222222144122220a1441142222⟩,
      ⟨extendPacket2 0x1a001a001a0026001a00140015002a, extendPacket2 0x2300230023001c002300340031002e, extendPacket2 0x8a208a208a20a0a08a20078212108a2⟩,
      ⟨extendPacket2 0x800080008001700080005001d0009, extendPacket2 0x200020002001d0002003500330007, extendPacket2 0x4b0000002d40a10000⟩], [
      ⟨0, 1, extendPacket2 0x298f298f298f1420298f0a69602b02bc⟩,
      ⟨0, 2, extendPacket2 0x1ab000002ed00000000⟩,
      ⟨0, 3, extendPacket2 0x1ab0000000041340a20⟩,
      ⟨0, 4, extendPacket2 0x11080000004900000000⟩,
      ⟨0, 5, extendPacket2 0x78c078c078c0000078c02ed61802a80⟩,
      ⟨1, 2, extendPacket2 0xa2000000a2000000000⟩,
      ⟨1, 3, extendPacket2 0xa200000000020b420bb⟩,
      ⟨1, 4, extendPacket2 0xc070000000020a00000⟩,
      ⟨1, 5, extendPacket2 0x2fa82fa82fa800002fa8000020a020a0⟩,
      ⟨2, 4, extendPacket2 0x3510000001700000000⟩,
      ⟨2, 5, extendPacket2 0x1700000000⟩,
      ⟨3, 4, extendPacket2 0x1f50000000000140000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x14001400140031000e002e00080088, extendPacket2 0x340034003400010017001e00020022, extendPacket2 0x78007800785500601861802a804c80⟩,
      ⟨extendPacket2 0x1c001c001c002e0014002300120015, extendPacket2 0x3600360036001e0034002900240031, extendPacket2 0x7800780078410a6018212122220c21⟩,
      ⟨extendPacket2 0x1400140014001f000e002b001a001d, extendPacket2 0x3400340034001f0017002b00260033, extendPacket2 0x140a000040a108a240a1⟩], [
      ⟨0, 1, extendPacket2 0x5500632423af224e2cbf⟩,
      ⟨0, 2, extendPacket2 0x57b2000041200a200000⟩,
      ⟨0, 3, extendPacket2 0x55160000000000000000⟩,
      ⟨0, 4, extendPacket2 0x50280018412000004d24⟩,
      ⟨0, 5, extendPacket2 0x4384438443842a802588⟩,
      ⟨1, 2, extendPacket2 0x31b031b031b0000000020a020ef0000⟩,
      ⟨1, 4, extendPacket2 0x4a004a004a0627001820a0000001b0⟩,
      ⟨1, 5, extendPacket2 0xa200a200a200000210b20a020a00528⟩,
      ⟨2, 5, extendPacket2 0xb8b0b8b0b8b00000000000000000000⟩,
      ⟨4, 5, extendPacket2 0x43840018000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x250025002500030025001c00250014, extendPacket2 0x3c003c003c0029003c003600390034, extendPacket2 0x2d002d002d0033002d02a8002d0078⟩,
      ⟨extendPacket2 0x2d002d002d000b002d000d002d001c, extendPacket2 0x3e003e003e002b003e0037003b0036, extendPacket2 0x2d002d002d0033002d02a8002d0078⟩], [
      ⟨0, 1, extendPacket2 0x34503450345030f034901e2210b2110⟩,
      ⟨0, 4, extendPacket2 0x52800000000⟩,
      ⟨0, 5, extendPacket2 0x78c078c078c078c438402a425882588⟩,
      ⟨1, 2, extendPacket2 0x30f030f030f00000046000000000000⟩,
      ⟨1, 3, extendPacket2 0x30f030f030f0016030f0000004f005d⟩,
      ⟨1, 4, extendPacket2 0x4a004a004a0000030f0561004f001b⟩,
      ⟨1, 5, extendPacket2 0xa200a200a2005280528000005280528⟩,
      ⟨2, 5, extendPacket2 0xb8b0b8b0b8b00000000000000000000⟩,
      ⟨3, 5, extendPacket2 0x78c078c078c0000078c000000000000⟩,
      ⟨4, 5, extendPacket2 0x4384000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591
