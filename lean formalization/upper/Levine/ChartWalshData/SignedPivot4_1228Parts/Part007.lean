import Levine.ChartWalshData.SignedPivot4_1228Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1228 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1228 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xb200b200b200b20012001200a70012, 0x1d001d001d001d006c006d00ba0064], 6, ![
    ⟨extendPacket0 0x3100310031003100e10021003100e1, extendPacket0 0x55015501550155017905550555017905⟩,
    ⟨extendPacket0 0xec00ec00ec00ec00240024007a0008, extendPacket0 0x2ba82ba82ba82ba8782878281fa27f80⟩,
    ⟨extendPacket0 0xba00ba00ba00ba0072007200180072, extendPacket0 0x33a233a233a233a2602260227f846022⟩,
    ⟨extendPacket0 0xd800d800d800d800800080002c0024, extendPacket0 0x53845384538453842a102a1007a87828⟩,
    ⟨extendPacket0 0x400040004000400060006000400060, extendPacket0 0x6100610061006100640064006100640⟩,
    ⟨extendPacket0 0xa000a000a000a000c800c800a00080, extendPacket0 0x2a402a402a402a40538053802a402a10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3100310031003100c5002400290008, extendPacket0 0x10001000100010003000200050002, extendPacket0 0x5500550055005500002d28282a802a80⟩,
      ⟨extendPacket0 0x6200620062006200290005002c0024, extendPacket0 0xc000c000c000c0021000300080008, extendPacket0 0x60066006600660062805090902a82828⟩,
      ⟨extendPacket0 0x4c004c004c004c001f0012002200c5, extendPacket0 0x220022002200220037001400160009, extendPacket0 0x1e001e001e001e004c822222222002d⟩,
      ⟨extendPacket0 0x1a001a001a001a002800170016002d, extendPacket0 0x2400240024002400380017001a003b, extendPacket0 0x11221122112211222d0003030a0a0285⟩,
      ⟨extendPacket0 0x2b002b002b002b000c002400290008, extendPacket0 0x25002500250025003a000200050002, extendPacket0 0x48304830483048301e0000000000000⟩,
      ⟨extendPacket0 0x2e002e002e002e00c5002400290008, extendPacket0 0x2e002e002e002e0003000200050002, extendPacket0 0x210c210c210c210c0000000000000000⟩,
      ⟨extendPacket0 0x1f001f001f001f00c5002400290008, extendPacket0 0x2f002f002f002f0003000200050002, extendPacket0 0x4b004b004b004b0000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x125912591259125909b744ca4b382ad7⟩,
      ⟨0, 2, extendPacket0 0x551c551c551c551c0998518320ca0000⟩,
      ⟨0, 3, extendPacket0 0x408b408b408b408b234a0ac811222828⟩,
      ⟨0, 4, extendPacket0 0x2c4201810000091d⟩,
      ⟨0, 5, extendPacket0 0x164816481648164802d5000000000005⟩,
      ⟨1, 2, extendPacket0 0x9e309e309e309e30819703268a30000⟩,
      ⟨1, 3, extendPacket0 0x13561356135613560ae3000019ea02d0⟩,
      ⟨1, 4, extendPacket0 0x6ba26a108c80181⟩,
      ⟨1, 5, extendPacket0 0x2331233123312331002a0000000004c0⟩,
      ⟨2, 4, extendPacket0 0x440000020ca0000⟩,
      ⟨2, 5, extendPacket0 0x8620862086208620181000000000000⟩,
      ⟨3, 4, extendPacket0 0x4400000002a0000⟩,
      ⟨3, 5, extendPacket0 0x25e025e025e025e0181000000000000⟩,
      ⟨4, 5, extendPacket0 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x50005000500050024001b00180013, extendPacket0 0xb000b000b000b0002002d00040025, extendPacket0 0x2828282828282828502808a219800033⟩,
      ⟨extendPacket0 0x160016001600160013001e001d001b, extendPacket0 0x16001600160016000d002e00090027, extendPacket0 0xa0a0a0a0a0a0a0a0330208a10890033⟩,
      ⟨extendPacket0 0x2200220022002200c8000900050013, extendPacket0 0x1c001c001c001c00200039000d0025, extendPacket0 0x22222222222222225280285009090000⟩,
      ⟨extendPacket0 0x5000500050005006c000c00180013, extendPacket0 0xb000b000b000b002a003a00040025, extendPacket0 0x198007800000000⟩], [
      ⟨0, 1, extendPacket0 0x282828282828282878006922494c0a49⟩,
      ⟨0, 2, extendPacket0 0x21b0500210890000⟩,
      ⟨0, 3, extendPacket0 0x1890081800000000⟩,
      ⟨0, 4, extendPacket0 0x2d000000000⟩,
      ⟨0, 5, extendPacket0 0x5b4a02d000000bc8⟩,
      ⟨1, 2, extendPacket0 0x382f382f382f382f2031782a40a1002a⟩,
      ⟨1, 3, extendPacket0 0x1a3b1a3b1a3b1a3b18ba02d019c00000⟩,
      ⟨1, 4, extendPacket0 0x282828282828282800002af800000000⟩,
      ⟨1, 5, extendPacket0 0x998018100000918⟩,
      ⟨2, 3, extendPacket0 0x2a002a002a002a02d00000002a0000⟩,
      ⟨3, 5, extendPacket0 0x2d0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2700270027002700120021000b0001, extendPacket0 0x170017001700170014000100130031, extendPacket0 0x3030303030303032442550000330055⟩,
      ⟨extendPacket0 0x13001300130013000100c800130009, extendPacket0 0x1d001d001d001d0019002000170033, extendPacket0 0x3030303030303034444528000330055⟩,
      ⟨extendPacket0 0x2700270027002700250028000b0001, extendPacket0 0x17001700170017001b003800130031, extendPacket0 0x210c078000000000⟩,
      ⟨extendPacket0 0x27002700270027001e0021000b0001, extendPacket0 0x17001700170017002e000100130031, extendPacket0 0x410a000000000000⟩], [
      ⟨0, 1, extendPacket0 0x181018101810181493c000007c00005⟩,
      ⟨0, 2, extendPacket0 0x4120000001810000⟩,
      ⟨0, 3, extendPacket0 0x1810181018101812802000000000000⟩,
      ⟨0, 4, extendPacket0 0x454a1618074e0918⟩,
      ⟨0, 5, extendPacket0 0x410a571200000000⟩,
      ⟨1, 2, extendPacket0 0x1007100710071007201b0000037b0000⟩,
      ⟨1, 3, extendPacket0 0x12731273127312730ae3000000000000⟩,
      ⟨1, 4, extendPacket0 0x2a189107c00351⟩,
      ⟨1, 5, extendPacket0 0x37b000000000610⟩,
      ⟨2, 3, extendPacket0 0x2a002a002a002a002a000000000000⟩,
      ⟨2, 4, extendPacket0 0x46a000002d00000⟩,
      ⟨2, 5, extendPacket0 0x2a000000000000⟩,
      ⟨3, 4, extendPacket0 0x4400e8900000000⟩,
      ⟨3, 5, extendPacket0 0x18100000000⟩,
      ⟨4, 5, extendPacket0 0x18100000e89⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xc000c000c000c000d002d0062001a, extendPacket0 0x320032003200320023003b00060016, extendPacket0 0x7800780078007805028120c60061122⟩,
      ⟨extendPacket0 0xdd00dd00dd00dd009300d3006c0025, extendPacket0 0x30003000300030005000d00180039, extendPacket0 0x52805280528052801122121201980924⟩,
      ⟨extendPacket0 0xba00ba00ba00ba00b700f7000e0093, extendPacket0 0x40004000400040007000f001e0005, extendPacket0 0x1122112211221122410a001e001e1806⟩,
      ⟨extendPacket0 0x8b008b008b008b000d002d004b001a, extendPacket0 0x50005000500050023003b00030016, extendPacket0 0x44224422442244220000000040a10000⟩,
      ⟨extendPacket0 0xc000c000c000c000d002d0053001a, extendPacket0 0x320032003200320023003b00070016, extendPacket0 0x21210000⟩], [
      ⟨0, 1, extendPacket0 0x41844184418441841122583041841108⟩,
      ⟨0, 2, extendPacket0 0x5536553655365536502840a4604108b6⟩,
      ⟨0, 3, extendPacket0 0xf0800002986⟩,
      ⟨0, 4, extendPacket0 0x7400740074007400000108c0000388e⟩,
      ⟨0, 5, extendPacket0 0x51e051e051e051e5002125c00002986⟩,
      ⟨1, 2, extendPacket0 0x1a111a111a111a11002a581a43f0037b⟩,
      ⟨1, 3, extendPacket0 0x2d0010f0000⟩,
      ⟨1, 4, extendPacket0 0x6c106c106c106c10000081803df0000⟩,
      ⟨1, 5, extendPacket0 0xa400a400a400a4002a081800000000⟩,
      ⟨2, 3, extendPacket0 0xac8008e20b1⟩,
      ⟨2, 4, extendPacket0 0x25e209b⟩,
      ⟨2, 5, extendPacket0 0xa3c0a3c0a3c0a3c0000000000002261⟩,
      ⟨3, 4, extendPacket0 0xe8900000000⟩,
      ⟨3, 5, extendPacket0 0xb4900000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1228 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1228 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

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

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 4 0

def packet1 : Section.Packet :=
  ⟨4, masks 8 4 [0x65006500650065006500650065001200d70014003100a70014003300420042, 0xf800f800f800f800f800f800f80049004a00490078003a00f9004900780038], 6, ![
    ⟨extendPacket1 0x7a007a007a007a007a007a007a00240031009600b200310056008400310031, extendPacket1 0x1fa21fa21fa21fa21fa21fa21fa278285501340a4c225501180a526855015501⟩,
    ⟨extendPacket1 0x3100310031003100310031003100e100d200d50084007a00d50051002c002c, extendPacket1 0x550155015501550155015501550179054a62012952681fa20129534107a807a8⟩,
    ⟨extendPacket1 0x1800180018001800180018001800b200b00034005100180034001200180018, extendPacket1 0x7f847f847f847f847f847f847f844c222a44782c53417f84782c66627f847f84⟩,
    ⟨extendPacket1 0x2c002c002c002c002c002c002c00800020008000b0002c004800b000800080, extendPacket1 0x7a807a807a807a807a807a807a82a1000502a102a4407a879902a442a102a10⟩,
    ⟨extendPacket1 0x6000600060006000600060006000a0008400a00080004000a00080007a0072, extendPacket1 0x6400640064006400640064006402a4052682a402a1006102a402a101fa26022⟩,
    ⟨extendPacket1 0x8800880088008800880088008800c800c800c800c800a800c000c800a800a8, extendPacket1 0x5590559055905590559055905590538053805380538055c02c00538055c055c0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x3100310031003100310031003100c50031009600b20029006200b0001d001d, extendPacket1 0x2000200020002000200020002000300010001000100050005000800030003, extendPacket1 0x5500550055005500550055005500002d5500140a44222a806006224410891089⟩,
      ⟨extendPacket1 0x6200620062006200620062006200b200b0001600b0002c001e001600180018, extendPacket1 0x5000500050005000500050005000400040009000800080009001500040004, extendPacket1 0x6006600660066006600660066006442222440a0a224402a8410a0a0a19801980⟩,
      ⟨extendPacket1 0x29002900290029002900290029009600110022000200220009000f00050005, extendPacket1 0x600060006000600060006000600050009000d00090016001e002700070007, extendPacket1 0x2805280528052805280528052805140a50506600060622222805004b09090909⟩,
      ⟨extendPacket1 0x2c002c002c002c002c002c002c0029009000140004001600150029001d001d, extendPacket1 0x80008000800080008000800080022000c001c0012001a0022002a00030003, extendPacket1 0x52805280528052805280528052828050a14780060600a0a0909280500000000⟩,
      ⟨extendPacket1 0x1a001a001a001a001a001a001a001b0005009600b20029006200b0001d001d, extendPacket1 0x11001100110011001100110011002e00150001000100050005000800030003, extendPacket1 0x186018601860186018601860186048032d000000000000000000000000000000⟩,
      ⟨extendPacket1 0x7000700070007000700070007001f0031009600b20029006200b0001d001d, extendPacket1 0x1b001b001b001b001b001b001b003700010001000100050005000800030003, extendPacket1 0x4b004b004b004b004b004b004b300300000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x188f188f188f188f188f188f188f585c0858000042714b380000004f11c611c4⟩,
      ⟨0, 2, extendPacket1 0x681768176817681768176817681734f825da5400000020ca000f320018511851⟩,
      ⟨0, 3, extendPacket1 0x63b063b063b063b063b063b063b40a1505c1e0f044f11220d4738a100000000⟩,
      ⟨0, 4, extendPacket1 0x1e2a1e2a1e2a1e2a1e2a1e2a1e2a38a10580320040a100000000002a00000000⟩,
      ⟨0, 5, extendPacket1 0x50020000000000000000280d004f00000000⟩,
      ⟨1, 2, extendPacket1 0x608f608f608f608f608f608f608f18f800000000000068a3280d309f08d808d8⟩,
      ⟨1, 3, extendPacket1 0x11f011f011f011f011f011f011f0a8b0a8800002ad219ea0d47189d00000000⟩,
      ⟨1, 4, extendPacket1 0x45f045f045f045f045f045f045f0a8b000000000ac608c8000f000000000000⟩,
      ⟨1, 5, extendPacket1 0x500000000000000000111000000000000⟩,
      ⟨2, 3, extendPacket1 0x2a005e000000000000644f087100000000⟩,
      ⟨2, 4, extendPacket1 0x2a28024a00000020ca280d002a00000000⟩,
      ⟨2, 5, extendPacket1 0x201600000000⟩,
      ⟨3, 4, extendPacket1 0x24e024e024e024e024e024e024e0000000000002289002a00000a8b00000000⟩,
      ⟨3, 5, extendPacket1 0x81400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2b002b002b002b002b002b002b00240062000200060018002a001200290029, extendPacket1 0x13001300130013001300130013000100060015001b0004000d000400050005, extendPacket1 0x40a140a140a140a140a140a140a1282860064224060619800186606002850285⟩,
      ⟨extendPacket1 0x200020002000200020002000200160014001d002b001d0021000400b000b0, extendPacket1 0x15001500150015001500150015000d001c0022002500090026001100240024, extendPacket1 0x60606060606060606060606060600a0a780040a1048310890505606022442244⟩,
      ⟨extendPacket1 0x2e002e002e002e002e002e002e00120025002900290005000b001200190019, extendPacket1 0x1d001d001d001d001d001d001d0014001d0026002c000d002b000400290029, extendPacket1 0x208a208a208a208a208a208a208a222209240285028509090483000020c120c1⟩,
      ⟨extendPacket1 0x1f001f001f001f001f001f001f0024001a000200060018002a001200290029, extendPacket1 0x1f001f001f001f001f001f001f000100220015001b0004000d000400050005, extendPacket1 0x4b004b004b004b004b004b004b000011220000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x56a056a056a056a056a056a056a09f01950000006d2490c0c73000002d002d0⟩,
      ⟨0, 2, extendPacket1 0x30fa115648f50dbf10892827427121952197⟩,
      ⟨0, 3, extendPacket1 0x351035103510351035103510351002a11080a84044f00000d482802014f014d⟩,
      ⟨0, 4, extendPacket1 0x7240724072407240724072407242802112200000402000000004a6500000000⟩,
      ⟨0, 5, extendPacket1 0x3511108000005830000245b0000014f014d⟩,
      ⟨1, 2, extendPacket1 0x408b408b408b408b408b408b408b18f8202e48f5033640a10d4700001b001b00⟩,
      ⟨1, 3, extendPacket1 0x11f011f011f011f011f011f011f000040a10b0a081619c0018100000b470b45⟩,
      ⟨1, 4, extendPacket1 0x540054005400540054005400540000040a1002a0ac600000000000000000000⟩,
      ⟨1, 5, extendPacket1 0x2a002a03510000011e000013161314⟩,
      ⟨2, 3, extendPacket1 0x20b020b020b020b020b020b020b0002a20040a8b0997002a018e0000220a220a⟩,
      ⟨2, 4, extendPacket1 0x2a20044a0f000000000000228900000000⟩,
      ⟨2, 5, extendPacket1 0x48df000000000c56000000ce00cc⟩,
      ⟨3, 4, extendPacket1 0x2640264026402640264026402640a8b00000a84004d00000000000000000000⟩,
      ⟨3, 5, extendPacket1 0xb0501cc00000cc6000000ce00cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x180018001800180018001800180004002b000b001d000b0023002600280028, extendPacket1 0x400040004000400040004000400190023002b002600130013000d00280028, extendPacket1 0x1980198019801980198019801980007840a10891108900330303060619801980⟩,
      ⟨extendPacket1 0x1d001d001d001d001d001d001d006c004c001f001f00130017002200040004, extendPacket1 0xa000a000a000a000a000a000a002900300037002f00170017001c002a002a, extendPacket1 0x1089108910891089108910891089019801e020c1304800330303060618181818⟩,
      ⟨extendPacket1 0x5000500050005000500050005004c002e00090019000b00230026001c001c, extendPacket1 0xe000e000e000e000e000e000e00310036003e003400130013000d002e002e, extendPacket1 0x90909090909090909090909090901e0410a285020c100000000000001980198⟩,
      ⟨extendPacket1 0x180018001800180018001800180004001f000b001d000b0023002600280028, extendPacket1 0x400040004000400040004000400190037002b002600130013000d00280028, extendPacket1 0x4b0000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x5804580458045804580458045804000052d20000108907c00000000000000000⟩,
      ⟨0, 2, extendPacket1 0x51a951a951a951a951a951a951a9000001810000000001812802040200000000⟩,
      ⟨0, 3, extendPacket1 0x19901990199019901990199019900aa100002add205900000000081400000000⟩,
      ⟨0, 4, extendPacket1 0xa8b01ab02d00000070e280d0ac400000000⟩,
      ⟨0, 5, extendPacket1 0x2a028e0000000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x181018101810181018101810181000040a101810181037b0111000013d813d8⟩,
      ⟨1, 3, extendPacket1 0xb0a000001813a5b0000000000000ac60ac4⟩,
      ⟨1, 4, extendPacket1 0xb0a587001810ac607c00000000000000000⟩,
      ⟨1, 5, extendPacket1 0x1810000018100000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x2a002a002a002a002a002a002a00000000085b000000000000000002d002d0⟩,
      ⟨2, 4, extendPacket1 0x8720000018102d00e19040200000000⟩,
      ⟨2, 5, extendPacket1 0x181000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x2d000000854228900000000004f00000000⟩,
      ⟨3, 5, extendPacket1 0x2d000000181000000000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x2d001810181018100000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1228 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1228 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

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

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x350075, 0x490049], 6, ![
    ⟨extendPacket2 0xb200b2, extendPacket2 0x4c224c22⟩,
    ⟨extendPacket2 0x5100f1, extendPacket2 0x53417901⟩,
    ⟨extendPacket2 0xb000d8, extendPacket2 0x2a445384⟩,
    ⟨extendPacket2 0x240024, extendPacket2 0x78287828⟩,
    ⟨extendPacket2 0x800068, extendPacket2 0x2a1079c0⟩,
    ⟨extendPacket2 0xc80080, extendPacket2 0x53802a10⟩], [
    ⟨16, [
      ⟨extendPacket2 0x960029, extendPacket2 0x90006, extendPacket2 0x140a2a80⟩,
      ⟨extendPacket2 0x160024, extendPacket2 0x190008, extendPacket2 0x12125028⟩,
      ⟨extendPacket2 0x14000d, extendPacket2 0x1c000e, extendPacket2 0x60181089⟩,
      ⟨extendPacket2 0xc8002b, extendPacket2 0x200013, extendPacket2 0x52804803⟩,
      ⟨extendPacket2 0x2b00b0, extendPacket2 0x230014, extendPacket2 0x4832244⟩,
      ⟨extendPacket2 0xf0002, extendPacket2 0x2b0015, extendPacket2 0x30030066⟩], [
      ⟨0, 1, extendPacket2 0x44cc497b⟩,
      ⟨0, 2, extendPacket2 0x60f8091e⟩,
      ⟨0, 3, extendPacket2 0x148b4065⟩,
      ⟨0, 4, extendPacket2 0x2bf4065⟩,
      ⟨0, 5, extendPacket2 0x44890000⟩,
      ⟨1, 2, extendPacket2 0x28021b83⟩,
      ⟨1, 3, extendPacket2 0x5297016f⟩,
      ⟨1, 4, extendPacket2 0x5acc2983⟩,
      ⟨1, 5, extendPacket2 0x2d00000⟩,
      ⟨2, 3, extendPacket2 0x2a01ab⟩,
      ⟨2, 4, extendPacket2 0x20590b0a⟩,
      ⟨2, 5, extendPacket2 0x20590000⟩,
      ⟨3, 4, extendPacket2 0x2a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb200b2, extendPacket2 0x10001, extendPacket2 0x44224422⟩,
      ⟨extendPacket2 0xb0000f, extendPacket2 0x4001b, extendPacket2 0x22443003⟩,
      ⟨extendPacket2 0x20026, extendPacket2 0x5001d, extendPacket2 0x6601e00⟩,
      ⟨extendPacket2 0x24001b, extendPacket2 0x80027, extendPacket2 0x78004830⟩,
      ⟨extendPacket2 0x260019, extendPacket2 0xd0032, extendPacket2 0x18062211⟩], [
      ⟨0, 1, extendPacket2 0x2d02073⟩,
      ⟨0, 2, extendPacket2 0x4c970428⟩,
      ⟨0, 3, extendPacket2 0x50020402⟩,
      ⟨0, 4, extendPacket2 0x402⟩,
      ⟨0, 5, extendPacket2 0x4271⟩,
      ⟨1, 2, extendPacket2 0x50025b08⟩,
      ⟨1, 3, extendPacket2 0x2947⟩,
      ⟨1, 4, extendPacket2 0x91e⟩,
      ⟨1, 5, extendPacket2 0x2947⟩,
      ⟨2, 3, extendPacket2 0x20360351⟩,
      ⟨2, 4, extendPacket2 0xb0a⟩,
      ⟨2, 5, extendPacket2 0x351⟩,
      ⟨4, 5, extendPacket2 0x214⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xc5004c, extendPacket2 0xe0018, extendPacket2 0x2d01e0⟩,
      ⟨extendPacket2 0x290016, extendPacket2 0x260029, extendPacket2 0x28051818⟩,
      ⟨extendPacket2 0x190014, extendPacket2 0x32003c, extendPacket2 0x8910078⟩,
      ⟨extendPacket2 0x6c006a, extendPacket2 0x380005, extendPacket2 0x1981980⟩,
      ⟨extendPacket2 0x53004c, extendPacket2 0x70018, extendPacket2 0x21210000⟩], [
      ⟨0, 1, extendPacket2 0x2951108⟩,
      ⟨0, 2, extendPacket2 0x28280000⟩,
      ⟨0, 3, extendPacket2 0x40a1104d⟩,
      ⟨0, 4, extendPacket2 0xaa108b5⟩,
      ⟨0, 5, extendPacket2 0x41200871⟩,
      ⟨1, 2, extendPacket2 0xa8b1108⟩,
      ⟨1, 3, extendPacket2 0x425b1816⟩,
      ⟨1, 4, extendPacket2 0x99f091e⟩,
      ⟨1, 5, extendPacket2 0x43da1108⟩,
      ⟨2, 3, extendPacket2 0x6f01ab⟩,
      ⟨2, 4, extendPacket2 0x2d0⟩,
      ⟨2, 5, extendPacket2 0x234d09da⟩,
      ⟨3, 4, extendPacket2 0x2bf002a⟩,
      ⟨3, 5, extendPacket2 0x1ab0000⟩,
      ⟨4, 5, extendPacket2 0x2d0⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x7500f1, extendPacket2 0xa0002, extendPacket2 0x9097800⟩,
      ⟨extendPacket2 0x770043, extendPacket2 0xf0003, extendPacket2 0x9093003⟩,
      ⟨extendPacket2 0x750067, extendPacket2 0xa000b, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x114d2828⟩,
      ⟨0, 2, extendPacket2 0x8710000⟩,
      ⟨0, 3, extendPacket2 0x10895002⟩,
      ⟨1, 2, extendPacket2 0x1810000⟩,
      ⟨1, 3, extendPacket2 0x871⟩,
      ⟨2, 3, extendPacket2 0x2a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228
