import Levine.ChartWalshData.SignedPivot4_2426Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2426 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2426 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2426 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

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

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x6f006f00f1005f005e006c0078006d], 7, ![
    ⟨extendPacket1 0x79007900a2007900710071007900e2, extendPacket1 0x29812981420629815601560129814102⟩,
    ⟨extendPacket1 0xea00ea00f400e200e200e200e20079, extendPacket1 0x3e823e825f0841024102410241022981⟩,
    ⟨extendPacket1 0xfc00fc000800fc00fc00fc00fc00fc, extendPacket1 0x208820887f8020882088208820882088⟩,
    ⟨extendPacket1 0x480048007100480048004800480048, extendPacket1 0x7c847c8456017c847c847c847c847c84⟩,
    ⟨extendPacket1 0x580058005000500050005800500058, extendPacket1 0x7c907c900310031003107c9003107c90⟩,
    ⟨extendPacket1 0x600060006000680068006000600060, extendPacket1 0x340034003407cc07cc0034003400340⟩,
    ⟨extendPacket1 0xc800c800c000c800c800c800c800c8, extendPacket1 0x58a058a0272058a058a058a058a058a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x85008500080085004800480085001e, extendPacket1 0x50005000400050008000800050005, extendPacket1 0x90909094b00090934804c8009096180⟩,
      ⟨extendPacket1 0x1600160085001e00210029001e0085, extendPacket1 0x60006000a00060011001100060006, extendPacket1 0x140a140a090961804411089161800909⟩,
      ⟨extendPacket1 0x48004800270048004e004600480048, extendPacket1 0x80008000b00080016001600080008, extendPacket1 0x4c804c800303780060180c1278007800⟩,
      ⟨extendPacket1 0x21002100f2002f003f0037002f002f, extendPacket1 0x1100110011000f00170017000f000f, extendPacket1 0x11111111411410891089480310891089⟩,
      ⟨extendPacket1 0x4e004e00060085004800480085001e, extendPacket1 0x160016001300050008000800050005, extendPacket1 0x40924092001e00000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1420142002fd61d55301403761d561d5⟩,
      ⟨0, 2, extendPacket1 0x9c909c9427029d61089403729d641c8⟩,
      ⟨0, 3, extendPacket1 0x888088802fb79391420442279795141⟩,
      ⟨0, 4, extendPacket1 0x5570557408b00001532449e00000000⟩,
      ⟨1, 2, extendPacket1 0x1ca81ca80970419861d5000041d829d6⟩,
      ⟨1, 3, extendPacket1 0x4a904a908885111000004a951517969⟩,
      ⟨1, 4, extendPacket1 0x1036103601f80000021100bc00000000⟩,
      ⟨1, 6, extendPacket1 0x60946094000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x442244220000108920a0000010891089⟩,
      ⟨2, 4, extendPacket1 0x41604160000000021b2041500000000⟩,
      ⟨2, 6, extendPacket1 0x28972897000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x408b408b000000000000088800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xec00ec00210031001800f200310031, extendPacket1 0x1c001c001800090018001a0009000a, extendPacket1 0x20942094111155002a80411455005005⟩,
      ⟨extendPacket1 0x60006002900370006000e00370021, extendPacket1 0x1e001e001c0017001e001e00170012, extendPacket1 0x1e001e0891410a0a0a001e410a1111⟩,
      ⟨extendPacket1 0x1900190036001800190011001800f2, extendPacket1 0x210021002300180021002100180019, extendPacket1 0x20c120c118061e0020c141411e004114⟩,
      ⟨extendPacket1 0xf000f003e00060007000f00060031, extendPacket1 0x2700270027001e00270027001e000a, extendPacket1 0x4b004b01860a0a004b004b0a0a0000⟩], [
      ⟨0, 1, extendPacket1 0x11771177180148ee4633055748ae41c8⟩,
      ⟨0, 2, extendPacket1 0x2969296901fe01fe225d408b01fe0000⟩,
      ⟨0, 3, extendPacket1 0x20a020a0000055b806b806e855f800bd⟩,
      ⟨0, 4, extendPacket1 0x20a020a0000000004422442200004175⟩,
      ⟨0, 5, extendPacket1 0x20a020a0438800004422442200000000⟩,
      ⟨0, 6, extendPacket1 0x30963096438800000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x2ad341750000417541750000⟩,
      ⟨1, 3, extendPacket1 0xbf00bf1b02408b0d334422408b0557⟩,
      ⟨1, 4, extendPacket1 0xbf00bf180143654067014243250557⟩,
      ⟨1, 5, extendPacket1 0x1fe01fe5f2000004067014200000000⟩,
      ⟨1, 6, extendPacket1 0x62d000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x4a904a902fb0888282800bc08880000⟩,
      ⟨2, 4, extendPacket1 0x4a904a901f80303204c00bc03030000⟩,
      ⟨2, 5, extendPacket1 0x1fe01fe04a90000204c01fe00000000⟩,
      ⟨2, 6, extendPacket1 0x28972897000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x142007aa04a914201034⟩,
      ⟨3, 5, extendPacket1 0x4a907aa00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x310031002f0067001e001e00670046, extendPacket1 0x90009000f00070006000600070015, extendPacket1 0x55005500208a4803208a208a4803140a⟩,
      ⟨extendPacket1 0x270027000e0029003900390029003f, extendPacket1 0xf000f001700110009000900110017, extendPacket1 0x4b004b00208a08912a802a800891140a⟩,
      ⟨extendPacket1 0x280028002f004e00270027004e0046, extendPacket1 0x280028000f0016000f000f00160015, extendPacket1 0x1e001e00000040920a0a0a0a40920000⟩], [
      ⟨0, 1, extendPacket1 0xedc0edc0551099b4276427609db4036⟩,
      ⟨0, 2, extendPacket1 0x9760976000001132618264801530000⟩,
      ⟨0, 3, extendPacket1 0x65250025002500250020000⟩,
      ⟨0, 4, extendPacket1 0x303099b0000000009db0000⟩,
      ⟨0, 5, extendPacket1 0x8880888000000000000000000000000⟩,
      ⟨0, 6, extendPacket1 0x30963096000030c414cc149c30840000⟩,
      ⟨1, 2, extendPacket1 0x65406540000000020a020a000000888⟩,
      ⟨1, 3, extendPacket1 0x1f800004803480300004422⟩,
      ⟨1, 4, extendPacket1 0x4a901130000000001530000⟩,
      ⟨1, 5, extendPacket1 0x179c179c000000000000000000000000⟩,
      ⟨1, 6, extendPacket1 0x60946094000000000000000000003094⟩,
      ⟨2, 3, extendPacket1 0x4422442220a000002409240900000000⟩,
      ⟨2, 4, extendPacket1 0x20a001130000000001530000⟩,
      ⟨2, 6, extendPacket1 0x28c528c4289428852895⟩,
      ⟨3, 4, extendPacket1 0x7aa408b00000000408b0000⟩,
      ⟨3, 6, extendPacket1 0x3480348000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426
