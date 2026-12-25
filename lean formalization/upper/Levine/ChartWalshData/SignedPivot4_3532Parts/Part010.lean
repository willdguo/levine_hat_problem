import Levine.ChartWalshData.SignedPivot4_3532Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 3532 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0xe800e800e400e9], 7, ![
    ⟨extendPacket5 0x7100710071002a, extendPacket5 0x5401540154011982⟩,
    ⟨extendPacket5 0x2a002a00b2003c, extendPacket5 0x1982198260120788⟩,
    ⟨extendPacket5 0x3c003c00080079, extendPacket5 0x78807887f802b81⟩,
    ⟨extendPacket5 0x88008800100088, extendPacket5 0x7984798400147984⟩,
    ⟨extendPacket5 0x98009800340098, extendPacket5 0x7990799078087990⟩,
    ⟨extendPacket5 0x60006000600060, extendPacket5 0x140014001400140⟩,
    ⟨extendPacket5 0xc000c000c000c0, extendPacket5 0x720072007200720⟩], [
    ⟨16, [
      ⟨extendPacket5 0xa200a200a2002a, extendPacket5 0xa000a000a0001, extendPacket5 0x6006600660061980⟩,
      ⟨extendPacket5 0x300030045003c, extendPacket5 0x53005300110002, extendPacket5 0x2211221124090780⟩,
      ⟨extendPacket5 0x64006400860053, extendPacket5 0x54005400120005, extendPacket5 0x6018601818183003⟩,
      ⟨extendPacket5 0x15001500960006, extendPacket5 0x550055001a001b, extendPacket5 0x2409240918060606⟩,
      ⟨extendPacket5 0xa000a0000b0069, extendPacket5 0x6000600047001c, extendPacket5 0x660066044112805⟩,
      ⟨extendPacket5 0x2000200a2002a, extendPacket5 0x6a006a000a0001, extendPacket5 0x66006600000000⟩], [
      ⟨0, 1, extendPacket5 0x10891089409d0557⟩,
      ⟨0, 2, extendPacket5 0x569d569d2d431ab7⟩,
      ⟨0, 3, extendPacket5 0x5002500214280817⟩,
      ⟨0, 4, extendPacket5 0x443c443c0c292802⟩,
      ⟨0, 5, extendPacket5 0x143e143e00000000⟩,
      ⟨0, 6, extendPacket5 0x5002500205410000⟩,
      ⟨1, 2, extendPacket5 0x12a112a1443c0000⟩,
      ⟨1, 3, extendPacket5 0x7088708860010e16⟩,
      ⟨1, 4, extendPacket5 0x20142014208a0ca0⟩,
      ⟨1, 5, extendPacket5 0x11f711f700000000⟩,
      ⟨1, 6, extendPacket5 0x11f711f7409d0000⟩,
      ⟨2, 3, extendPacket5 0xc292015⟩,
      ⟨2, 4, extendPacket5 0x2b602b6000022a3⟩,
      ⟨2, 5, extendPacket5 0x2b602b600000000⟩,
      ⟨3, 4, extendPacket5 0x208a208a00160000⟩,
      ⟨3, 5, extendPacket5 0x17e017e00000000⟩,
      ⟨3, 6, extendPacket5 0x21f421f400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2a002a00190016, extendPacket5 0x2000200250003, extendPacket5 0x198019802a801e00⟩,
      ⟨extendPacket5 0x3c003c0062006f, extendPacket5 0x40004004a0007, extendPacket5 0x780078006060483⟩,
      ⟨extendPacket5 0x6700670013004a, extendPacket5 0x70007004b0021, extendPacket5 0x48034803300310c2⟩,
      ⟨extendPacket5 0x610061006a0019, extendPacket5 0x190019004e0024, extendPacket5 0x5005500518060a41⟩,
      ⟨extendPacket5 0x60006001b0016, extendPacket5 0x1e001e004f0003, extendPacket5 0x606060604830000⟩], [
      ⟨0, 1, extendPacket5 0xc3f0c3f00001ab7⟩,
      ⟨0, 2, extendPacket5 0x401540151b4109f7⟩,
      ⟨0, 3, extendPacket5 0x54b554b5442a0000⟩,
      ⟨0, 4, extendPacket5 0x408b408b00000000⟩,
      ⟨0, 5, extendPacket5 0x442a197e⟩,
      ⟨0, 6, extendPacket5 0x45ca0000⟩,
      ⟨1, 2, extendPacket5 0xb400b402ab40601⟩,
      ⟨1, 3, extendPacket5 0x609f609f60010000⟩,
      ⟨1, 4, extendPacket5 0x3003300300000000⟩,
      ⟨1, 5, extendPacket5 0x600102b6⟩,
      ⟨1, 6, extendPacket5 0x60010000⟩,
      ⟨2, 3, extendPacket5 0x2b602b60e9f0000⟩,
      ⟨2, 4, extendPacket5 0x601060100000000⟩,
      ⟨2, 5, extendPacket5 0xe89017f⟩,
      ⟨2, 6, extendPacket5 0xe890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4a004a001800a2, extendPacket5 0x220022000c0009, extendPacket5 0x10c210c252806006⟩,
      ⟨extendPacket5 0x5c005c001100f1, extendPacket5 0x2400240021000c, extendPacket5 0x4c804c855005005⟩,
      ⟨extendPacket5 0x1000100010066, extendPacket5 0x3900390029003b, extendPacket5 0x1441144105051806⟩,
      ⟨extendPacket5 0x17001700090009, extendPacket5 0x3f003f002d003c, extendPacket5 0x4b004b02852805⟩], [
      ⟨0, 1, extendPacket5 0x1017101764a01016⟩,
      ⟨0, 2, extendPacket5 0x429042932a33814⟩,
      ⟨0, 3, extendPacket5 0x50026001⟩,
      ⟨0, 4, extendPacket5 0x3003⟩,
      ⟨0, 5, extendPacket5 0x50021016⟩,
      ⟨1, 2, extendPacket5 0x9e009e443c0000⟩,
      ⟨1, 3, extendPacket5 0x30033003000002b6⟩,
      ⟨1, 4, extendPacket5 0x3003300300000aa1⟩,
      ⟨2, 3, extendPacket5 0x4290429055742a2⟩,
      ⟨2, 4, extendPacket5 0x4290429000022a3⟩,
      ⟨2, 5, extendPacket5 0x2a02015⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x66006600340045, extendPacket5 0x3e003e00100006, extendPacket5 0x140a140a78002409⟩,
      ⟨extendPacket5 0x620062003c0062, extendPacket5 0x4a004a00140049, extendPacket5 0x2424242407804422⟩,
      ⟨extendPacket5 0x1300130068000b, extendPacket5 0x4b004b00240055, extendPacket5 0x300330034c804803⟩,
      ⟨extendPacket5 0x5000500030014, extendPacket5 0x4d004d0043006a, extendPacket5 0x2d002d33002828⟩], [
      ⟨0, 1, extendPacket5 0x4b704b770880601⟩,
      ⟨0, 2, extendPacket5 0x429042953420817⟩,
      ⟨0, 3, extendPacket5 0x34b434b400002802⟩,
      ⟨0, 4, extendPacket5 0x2802⟩,
      ⟨0, 5, extendPacket5 0x143e143e442a0888⟩,
      ⟨0, 6, extendPacket5 0x143e143e50020229⟩,
      ⟨1, 2, extendPacket5 0x15de15de03400c3f⟩,
      ⟨1, 3, extendPacket5 0x309d309d00000e89⟩,
      ⟨1, 4, extendPacket5 0x3003300360010aa1⟩,
      ⟨1, 5, extendPacket5 0x9e009e00000229⟩,
      ⟨1, 6, extendPacket5 0x17e017e60010428⟩,
      ⟨2, 3, extendPacket5 0x4b704b700006228⟩,
      ⟨2, 4, extendPacket5 0x42904291fe00229⟩,
      ⟨2, 5, extendPacket5 0x9e009e0888208a⟩,
      ⟨2, 6, extendPacket5 0x17e017e03402015⟩,
      ⟨3, 4, extendPacket5 0x408b⟩,
      ⟨5, 6, extendPacket5 0x229⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1400140008001f, extendPacket5 0x6c006c0004003f, extendPacket5 0x502850285280004b⟩,
      ⟨extendPacket5 0x6500650061000d, extendPacket5 0x6d006d0009004e, extendPacket5 0x2409240950055028⟩,
      ⟨extendPacket5 0x12001200690004, extendPacket5 0x720072000d0072, extendPacket5 0x4422442202851860⟩,
      ⟨extendPacket5 0x6300630008006b, extendPacket5 0x73007300040075, extendPacket5 0x3003300300004803⟩], [
      ⟨0, 1, extendPacket5 0x4b704b764a00a3e⟩,
      ⟨0, 2, extendPacket5 0x542b542b32a31a28⟩,
      ⟨0, 3, extendPacket5 0x408b408b50025002⟩,
      ⟨0, 4, extendPacket5 0x542b542b00001169⟩,
      ⟨0, 5, extendPacket5 0x1169⟩,
      ⟨0, 6, extendPacket5 0x9f⟩,
      ⟨1, 2, extendPacket5 0x1e001e0443c0817⟩,
      ⟨1, 3, extendPacket5 0x71687168000042a2⟩,
      ⟨1, 4, extendPacket5 0x1e001e000000888⟩,
      ⟨1, 5, extendPacket5 0x9f⟩,
      ⟨1, 6, extendPacket5 0x1e001e00000009f⟩,
      ⟨2, 3, extendPacket5 0x24a324a302b60229⟩,
      ⟨2, 5, extendPacket5 0x1e0⟩,
      ⟨2, 6, extendPacket5 0x1e001e00000017f⟩,
      ⟨3, 4, extendPacket5 0x208a208a0000408b⟩,
      ⟨3, 5, extendPacket5 0x416b⟩,
      ⟨3, 6, extendPacket5 0x1e001e0000001e0⟩,
      ⟨4, 6, extendPacket5 0x1e001e0000001e0⟩,
      ⟨5, 6, extendPacket5 0x17f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1600160063000f, extendPacket5 0x6000600630027, extendPacket5 0x140a140a00333003⟩,
      ⟨extendPacket5 0x110011006b001b, extendPacket5 0x2100210067004d, extendPacket5 0x1441144100334803⟩,
      ⟨extendPacket5 0x7000700630064, extendPacket5 0x27002700630052, extendPacket5 0x4b004b00007800⟩], [
      ⟨0, 1, extendPacket5 0x1017101700000817⟩,
      ⟨0, 2, extendPacket5 0x429042905413814⟩,
      ⟨0, 3, extendPacket5 0x4803⟩,
      ⟨0, 4, extendPacket5 0x1801⟩,
      ⟨0, 5, extendPacket5 0x143e143e00001016⟩,
      ⟨0, 6, extendPacket5 0x15c81016⟩,
      ⟨1, 2, extendPacket5 0x1540154000160817⟩,
      ⟨1, 3, extendPacket5 0x4803⟩,
      ⟨1, 5, extendPacket5 0x17e017e00000000⟩,
      ⟨2, 3, extendPacket5 0x408b⟩,
      ⟨2, 4, extendPacket5 0x208a⟩,
      ⟨2, 5, extendPacket5 0x17e017e00002015⟩,
      ⟨2, 6, extendPacket5 0x14282015⟩,
      ⟨3, 4, extendPacket5 0x408b⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x9c009c00a00012, extendPacket5 0x64006400600071, extendPacket5 0x1e001e006606600⟩,
      ⟨extendPacket5 0x40004001200b4, extendPacket5 0x7400740062000a, extendPacket5 0x6060606066001e00⟩,
      ⟨extendPacket5 0x5b005b001a00cd, extendPacket5 0x300030066000e, extendPacket5 0x4c804c8018605005⟩,
      ⟨extendPacket5 0xf900f90002008e, extendPacket5 0x90009006a0013, extendPacket5 0x2d002d0000666018⟩,
      ⟨extendPacket5 0x9c009c000a00cb, extendPacket5 0x640064006e0015, extendPacket5 0x664803⟩,
      ⟨extendPacket5 0x9c009c00c3003a, extendPacket5 0x64006400030019, extendPacket5 0x30030186⟩,
      ⟨extendPacket5 0x9c009c00cb002c, extendPacket5 0x6400640007001a, extendPacket5 0x48030198⟩], [
      ⟨0, 1, extendPacket5 0x517c517c64a005c8⟩,
      ⟨0, 2, extendPacket5 0x5002500218011ab7⟩,
      ⟨0, 3, extendPacket5 0x208a208a00006816⟩,
      ⟨0, 4, extendPacket5 0x500250020000289d⟩,
      ⟨0, 5, extendPacket5 0x5002500214280000⟩,
      ⟨0, 6, extendPacket5 0x5002500200000000⟩,
      ⟨1, 2, extendPacket5 0x15401540423d2015⟩,
      ⟨1, 3, extendPacket5 0x96809680000069e⟩,
      ⟨1, 4, extendPacket5 0x1089108900000ca0⟩,
      ⟨1, 5, extendPacket5 0x1089108961e10601⟩,
      ⟨1, 6, extendPacket5 0x1089108961e10601⟩,
      ⟨2, 3, extendPacket5 0x24a324a30016009f⟩,
      ⟨2, 4, extendPacket5 0x229⟩,
      ⟨2, 5, extendPacket5 0xc29208a⟩,
      ⟨2, 6, extendPacket5 0x1801208a⟩,
      ⟨3, 4, extendPacket5 0x208a208a00004014⟩,
      ⟨3, 5, extendPacket5 0x208a208a0000408b⟩,
      ⟨3, 6, extendPacket5 0x208a208a0000408b⟩,
      ⟨4, 5, extendPacket5 0x1e001e000000000⟩,
      ⟨4, 6, extendPacket5 0x1e001e000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x88008800ba001d, extendPacket5 0x8000800060056, extendPacket5 0x198019801e005280⟩,
      ⟨extendPacket5 0xd300d300f7009c, extendPacket5 0xb000b00130062, extendPacket5 0x30033003441101e0⟩,
      ⟨extendPacket5 0xc500c5008e0002, extendPacket5 0xd000d00160069, extendPacket5 0x2805280521126060⟩,
      ⟨extendPacket5 0x9e009e00ff0079, extendPacket5 0xe000e00170004, extendPacket5 0x186018603032a80⟩,
      ⟨extendPacket5 0x88008800240088, extendPacket5 0x8000800180008, extendPacket5 0x78001980⟩], [
      ⟨0, 1, extendPacket5 0xc3f0c3f709e1801⟩,
      ⟨0, 2, extendPacket5 0x10171017276b1a28⟩,
      ⟨0, 3, extendPacket5 0x143e143e142879e0⟩,
      ⟨0, 4, extendPacket5 0x1089⟩,
      ⟨0, 5, extendPacket5 0x1e0⟩,
      ⟨0, 6, extendPacket5 0x12a0⟩,
      ⟨1, 2, extendPacket5 0x1d561d5628140000⟩,
      ⟨1, 3, extendPacket5 0x309d309d600142a2⟩,
      ⟨1, 4, extendPacket5 0xaa1⟩,
      ⟨1, 5, extendPacket5 0x1e0⟩,
      ⟨1, 6, extendPacket5 0x2b6⟩,
      ⟨2, 3, extendPacket5 0x24a324a30c296228⟩,
      ⟨2, 4, extendPacket5 0x1e000000⟩,
      ⟨2, 5, extendPacket5 0x208a⟩,
      ⟨2, 6, extendPacket5 0x208a⟩,
      ⟨3, 4, extendPacket5 0x408b⟩,
      ⟨3, 5, extendPacket5 0x416b⟩,
      ⟨3, 6, extendPacket5 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x4d004d0079005c, extendPacket5 0x5000500050022, extendPacket5 0x528052802a8004c8⟩,
      ⟨extendPacket5 0xc300c300d300a0, extendPacket5 0x130013000b0060, extendPacket5 0x3003300330030660⟩,
      ⟨extendPacket5 0xd500d500db006d, extendPacket5 0x150015000f006e, extendPacket5 0x221122114803002d⟩,
      ⟨extendPacket5 0x8e008e004d009e, extendPacket5 0x1600160015000b, extendPacket5 0x4092409252800186⟩,
      ⟨extendPacket5 0x4d004d007900db, extendPacket5 0x500050005000d, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x542b542b708809f7⟩,
      ⟨0, 2, extendPacket5 0x10171017300322a3⟩,
      ⟨0, 3, extendPacket5 0x14a014a0142821f5⟩,
      ⟨0, 4, extendPacket5 0x443c443c50020000⟩,
      ⟨1, 2, extendPacket5 0x4b704b728020229⟩,
      ⟨1, 3, extendPacket5 0x1089108960010888⟩,
      ⟨1, 4, extendPacket5 0x309d309d00000000⟩,
      ⟨1, 5, extendPacket5 0x1e0⟩,
      ⟨1, 6, extendPacket5 0x77e⟩,
      ⟨2, 3, extendPacket5 0x24a324a30c2902b6⟩,
      ⟨2, 4, extendPacket5 0x601060102a00000⟩,
      ⟨2, 5, extendPacket5 0x9f⟩,
      ⟨2, 6, extendPacket5 0x17f⟩,
      ⟨3, 5, extendPacket5 0x9f⟩,
      ⟨3, 6, extendPacket5 0x17f⟩,
      ⟨5, 6, extendPacket5 0x356⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
