import Levine.ChartWalshData.SignedPivot4_514Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 514 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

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

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0xc100c100290081], 7, ![
    ⟨extendPacket5 0xf200f200ba0052, extendPacket5 0x7842784204826522⟩,
    ⟨extendPacket5 0x240024006c0064, extendPacket5 0x7848784804887b08⟩,
    ⟨extendPacket5 0x8000800990008, extendPacket5 0x7f807f8037817f80⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0xc000c000c00020, extendPacket5 0x1e101e101e100030⟩,
    ⟨extendPacket5 0x91009100400040, extendPacket5 0x4801480103400340⟩,
    ⟨extendPacket5 0xe000e000e80091, extendPacket5 0x1e201e2061a04801⟩], [
    ⟨16, [
      ⟨extendPacket5 0x2c002c0023003e, extendPacket5 0x6000600050007, extendPacket5 0x78007803003410a⟩,
      ⟨extendPacket5 0xde00de00c0001e, extendPacket5 0x7000700100017, extendPacket5 0x2a802a801e004092⟩,
      ⟨extendPacket5 0xd000d000160006, extendPacket5 0x1800180013001b, extendPacket5 0xa140a140a0a0618⟩,
      ⟨extendPacket5 0x220022002c0038, extendPacket5 0x1900190022001c, extendPacket5 0x606060604c80780⟩,
      ⟨extendPacket5 0xd800d800d9003e, extendPacket5 0x1c001c00240007, extendPacket5 0x2094209420c10000⟩,
      ⟨extendPacket5 0x2a002a0023003e, extendPacket5 0x1d001d00050007, extendPacket5 0x186018600000000⟩], [
      ⟨0, 1, extendPacket5 0x2831283100ab0780⟩,
      ⟨0, 2, extendPacket5 0xf3b0f3b309b04b0⟩,
      ⟨0, 3, extendPacket5 0x28312831000001f8⟩,
      ⟨0, 4, extendPacket5 0x2a812a810aea408b⟩,
      ⟨1, 2, extendPacket5 0x5300530033002c8⟩,
      ⟨1, 3, extendPacket5 0x1ca⟩,
      ⟨1, 4, extendPacket5 0xc0b01ca⟩,
      ⟨1, 5, extendPacket5 0x1ca0000⟩,
      ⟨2, 3, extendPacket5 0x5300530000001ca⟩,
      ⟨2, 4, extendPacket5 0x5300530138a0032⟩,
      ⟨2, 5, extendPacket5 0x22db0000⟩,
      ⟨3, 4, extendPacket5 0x32⟩,
      ⟨4, 5, extendPacket5 0x72b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x340034003e002e, extendPacket5 0xa000a0043000f, extendPacket5 0x30483048410a208a⟩,
      ⟨extendPacket5 0x3c003c00db0012, extendPacket5 0xe000e004d0021, extendPacket5 0x4c804c840a16060⟩,
      ⟨extendPacket5 0xc000c0000d0024, extendPacket5 0x100010004e0022, extendPacket5 0x1e001e0002a84848⟩,
      ⟨extendPacket5 0x1200120012001a, extendPacket5 0x41004100610025, extendPacket5 0x22222222424208a2⟩,
      ⟨extendPacket5 0x1a001a0031002e, extendPacket5 0x4500450064000f, extendPacket5 0x8a208a241410000⟩], [
      ⟨0, 1, extendPacket5 0x30303030041b6b8a⟩,
      ⟨0, 2, extendPacket5 0x8bb08bb06e12270⟩,
      ⟨0, 3, extendPacket5 0x303030300000208a⟩,
      ⟨0, 4, extendPacket5 0x1801180100000000⟩,
      ⟨0, 5, extendPacket5 0x57a25c2⟩,
      ⟨0, 6, extendPacket5 0x2a812a8140200000⟩,
      ⟨1, 2, extendPacket5 0x4fa04fa01ca0889⟩,
      ⟨1, 3, extendPacket5 0xab01ca⟩,
      ⟨1, 4, extendPacket5 0x6e10000⟩,
      ⟨1, 5, extendPacket5 0x1ca⟩,
      ⟨1, 6, extendPacket5 0x40200000⟩,
      ⟨2, 3, extendPacket5 0x4b004b0025101ca⟩,
      ⟨2, 4, extendPacket5 0x600060007800000⟩,
      ⟨2, 5, extendPacket5 0x1610482⟩,
      ⟨2, 6, extendPacket5 0x2b002b000000000⟩,
      ⟨3, 6, extendPacket5 0x408b0000⟩,
      ⟨4, 5, extendPacket5 0x72b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3a003a002e004c, extendPacket5 0x150015004b0016, extendPacket5 0x9420942618004b0⟩,
      ⟨extendPacket5 0xb500b50028000e, extendPacket5 0x2200220050001f, extendPacket5 0x304830482a800198⟩,
      ⟨extendPacket5 0x3e003e000b002c, extendPacket5 0x47004700550026, extendPacket5 0x410a410a0c210348⟩,
      ⟨extendPacket5 0xd400d400020002, extendPacket5 0x4a004a00690029, extendPacket5 0x6060606006600660⟩,
      ⟨extendPacket5 0xdc00dc0021004c, extendPacket5 0x4e004e006c0016, extendPacket5 0x1860186041410000⟩], [
      ⟨0, 1, extendPacket5 0x4a004a04b00678⟩,
      ⟨0, 2, extendPacket5 0x50315031231104b0⟩,
      ⟨0, 3, extendPacket5 0x7800780004b00548⟩,
      ⟨0, 4, extendPacket5 0x2acb2acb0ca004b0⟩,
      ⟨0, 5, extendPacket5 0x30303030016101f8⟩,
      ⟨0, 6, extendPacket5 0x32ca32ca41410000⟩,
      ⟨1, 2, extendPacket5 0x93b093b22700302⟩,
      ⟨1, 3, extendPacket5 0x2c8⟩,
      ⟨1, 4, extendPacket5 0x6e101ca⟩,
      ⟨1, 5, extendPacket5 0x4a004a000001ca⟩,
      ⟨1, 6, extendPacket5 0x4a004a41410000⟩,
      ⟨2, 3, extendPacket5 0x22db01ca⟩,
      ⟨2, 4, extendPacket5 0x210a210a2d4b0000⟩,
      ⟨2, 5, extendPacket5 0x1610548⟩,
      ⟨2, 6, extendPacket5 0x93b093b40200000⟩,
      ⟨3, 4, extendPacket5 0x32⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩,
      ⟨3, 6, extendPacket5 0xab0000⟩,
      ⟨4, 5, extendPacket5 0x72b0000⟩,
      ⟨4, 6, extendPacket5 0xab0000⟩,
      ⟨5, 6, extendPacket5 0x40200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x24002400350034, extendPacket5 0x200020016002a, extendPacket5 0x7800780009094848⟩,
      ⟨extendPacket5 0x800080006000a, extendPacket5 0x40004001b002d, extendPacket5 0x2a802a800a0a0942⟩,
      ⟨extendPacket5 0x160016003c003c, extendPacket5 0x130013002a002e, extendPacket5 0x1212121203480348⟩,
      ⟨extendPacket5 0x1e001e001f0032, extendPacket5 0x170017002f0031, extendPacket5 0x40924092004b4242⟩], [
      ⟨0, 1, extendPacket5 0x2831283100004c80⟩,
      ⟨0, 2, extendPacket5 0x68ba68ba072b0302⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x528152810c0b408b⟩,
      ⟨0, 5, extendPacket5 0x57a0000⟩,
      ⟨1, 2, extendPacket5 0x2b002b000000f09⟩,
      ⟨1, 3, extendPacket5 0xab0302⟩,
      ⟨1, 4, extendPacket5 0x302⟩,
      ⟨2, 3, extendPacket5 0x39b0000⟩,
      ⟨2, 4, extendPacket5 0x2b002b00c0b0000⟩,
      ⟨2, 5, extendPacket5 0x1610000⟩,
      ⟨3, 4, extendPacket5 0xa410000⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩,
      ⟨4, 5, extendPacket5 0x72b01ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x32003200d00060, extendPacket5 0x11001100180030, extendPacket5 0x6600660014140330⟩,
      ⟨extendPacket5 0xc800c800250004, extendPacket5 0x140014001e0032, extendPacket5 0x6180618005054830⟩,
      ⟨extendPacket5 0x20002002a003a, extendPacket5 0x49004900390035, extendPacket5 0x660066011440942⟩,
      ⟨extendPacket5 0xa000a00df0022, extendPacket5 0x4d004d003f0039, extendPacket5 0x1e001e000554242⟩], [
      ⟨0, 1, extendPacket5 0x4b00⟩,
      ⟨0, 2, extendPacket5 0x6bc06bc013210302⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x2510000⟩,
      ⟨0, 5, extendPacket5 0x4b00780⟩,
      ⟨0, 6, extendPacket5 0x2a812a8100000000⟩,
      ⟨1, 2, extendPacket5 0x943⟩,
      ⟨1, 3, extendPacket5 0x302⟩,
      ⟨1, 4, extendPacket5 0x4b00032⟩,
      ⟨1, 5, extendPacket5 0x1610000⟩,
      ⟨2, 3, extendPacket5 0x780078000000000⟩,
      ⟨2, 4, extendPacket5 0x780078004b00000⟩,
      ⟨2, 5, extendPacket5 0x11db0548⟩,
      ⟨2, 6, extendPacket5 0x2fb12fb100000000⟩,
      ⟨3, 5, extendPacket5 0x1ca⟩,
      ⟨4, 5, extendPacket5 0x41b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x36003600330036, extendPacket5 0x430043000d0003, extendPacket5 0xa0a0a0a30031e00⟩,
      ⟨extendPacket5 0x2e002e00b50008, extendPacket5 0x4f004f00260004, extendPacket5 0x208a208a30481e00⟩,
      ⟨extendPacket5 0xd200d2000f0036, extendPacket5 0x51005100270003, extendPacket5 0x28502850004b0000⟩,
      ⟨extendPacket5 0xda00da00330036, extendPacket5 0x550055000d0003, extendPacket5 0x2d002d000000000⟩], [
      ⟨0, 1, extendPacket5 0x28312831041b1f81⟩,
      ⟨0, 2, extendPacket5 0x223a223a33000548⟩,
      ⟨0, 3, extendPacket5 0x287b287b00ab0000⟩,
      ⟨0, 4, extendPacket5 0x2a812a8106e10000⟩,
      ⟨0, 5, extendPacket5 0x1ca0000⟩,
      ⟨1, 2, extendPacket5 0x2fa02fa32611b03⟩,
      ⟨1, 3, extendPacket5 0x4a004a00000000⟩,
      ⟨1, 4, extendPacket5 0x6e10000⟩,
      ⟨2, 3, extendPacket5 0x8bb08bb309b0000⟩,
      ⟨2, 4, extendPacket5 0x2b002b000000000⟩,
      ⟨2, 5, extendPacket5 0x309b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x26002600630026, extendPacket5 0x4b004b0025000b, extendPacket5 0x1e001e0030031e00⟩,
      ⟨extendPacket5 0x40004003a0018, extendPacket5 0x5200520031000c, extendPacket5 0x1818181810c21e00⟩,
      ⟨extendPacket5 0x28002800190026, extendPacket5 0x5400540034000b, extendPacket5 0x780078020c10000⟩,
      ⟨extendPacket5 0xc000c00630026, extendPacket5 0x5600560025000b, extendPacket5 0x198019800000000⟩], [
      ⟨0, 1, extendPacket5 0x1f81⟩,
      ⟨0, 2, extendPacket5 0xc410c4121eb0548⟩,
      ⟨0, 3, extendPacket5 0x1801180100000000⟩,
      ⟨0, 4, extendPacket5 0x3280328000ab0000⟩,
      ⟨0, 5, extendPacket5 0x5d10000⟩,
      ⟨1, 2, extendPacket5 0x7ca07ca00001b03⟩,
      ⟨2, 3, extendPacket5 0x600060000000000⟩,
      ⟨2, 4, extendPacket5 0x2e312e3133ab0000⟩,
      ⟨2, 5, extendPacket5 0x2fa0000⟩,
      ⟨4, 5, extendPacket5 0x72b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18001800090016, extendPacket5 0xc000c003c0013, extendPacket5 0x780078008911e00⟩,
      ⟨extendPacket5 0x60006001d0028, extendPacket5 0x1b001b00460014, extendPacket5 0x618061840a11e00⟩,
      ⟨extendPacket5 0xe000e00b10016, extendPacket5 0x1f001f00540013, extendPacket5 0x198019848300000⟩], [
      ⟨0, 1, extendPacket5 0x4b01f81⟩,
      ⟨0, 2, extendPacket5 0xdc10dc103300548⟩,
      ⟨0, 4, extendPacket5 0x2a812a8106e10000⟩,
      ⟨0, 6, extendPacket5 0x5d10000⟩,
      ⟨1, 2, extendPacket5 0x7ca07ca02511b03⟩,
      ⟨1, 4, extendPacket5 0x6e10000⟩,
      ⟨1, 6, extendPacket5 0x40200000⟩,
      ⟨2, 3, extendPacket5 0xab0000⟩,
      ⟨2, 4, extendPacket5 0x2fb12fb100ab0000⟩,
      ⟨2, 5, extendPacket5 0xab0000⟩,
      ⟨2, 6, extendPacket5 0x41b0000⟩,
      ⟨3, 4, extendPacket5 0x8100000⟩,
      ⟨4, 5, extendPacket5 0x8100000⟩,
      ⟨4, 6, extendPacket5 0x48300000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
