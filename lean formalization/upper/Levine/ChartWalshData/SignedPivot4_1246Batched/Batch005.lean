import Levine.ChartWalshData.SignedPivot4_1246Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1246 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1246 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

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

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 8 3 [0xed00ed009c0011009d001200c300c2], 7, ![
    ⟨extendPacket4 0x72007200b1006200f2002100b10031, extendPacket4 0x602260222f0160261a2255052f015501⟩,
    ⟨extendPacket4 0x31003100f200240031002400240024, extendPacket4 0x550155011a2278285501782878287828⟩,
    ⟨extendPacket4 0x24002400a4008800a4008800080008, extendPacket4 0x7828782802280580022805807f807f80⟩,
    ⟨extendPacket4 0x100010009000310090007200100010, extendPacket4 0x400047a0455017a04602200040004⟩,
    ⟨extendPacket4 0xc000c0004000c0004000c000c000c0, extendPacket4 0x7c107c1006107c1006107c107c107c10⟩,
    ⟨extendPacket4 0x600060006000e0006000e000720072, extendPacket4 0x640064006407c4006407c4060226022⟩,
    ⟨extendPacket4 0x880088008800800088008000e000e0, extendPacket4 0x580058005807a0005807a007c407c40⟩], [
    ⟨16, [
      ⟨extendPacket4 0x310031006200620031002400240015, extendPacket4 0x20002000a00010002000200020003, extendPacket4 0x55005500600660065500282850280909⟩,
      ⟨extendPacket4 0x240024002300150007004c002c0008, extendPacket4 0x400040023000a0027002600060004, extendPacket4 0x2828282811222828034801e002a81980⟩,
      ⟨extendPacket4 0x6200620084006c0002001a0018001d, extendPacket4 0x90009003400160029002c000c0007, extendPacket4 0x60066006007801980660198019801089⟩,
      ⟨extendPacket4 0x2100210001001b0011001f00270015, extendPacket4 0xa000a0039001d0032002f00330003, extendPacket4 0x505050511444830505030484b000000⟩,
      ⟨extendPacket4 0x4600460014000a0084002400240015, extendPacket4 0xd000d003c00250034000200020003, extendPacket4 0x18061806601801860078000000000000⟩,
      ⟨extendPacket4 0x50005006200620031002400240015, extendPacket4 0xe000e000a00010002000200020003, extendPacket4 0x2d002d000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x5028502803de3a7143f0782a68f21980⟩,
      ⟨0, 2, extendPacket4 0x28022802227043f6102d000003000181⟩,
      ⟨0, 3, extendPacket4 0x2030203003de7258427146a000000000⟩,
      ⟨0, 4, extendPacket4 0x2184427106a5000003000000⟩,
      ⟨0, 5, extendPacket4 0x225a000600000a582b280000⟩,
      ⟨1, 2, extendPacket4 0x1019101902750bd911ac29a919aa08d8⟩,
      ⟨1, 3, extendPacket4 0x5552555270070a5800006a5918010000⟩,
      ⟨1, 4, extendPacket4 0x102c0a58525c000048030000⟩,
      ⟨1, 5, extendPacket4 0x2a0000570c282860010000⟩,
      ⟨2, 3, extendPacket4 0x8180818425b00000000018101810000⟩,
      ⟨2, 4, extendPacket4 0x181025e000000000000⟩,
      ⟨2, 5, extendPacket4 0x27501810000000000000000⟩,
      ⟨3, 4, extendPacket4 0x44d50a580000000000000000⟩,
      ⟨3, 5, extendPacket4 0x44d5000004d104d100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x150015001500240005000500080005, extendPacket4 0x6000600050002000e00030004000b, extendPacket4 0x28282828090928282828090933000909⟩,
      ⟨extendPacket4 0x1200120003002a0016001b00030018, extendPacket4 0x210021001300150015001d0031000c, extendPacket4 0x22222222030308a20a0a480333001980⟩,
      ⟨extendPacket4 0x2600260016000e0022001e0008000d, extendPacket4 0x2d002d001600170019001e0004000f, extendPacket4 0xa0a0a0a0a0a208a2222410a00001089⟩], [
      ⟨0, 1, extendPacket4 0x701870180bf3182b1cd00e8910f21980⟩,
      ⟨0, 2, extendPacket4 0x782a782a01ab2720002a17092b020181⟩,
      ⟨0, 3, extendPacket4 0x401b401b000013d83a5b518300000000⟩,
      ⟨0, 4, extendPacket4 0x18126a10e890e892b020000⟩,
      ⟨0, 5, extendPacket4 0x2030203000000000000000002b280000⟩,
      ⟨1, 2, extendPacket4 0x4cf84cf8025f0e89002a1259180108d8⟩,
      ⟨1, 3, extendPacket4 0x44ca44ca0000000034d25a5a00000000⟩,
      ⟨1, 4, extendPacket4 0x82d0e8900000e8918010000⟩,
      ⟨1, 5, extendPacket4 0x18010000⟩,
      ⟨2, 3, extendPacket4 0x818081800000000225a000000000000⟩,
      ⟨2, 4, extendPacket4 0x2a0000002a0f0800000000⟩,
      ⟨2, 5, extendPacket4 0xe890e89000000000000000000000000⟩,
      ⟨3, 4, extendPacket4 0x268b000000000000⟩,
      ⟨3, 5, extendPacket4 0x6910691000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2300230021003100270001000b0011, extendPacket4 0x230023000900080017003100350051, extendPacket4 0x3030303050555000303111104831111⟩,
      ⟨extendPacket4 0x700070022002e00130004002f0028, extendPacket4 0x270027001a0027001b003200370054, extendPacket4 0x3030303060661800303181804831980⟩,
      ⟨extendPacket4 0x2300230017001f00270025000b0019, extendPacket4 0x230023002f002f0017003300350055, extendPacket4 0x30334800000090900000891⟩], [
      ⟨0, 1, extendPacket4 0x50285028257f00000000170925a10000⟩,
      ⟨0, 2, extendPacket4 0x500250020bf342710806000000001589⟩,
      ⟨0, 3, extendPacket4 0x68e31a8002a000000000000⟩,
      ⟨0, 4, extendPacket4 0x68e000000000a5800000d88⟩,
      ⟨0, 5, extendPacket4 0x18146a00000000028280000⟩,
      ⟨1, 2, extendPacket4 0x4561456108070a720181000001810000⟩,
      ⟨1, 3, extendPacket4 0x200543f00181000000000000⟩,
      ⟨1, 4, extendPacket4 0x68e0000000004d100000000⟩,
      ⟨1, 5, extendPacket4 0x68e16a20000000028020000⟩,
      ⟨2, 3, extendPacket4 0x13d80a72000000000000⟩,
      ⟨2, 4, extendPacket4 0x550⟩,
      ⟨2, 5, extendPacket4 0x691069100000f080000000000000000⟩,
      ⟨3, 4, extendPacket4 0x68e00000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1246 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246

namespace Levine.ChartWalshPrice.SignedPivot4_1246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1246 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1246
