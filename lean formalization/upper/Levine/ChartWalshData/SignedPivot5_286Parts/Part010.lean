import Levine.ChartWalshData.SignedPivot5_286Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 286 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 286 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 286 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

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

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 9 3 [0x152015201520152015700f100f10152, 0xa800a800a800a800a90058009600a9], 7, ![
    ⟨extendPacket4 0xf100f100f100f1015201520152016c, extendPacket4 0x54015401540154014202420242022388⟩,
    ⟨extendPacket4 0x16c016c016c016c01f9016c010800f9, extendPacket4 0x23882388238823880f8123885b802b81⟩,
    ⟨extendPacket4 0x1520152015201520110017101b10152, extendPacket4 0x42024202420242022404712170614202⟩,
    ⟨extendPacket4 0x280028002800280028019800900028, extendPacket4 0x7f907f907f907f907f905aa401247f90⟩,
    ⟨extendPacket4 0x110011001100110006c00a000600110, extendPacket4 0x24042404240424040788013000702404⟩,
    ⟨extendPacket4 0x88008800880088008801c800a40088, extendPacket4 0x7ea07ea07ea07ea07ea05ac079487ea0⟩,
    ⟨extendPacket4 0x1c801c801c801c801c80100010001c8, extendPacket4 0x5ac05ac05ac05ac05ac0240024005ac0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x42004200420042004200ca010800c7, extendPacket4 0x140014001400140005000900020007, extendPacket4 0x606060606060606660010a44b004803⟩,
      ⟨extendPacket4 0x8800880088008800280083012100d1, extendPacket4 0x2000200020002000080015000c000a, extendPacket4 0x52805280528052803480121250054411⟩,
      ⟨extendPacket4 0x12b012b012b012b0083010600290085, extendPacket4 0x25002500250025000b001b000e0013, extendPacket4 0x40a140a140a140a13003001e28050c0c⟩,
      ⟨extendPacket4 0x500050005000500c7004900830106, extendPacket4 0x330033003300330013001c0015001d, extendPacket4 0x2d002d002d002d420902853003001e⟩,
      ⟨extendPacket4 0x9a009a009a009a002e0125004700c7, extendPacket4 0x440044004400440015001e00250007, extendPacket4 0x10c210c210c210c2208a002d03030000⟩,
      ⟨extendPacket4 0x8c008c008c008c004200ca010800c7, extendPacket4 0x4a004a004a004a0005000900020007, extendPacket4 0x4c804c804c804c80000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x604f604f604f604f0282408b530c00f9⟩,
      ⟨0, 2, extendPacket4 0x1071107110711071647b024e660000f9⟩,
      ⟨0, 3, extendPacket4 0x4446444644464446120b027b420944bf⟩,
      ⟨0, 4, extendPacket4 0x604f604f604f604f4072000002820282⟩,
      ⟨0, 5, extendPacket4 0x14441444144414440000000002820000⟩,
      ⟨0, 6, extendPacket4 0x14bc14bc14bc14bc0000000000000000⟩,
      ⟨1, 2, extendPacket4 0x42f142f142f142f1028243e93c3d4803⟩,
      ⟨1, 3, extendPacket4 0xa0a0a0a0a0a0a0a768900000a3f44bf⟩,
      ⟨1, 4, extendPacket4 0x64f064f064f064f06bf01d5120b0cbc⟩,
      ⟨1, 5, extendPacket4 0x27a027a027a027a0000000011050000⟩,
      ⟨1, 6, extendPacket4 0xbea0bea0bea0bea0000000000000000⟩,
      ⟨2, 3, extendPacket4 0x420942094209420900001070348044bf⟩,
      ⟨2, 4, extendPacket4 0x44464446444644462409115c2409064f⟩,
      ⟨2, 5, extendPacket4 0xf800f800f800f80000000011050000⟩,
      ⟨2, 6, extendPacket4 0x27a027a027a027a0000000000000000⟩,
      ⟨3, 4, extendPacket4 0x3500000434⟩,
      ⟨3, 6, extendPacket4 0x1e001e001e001e00000000000000000⟩,
      ⟨4, 5, extendPacket4 0x4350435043504350000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x106010601060106006c009a005a0016, extendPacket4 0x1e001e001e001e001000210003000d, extendPacket4 0xa0a0a0a0a0a0a0a078010c219800a0a⟩,
      ⟨extendPacket4 0x1150115011501150085004d00490042, extendPacket4 0x230023002300230016002e001e0014, extendPacket4 0x9090909090909092805528008916006⟩,
      ⟨extendPacket4 0x103010301030103000600190115012e, extendPacket4 0x2d002d002d002d001d003400240015, extendPacket4 0x30303030303030306060a410909408c⟩,
      ⟨extendPacket4 0x1060106010601060023002700c40088, extendPacket4 0x1e001e001e001e0023003700300020, extendPacket4 0x2121480318182a80⟩,
      ⟨extendPacket4 0x10601060106010600ca009a005a0016, extendPacket4 0x1e001e001e001e002500210003000d, extendPacket4 0x8a2000000000000⟩], [
      ⟨0, 1, extendPacket4 0x42094209420942090d550357198d0000⟩,
      ⟨0, 2, extendPacket4 0x407340734073407320341327000060b6⟩,
      ⟨0, 3, extendPacket4 0x480348034803480302824a7800000888⟩,
      ⟨0, 4, extendPacket4 0x2824047000022bf⟩,
      ⟨0, 5, extendPacket4 0x28200cc00002246⟩,
      ⟨1, 2, extendPacket4 0x416b416b416b416b224f12c701b90888⟩,
      ⟨1, 3, extendPacket4 0x7af07af07af07af3044099108880888⟩,
      ⟨1, 4, extendPacket4 0xf800f800f800f80fd7028210bc0000⟩,
      ⟨1, 5, extendPacket4 0x4cd04cd04cd04cd1fa7000011050888⟩,
      ⟨2, 3, extendPacket4 0x4a814a814a814a8104c4119000590282⟩,
      ⟨2, 4, extendPacket4 0x27a027a027a027a24f000000059027b⟩,
      ⟨2, 5, extendPacket4 0x28202820282028224f000cc00590000⟩,
      ⟨3, 4, extendPacket4 0x8880888088808880000000000590000⟩,
      ⟨3, 5, extendPacket4 0x8880888088808880000000000000000⟩,
      ⟨4, 5, extendPacket4 0xcc00590000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3e003e003e003e00c100ce00130123, extendPacket4 0x6000600060006000e003b001d0026, extendPacket4 0x61806180618061804411208a12211221⟩,
      ⟨extendPacket4 0x280028002800280044006c001d004f, extendPacket4 0x80008000800080018004200260027, extendPacket4 0x61806180618061807800078042091089⟩,
      ⟨extendPacket4 0x3e003e003e003e004901230034000d, extendPacket4 0x6000600060006002e004500280033, extendPacket4 0x8910303502802a8⟩,
      ⟨extendPacket4 0x3e003e003e003e004f004f00130123, extendPacket4 0x600060006000600330047001d0026, extendPacket4 0x3480240900000000⟩], [
      ⟨0, 1, extendPacket4 0x42f0264742090871⟩,
      ⟨0, 2, extendPacket4 0x6600036252b54209⟩,
      ⟨0, 3, extendPacket4 0x1089027b42095c47⟩,
      ⟨0, 4, extendPacket4 0x42f0024e0000027b⟩,
      ⟨0, 5, extendPacket4 0x28200000434⟩,
      ⟨0, 6, extendPacket4 0x264700000000⟩,
      ⟨1, 2, extendPacket4 0x63d563d563d563d50a0a0119120b0000⟩,
      ⟨1, 3, extendPacket4 0x23a623a623a623a63044268b00000000⟩,
      ⟨1, 4, extendPacket4 0x282268b030e0000⟩,
      ⟨1, 5, extendPacket4 0x991268b120b0000⟩,
      ⟨1, 6, extendPacket4 0x39b00000000⟩,
      ⟨2, 3, extendPacket4 0x42094209420942092409000001b90000⟩,
      ⟨2, 4, extendPacket4 0x24f0000010890000⟩,
      ⟨2, 5, extendPacket4 0x2409000001b900f9⟩,
      ⟨2, 6, extendPacket4 0x251000000000⟩,
      ⟨3, 4, extendPacket4 0x2845000001e00000⟩,
      ⟨3, 5, extendPacket4 0x1190000000590000⟩,
      ⟨4, 5, extendPacket4 0xf9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xcf00cf00cf00cf00cc003e00ca00ca, extendPacket4 0x700070007000700380003000b0034, extendPacket4 0x140a140a140a140a04b0208a08a21806⟩,
      ⟨extendPacket4 0x1600160016001600250023003a0033, extendPacket4 0xe000e000e000e003e000500130036, extendPacket4 0x140a140a140a140a0c21300308a23003⟩,
      ⟨extendPacket4 0xcf00cf00cf00cf0019001d00ca0025, extendPacket4 0x7000700070007004a0006000b003b, extendPacket4 0x891108900002805⟩], [
      ⟨0, 1, extendPacket4 0x463c463c463c463c0000408b00000871⟩,
      ⟨0, 2, extendPacket4 0x27a027a027a027a0000120b000020c4⟩,
      ⟨0, 3, extendPacket4 0x14441444144414440000000002820000⟩,
      ⟨0, 4, extendPacket4 0x28220c4⟩,
      ⟨1, 2, extendPacket4 0x42f142f142f142f10871768900004803⟩,
      ⟨1, 3, extendPacket4 0x64f064f064f064f107000001a835c47⟩,
      ⟨1, 4, extendPacket4 0xcb500000b860434⟩,
      ⟨1, 5, extendPacket4 0x19e1000000000000⟩,
      ⟨1, 6, extendPacket4 0x991000000000000⟩,
      ⟨2, 3, extendPacket4 0x2820282028202820000000010d004cd⟩,
      ⟨2, 4, extendPacket4 0x24f0000000000434⟩,
      ⟨2, 5, extendPacket4 0xf9000000000000⟩,
      ⟨3, 4, extendPacket4 0x2034000001e020c4⟩,
      ⟨3, 5, extendPacket4 0x119000000000000⟩,
      ⟨3, 6, extendPacket4 0x119000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8d008d008d008d008801020027001b, extendPacket4 0x13001300130013002000290035003e, extendPacket4 0x408c408c408c408c4c800066004b0483⟩,
      ⟨extendPacket4 0x12e012e012e012e000b0121012f010f, extendPacket4 0x16001600160016002b002c00370047, extendPacket4 0x408c408c408c408c4c801144004b004b⟩,
      ⟨extendPacket4 0x8d008d008d008d0088003a0027008c, extendPacket4 0x130013001300130020003100350049, extendPacket4 0x1122000004c8⟩], [
      ⟨0, 1, extendPacket4 0x22be22be22be22be4ebc42c5500200f9⟩,
      ⟨0, 2, extendPacket4 0x463c463c463c463c0000115c5280027b⟩,
      ⟨0, 3, extendPacket4 0x4209024e0000268b⟩,
      ⟨0, 4, extendPacket4 0x203c203c203c203c0000024e00002672⟩,
      ⟨0, 5, extendPacket4 0xcc00000756⟩,
      ⟨0, 6, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0xf800f800f800f80000407242090000⟩,
      ⟨1, 3, extendPacket4 0xece0362000004cd⟩,
      ⟨1, 4, extendPacket4 0x2647000000f9⟩,
      ⟨1, 5, extendPacket4 0x590119⟩,
      ⟨1, 6, extendPacket4 0xf9⟩,
      ⟨2, 3, extendPacket4 0x10bc0000064f⟩,
      ⟨2, 4, extendPacket4 0x435043504350435000035600000027b⟩,
      ⟨2, 5, extendPacket4 0xcc00000282⟩,
      ⟨2, 6, extendPacket4 0x27b⟩,
      ⟨3, 4, extendPacket4 0x2409⟩,
      ⟨3, 5, extendPacket4 0x4cd⟩,
      ⟨3, 6, extendPacket4 0x4cd⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x47004700470047000d0087008d003e, extendPacket4 0x2700270027002700360027002e0005, extendPacket4 0x303030303030303408c4848120c6180⟩,
      ⟨extendPacket4 0x13001300130013008e000401060028, extendPacket4 0x3d003d003d003d003d003200390008, extendPacket4 0x303030303030303408c4848120c6180⟩], [
      ⟨0, 1, extendPacket4 0x42f142f142f142f1463400cc42090000⟩,
      ⟨0, 2, extendPacket4 0x463c463c463c463c043d423c52ec63d4⟩,
      ⟨0, 3, extendPacket4 0x408b408b408b408b42090871003523a6⟩,
      ⟨0, 4, extendPacket4 0x407340734073407300f9420900000000⟩,
      ⟨0, 5, extendPacket4 0xcc00590000⟩,
      ⟨1, 2, extendPacket4 0x407340734073407304c4024e506e0000⟩,
      ⟨1, 3, extendPacket4 0x3620362036203620646000000350000⟩,
      ⟨1, 4, extendPacket4 0x3620362036203620888024e120b0000⟩,
      ⟨1, 5, extendPacket4 0x590000⟩,
      ⟨2, 3, extendPacket4 0x444644464446444604c40888006c4209⟩,
      ⟨2, 4, extendPacket4 0x407340734073407300000000006c0000⟩,
      ⟨2, 5, extendPacket4 0xcc006c0000⟩,
      ⟨3, 4, extendPacket4 0x8880888006c0000⟩,
      ⟨4, 5, extendPacket4 0xcc006c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286
