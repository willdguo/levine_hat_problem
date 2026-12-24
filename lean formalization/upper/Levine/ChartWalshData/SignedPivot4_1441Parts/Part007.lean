import Levine.ChartWalshData.SignedPivot4_1441Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1441 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1441 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1441 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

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

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xd500d500b100d3, 0x6a006a00640064], 6, ![
    ⟨extendPacket1 0x390039007200f1, extendPacket1 0x2a812a816f224811⟩,
    ⟨extendPacket1 0x7a007a00080008, extendPacket1 0x10a210a27f807f80⟩,
    ⟨extendPacket1 0x90009000f100f2, extendPacket1 0x1404140448117b22⟩,
    ⟨extendPacket1 0xc800c800900024, extendPacket1 0x6290629014047828⟩,
    ⟨extendPacket1 0xac00ac00a40090, extendPacket1 0x13a813a86c281404⟩,
    ⟨extendPacket1 0xe000e000e000e0, extendPacket1 0x1d401d401d401d40⟩], [
    ⟨16, [
      ⟨extendPacket1 0x460046002f0008, extendPacket1 0x16001600170002, extendPacket1 0x120c120c34803480⟩,
      ⟨extendPacket1 0x8e008e004e006a, extendPacket1 0x1e001e001b0016, extendPacket1 0x208a208a600610a4⟩,
      ⟨extendPacket1 0x49004900110045, extendPacket1 0x25002500240019, extendPacket1 0x2244224455002424⟩,
      ⟨extendPacket1 0xa000a000a0008, extendPacket1 0x260026002b0002, extendPacket1 0x10c210c201860000⟩], [
      ⟨0, 1, extendPacket1 0x30c430c450652148⟩,
      ⟨0, 2, extendPacket1 0x104e104e690801e8⟩,
      ⟨0, 3, extendPacket1 0x208a208a61e90000⟩,
      ⟨0, 4, extendPacket1 0x23402340458704c4⟩,
      ⟨0, 5, extendPacket1 0x234023400b8b0000⟩,
      ⟨1, 2, extendPacket1 0x444044401c208e1⟩,
      ⟨1, 3, extendPacket1 0x2a002a01c22841⟩,
      ⟨1, 4, extendPacket1 0x282028215e2258c⟩,
      ⟨1, 5, extendPacket1 0x4df04df13840000⟩,
      ⟨2, 3, extendPacket1 0x8e1⟩,
      ⟨2, 4, extendPacket1 0x110611060000110c⟩,
      ⟨2, 5, extendPacket1 0x1106110649820000⟩,
      ⟨3, 4, extendPacket1 0x2a002a04e404c4⟩,
      ⟨3, 5, extendPacket1 0x50c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x39003900080003, extendPacket1 0x1000100020005, extendPacket1 0x2a802a8033000303⟩,
      ⟨extendPacket1 0x43004300830027, extendPacket1 0x300030005000d, extendPacket1 0x2222222203030303⟩,
      ⟨extendPacket1 0x8b008b00130003, extendPacket1 0xb000b000d0005, extendPacket1 0x8a208a230030000⟩], [
      ⟨0, 1, extendPacket1 0x2850285027040000⟩,
      ⟨0, 2, extendPacket1 0x220801e8⟩,
      ⟨0, 3, extendPacket1 0x3c4b08e1⟩,
      ⟨0, 5, extendPacket1 0x4982⟩,
      ⟨1, 2, extendPacket1 0x1106052c⟩,
      ⟨1, 3, extendPacket1 0x2820282140a0a63⟩,
      ⟨1, 5, extendPacket1 0x4b00⟩,
      ⟨2, 3, extendPacket1 0x8cb01c2⟩,
      ⟨2, 5, extendPacket1 0x784⟩,
      ⟨3, 4, extendPacket1 0x162016200000000⟩,
      ⟨3, 5, extendPacket1 0x909090900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x50005008b000b, extendPacket1 0x15001500070007, extendPacket1 0x909090948030483⟩,
      ⟨extendPacket1 0x1e001e0027002f, extendPacket1 0x1a001a0015000f, extendPacket1 0x410a410a48030483⟩,
      ⟨extendPacket1 0x270027008b000b, extendPacket1 0x1b001b00070007, extendPacket1 0x4803480300000000⟩], [
      ⟨0, 1, extendPacket1 0xac30ac3446f0000⟩,
      ⟨0, 2, extendPacket1 0x841084101e801e8⟩,
      ⟨0, 3, extendPacket1 0x408b408b000008e1⟩,
      ⟨0, 4, extendPacket1 0x148014845870000⟩,
      ⟨0, 5, extendPacket1 0x4982⟩,
      ⟨1, 2, extendPacket1 0x909052c⟩,
      ⟨1, 3, extendPacket1 0x2a802a800000de7⟩,
      ⟨1, 4, extendPacket1 0x148014805260000⟩,
      ⟨1, 5, extendPacket1 0x4b00⟩,
      ⟨2, 3, extendPacket1 0x1c2⟩,
      ⟨2, 4, extendPacket1 0x148014808e10000⟩,
      ⟨2, 5, extendPacket1 0x784⟩,
      ⟨3, 4, extendPacket1 0x2a002a00000000⟩,
      ⟨3, 5, extendPacket1 0x909090900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x220022001b0024, extendPacket1 0xe000e000f0008, extendPacket1 0x4422442208915028⟩,
      ⟨extendPacket1 0x1b001b0019004d, extendPacket1 0xf000f0026001b, extendPacket1 0x4422442208915028⟩], [
      ⟨0, 1, extendPacket1 0x12e612e610c4594c⟩,
      ⟨0, 2, extendPacket1 0x140a140a00110000⟩,
      ⟨0, 3, extendPacket1 0x48ca48ca0909002a⟩,
      ⟨0, 4, extendPacket1 0x4840⟩,
      ⟨0, 5, extendPacket1 0x1a8d4982⟩,
      ⟨1, 2, extendPacket1 0x110c⟩,
      ⟨1, 3, extendPacket1 0x2a802a801c2002a⟩,
      ⟨1, 4, extendPacket1 0x909⟩,
      ⟨1, 5, extendPacket1 0x2824b00⟩,
      ⟨2, 3, extendPacket1 0x110000⟩,
      ⟨2, 4, extendPacket1 0x15c8⟩,
      ⟨2, 5, extendPacket1 0x110784⟩,
      ⟨3, 4, extendPacket1 0x16201620000002a⟩,
      ⟨3, 5, extendPacket1 0x909090900000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1441 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1441 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1441 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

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

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x6100610026006f], 7, ![
    ⟨extendPacket2 0xf200f200d100b1, extendPacket2 0x7b227b2248414101⟩,
    ⟨extendPacket2 0x64006400f2007a, extendPacket2 0x713871387b2210a2⟩,
    ⟨extendPacket2 0x88008800880024, extendPacket2 0x6b806b806b807828⟩,
    ⟨extendPacket2 0x10001000100010, extendPacket2 0x4000400040004⟩,
    ⟨extendPacket2 0xb100b1002400c8, extendPacket2 0x4101410178286290⟩,
    ⟨extendPacket2 0x60006000400060, extendPacket2 0x940094009100940⟩,
    ⟨extendPacket2 0x80008000800080, extendPacket2 0x1400140014001400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x960096006a0047, extendPacket2 0x30003000e0037, extendPacket2 0xa0a0a0a10a4004b⟩,
      ⟨extendPacket2 0x880088004e0009, extendPacket2 0x40004001e0039, extendPacket2 0x4b004b00600620c1⟩,
      ⟨extendPacket2 0x1e001e0019002d, extendPacket2 0x700070025003d, extendPacket2 0x4092409222115028⟩,
      ⟨extendPacket2 0x6a006a00810031, extendPacket2 0xd000d00290041, extendPacket2 0x10a410a441415500⟩,
      ⟨extendPacket2 0xe000e0009004b, extendPacket2 0xf000f002d0043, extendPacket2 0x1e001e00550483⟩,
      ⟨extendPacket2 0x430043002a0015, extendPacket2 0x110011002e0045, extendPacket2 0x1221122111222121⟩,
      ⟨extendPacket2 0x270027002d0047, extendPacket2 0x130013003d0037, extendPacket2 0x303030302850000⟩,
      ⟨extendPacket2 0x290029006a0047, extendPacket2 0x1c001c000e0037, extendPacket2 0x285028500000000⟩,
      ⟨extendPacket2 0x4d004d006a0047, extendPacket2 0x1e001e000e0037, extendPacket2 0x285028500000000⟩], [
      ⟨0, 1, extendPacket2 0x4140414068b04158⟩,
      ⟨0, 2, extendPacket2 0x1e601e6049c30000⟩,
      ⟨0, 3, extendPacket2 0x15eb15eb089b0141⟩,
      ⟨0, 4, extendPacket2 0x1ce21ce240a10000⟩,
      ⟨0, 5, extendPacket2 0x40a140a100000000⟩,
      ⟨1, 2, extendPacket2 0x349034901b8740b⟩,
      ⟨1, 3, extendPacket2 0x1800182b011498⟩,
      ⟨1, 4, extendPacket2 0x2a9334aa⟩,
      ⟨1, 5, extendPacket2 0x923092376a315f3⟩,
      ⟨1, 6, extendPacket2 0x14b2⟩,
      ⟨2, 3, extendPacket2 0x1cb01cb0000602b⟩,
      ⟨2, 4, extendPacket2 0x8b16001⟩,
      ⟨2, 5, extendPacket2 0x2826140⟩,
      ⟨2, 6, extendPacket2 0x6001⟩,
      ⟨3, 5, extendPacket2 0x1920141⟩,
      ⟨4, 5, extendPacket2 0x4982498200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x86008600230024, extendPacket2 0xb000b00030004, extendPacket2 0xa0a0a0a22222828⟩,
      ⟨extendPacket2 0x39003900880085, extendPacket2 0x1400140004000d, extendPacket2 0x2a802a802a800909⟩,
      ⟨extendPacket2 0x400040049004e, extendPacket2 0x220022000d000e, extendPacket2 0x2828282820c1208a⟩,
      ⟨extendPacket2 0x1a001a00240003, extendPacket2 0x25002500100013, extendPacket2 0x8a208a228280303⟩,
      ⟨extendPacket2 0x8600860007004d, extendPacket2 0xb000b0013001d, extendPacket2 0x4b02a8⟩], [
      ⟨0, 1, extendPacket2 0x216b216b035101d3⟩,
      ⟨0, 2, extendPacket2 0x23c323c301d30923⟩,
      ⟨0, 3, extendPacket2 0xa6a0a6a00410141⟩,
      ⟨0, 4, extendPacket2 0x28482848006b0141⟩,
      ⟨0, 5, extendPacket2 0x2222222200000000⟩,
      ⟨1, 2, extendPacket2 0x36303630a19208a⟩,
      ⟨1, 3, extendPacket2 0x2a002a21180092⟩,
      ⟨1, 4, extendPacket2 0x283b0282⟩,
      ⟨1, 5, extendPacket2 0x2a002a00000000⟩,
      ⟨2, 3, extendPacket2 0x192287a⟩,
      ⟨2, 4, extendPacket2 0x2820282000002a8⟩,
      ⟨2, 5, extendPacket2 0x282028200000000⟩,
      ⟨3, 4, extendPacket2 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x47004700960096, extendPacket2 0x33003300320016, extendPacket2 0x4b004b0a0a0a0a⟩,
      ⟨extendPacket2 0x49004900470027, extendPacket2 0x3c003c00330017, extendPacket2 0x20c120c1004b4b00⟩,
      ⟨extendPacket2 0x16001600410044, extendPacket2 0x43004300490024, extendPacket2 0xa0a0a0a14416060⟩,
      ⟨extendPacket2 0x800080018008f, extendPacket2 0x440044004c0027, extendPacket2 0x2a802a801e00208a⟩,
      ⟨extendPacket2 0x4700470096000a, extendPacket2 0x3300330032002a, extendPacket2 0x1e0⟩], [
      ⟨0, 1, extendPacket2 0xa400a40006b41ca⟩,
      ⟨0, 2, extendPacket2 0xa400a4000002018⟩,
      ⟨0, 3, extendPacket2 0x2141214100410000⟩,
      ⟨0, 4, extendPacket2 0x29832983006b4348⟩,
      ⟨0, 5, extendPacket2 0x61ca61ca00414910⟩,
      ⟨0, 6, extendPacket2 0x216b216b144b0000⟩,
      ⟨1, 2, extendPacket2 0xa1920a0⟩,
      ⟨1, 3, extendPacket2 0xa1900b8⟩,
      ⟨1, 4, extendPacket2 0x1cb01cb0310002a⟩,
      ⟨1, 5, extendPacket2 0x1cb01cb02a8016b⟩,
      ⟨1, 6, extendPacket2 0x2a002a0a190000⟩,
      ⟨2, 3, extendPacket2 0x1cb01cb00000000⟩,
      ⟨2, 4, extendPacket2 0x1cb01cb0000002a⟩,
      ⟨2, 5, extendPacket2 0x1cb01cb0000016b⟩,
      ⟨2, 6, extendPacket2 0x1cb01cb140a0000⟩,
      ⟨3, 4, extendPacket2 0x1cb01cb00000000⟩,
      ⟨3, 5, extendPacket2 0x1cb01cb00000141⟩,
      ⟨4, 5, extendPacket2 0x4982498209230000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x82008200860086, extendPacket2 0x290029003a001e, extendPacket2 0x222222220a0a0a0a⟩,
      ⟨extendPacket2 0xa000a000e002e, extendPacket2 0x2d002d003e002e, extendPacket2 0x11221122410a208a⟩,
      ⟨extendPacket2 0x230023002b0019, extendPacket2 0x31003100470031, extendPacket2 0x3300330048032850⟩,
      ⟨extendPacket2 0x8200820087008c, extendPacket2 0x29002900530034, extendPacket2 0x30302d0⟩], [
      ⟨0, 1, extendPacket2 0xa400a4002a800b8⟩,
      ⟨0, 2, extendPacket2 0x140a140a09092032⟩,
      ⟨0, 3, extendPacket2 0x37c937c948100000⟩,
      ⟨0, 4, extendPacket2 0x3ec03ec040a10092⟩,
      ⟨0, 5, extendPacket2 0x40a140a100000848⟩,
      ⟨0, 6, extendPacket2 0x48100000⟩,
      ⟨1, 2, extendPacket2 0x363036309092850⟩,
      ⟨1, 3, extendPacket2 0x3100000⟩,
      ⟨1, 4, extendPacket2 0x1920282⟩,
      ⟨1, 5, extendPacket2 0x92309234b000092⟩,
      ⟨1, 6, extendPacket2 0x3100000⟩,
      ⟨2, 3, extendPacket2 0x2850⟩,
      ⟨2, 4, extendPacket2 0x9092018⟩,
      ⟨2, 5, extendPacket2 0x848⟩,
      ⟨3, 4, extendPacket2 0x282⟩,
      ⟨4, 5, extendPacket2 0x4982498200000282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x60006008f0021, extendPacket2 0x4b004b00170049, extendPacket2 0x6180618004b5500⟩,
      ⟨extendPacket2 0x18001800170005, extendPacket2 0x4c004c001b004d, extendPacket2 0x7800780410a2121⟩,
      ⟨extendPacket2 0x8e008e00910048, extendPacket2 0x4f004f00210050, extendPacket2 0x198019841413480⟩,
      ⟨extendPacket2 0x60006008f002b, extendPacket2 0x4b004b00170063, extendPacket2 0x40a1⟩], [
      ⟨0, 1, extendPacket2 0x15c115c1485140a1⟩,
      ⟨0, 2, extendPacket2 0x1688168800412173⟩,
      ⟨0, 3, extendPacket2 0x48104019⟩,
      ⟨0, 4, extendPacket2 0x48510000⟩,
      ⟨0, 5, extendPacket2 0x414019⟩,
      ⟨0, 6, extendPacket2 0x142014200000140a⟩,
      ⟨1, 2, extendPacket2 0x29a029a002a20a0⟩,
      ⟨1, 3, extendPacket2 0x9230000⟩,
      ⟨1, 4, extendPacket2 0x20a0⟩,
      ⟨1, 5, extendPacket2 0x49a800b8⟩,
      ⟨1, 6, extendPacket2 0x1420142000000000⟩,
      ⟨2, 3, extendPacket2 0x2032⟩,
      ⟨2, 4, extendPacket2 0x2a20a0⟩,
      ⟨2, 6, extendPacket2 0x140a140a00000000⟩,
      ⟨3, 4, extendPacket2 0x2a0000⟩,
      ⟨3, 6, extendPacket2 0x140a⟩,
      ⟨4, 5, extendPacket2 0x9230000⟩,
      ⟨4, 6, extendPacket2 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8c008c001e0013, extendPacket2 0x2600260036001b, extendPacket2 0x78007861801122⟩,
      ⟨extendPacket2 0x1400140008001a, extendPacket2 0x2a002a00440022, extendPacket2 0x78007861801122⟩], [
      ⟨0, 1, extendPacket2 0xa400a404810140a⟩,
      ⟨0, 2, extendPacket2 0x862⟩,
      ⟨0, 3, extendPacket2 0x1e101e100004158⟩,
      ⟨0, 4, extendPacket2 0x48100000⟩,
      ⟨0, 5, extendPacket2 0x2a802a800004910⟩,
      ⟨0, 6, extendPacket2 0x48100000⟩,
      ⟨1, 2, extendPacket2 0x37b037b08b10000⟩,
      ⟨1, 3, extendPacket2 0x1800180000140a⟩,
      ⟨1, 4, extendPacket2 0x2811140a⟩,
      ⟨1, 5, extendPacket2 0x92309236ba0140a⟩,
      ⟨1, 6, extendPacket2 0x28110000⟩,
      ⟨2, 3, extendPacket2 0x4033⟩,
      ⟨2, 4, extendPacket2 0x8b10862⟩,
      ⟨2, 5, extendPacket2 0x349034902824033⟩,
      ⟨2, 6, extendPacket2 0x1920000⟩,
      ⟨3, 5, extendPacket2 0x1cb01cb00000000⟩,
      ⟨4, 5, extendPacket2 0x9230909⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1441 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1441 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441

namespace Levine.ChartWalshPrice.SignedPivot4_1441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1441 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1441
