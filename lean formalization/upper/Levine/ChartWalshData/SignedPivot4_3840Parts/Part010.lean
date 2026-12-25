import Levine.ChartWalshData.SignedPivot4_3840Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 3840 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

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

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 3 0

def packet5 : Section.Packet :=
  ⟨3, masks 8 3 [0x8a008a008a008a00af0082004a0084], 7, ![
    ⟨extendPacket5 0x710071007100710071007100b10071, extendPacket5 0x5001500150015001500150010d015001⟩,
    ⟨extendPacket5 0x340034003400340022003400340022, extendPacket5 0x78087808780878086602780878086602⟩,
    ⟨extendPacket5 0xe200e200e200e20034000800e20008, extendPacket5 0x3b023b023b023b0278087f803b027f80⟩,
    ⟨extendPacket5 0x400040004000400040004000800040, extendPacket5 0x5240524052405240524052458240524⟩,
    ⟨extendPacket5 0x500050005000500050005000900050, extendPacket5 0x5300530053005300530053058300530⟩,
    ⟨extendPacket5 0x6000600060006000a0006000a00060, extendPacket5 0x5400540054005405840054058400540⟩,
    ⟨extendPacket5 0xc800c800c800c800c800e200c800f4, extendPacket5 0x228022802280228022803b0222802508⟩], [
    ⟨16, [
      ⟨extendPacket5 0xd600d600d600d60022003c00340008, extendPacket5 0x60006000600060002000600020004, extendPacket5 0x410a410a410a410a6600078078000780⟩,
      ⟨extendPacket5 0x150015001500150034007c00050013, extendPacket5 0x130013001300130004000e000b000b, extendPacket5 0x2121212121212121780002a82d000303⟩,
      ⟨extendPacket5 0x110011001100110016000d0011001b, extendPacket5 0x210021002100210006000f0021000f, extendPacket5 0x55005500550055000a0a002d55000483⟩,
      ⟨extendPacket5 0x140014001400140013001500340008, extendPacket5 0x2a002a002a002a000b001300020004, extendPacket5 0x282828282828282830032d0000000000⟩,
      ⟨extendPacket5 0x10001000100010005001400340008, extendPacket5 0x39003900390039000d002a00020004, extendPacket5 0x55005500550055002d282800000000⟩,
      ⟨extendPacket5 0x2a002a002a002a0003000c00340008, extendPacket5 0x440044004400440013003600020004, extendPacket5 0x19801980198019800033007800000000⟩,
      ⟨extendPacket5 0xb000b000b000b009b000100340008, extendPacket5 0x550055005500550043003900020004, extendPacket5 0x4b004b004b004b00483005500000000⟩,
      ⟨extendPacket5 0xa000a000a000a00d8003c00340008, extendPacket5 0x6c006c006c006c0058000600020004, extendPacket5 0x660066006600662094000000000000⟩], [
      ⟨0, 1, extendPacket5 0x60836083608360833657388b65d454dc⟩,
      ⟨0, 2, extendPacket5 0x52805280528052801049145f000043dd⟩,
      ⟨0, 3, extendPacket5 0x115d115d115d115d003400001c000000⟩,
      ⟨0, 4, extendPacket5 0x407f10bf00000000⟩,
      ⟨0, 5, extendPacket5 0x415f415f415f415f0000115d05020000⟩,
      ⟨0, 6, extendPacket5 0x28202820282028242c9000000000000⟩,
      ⟨1, 2, extendPacket5 0x80a080a080a080a6a0b115d00005782⟩,
      ⟨1, 3, extendPacket5 0x388b388b388b388b028220be00000000⟩,
      ⟨1, 4, extendPacket5 0x2880288028802880627738bf00000000⟩,
      ⟨1, 5, extendPacket5 0x388b388b388b388b000031d750020000⟩,
      ⟨1, 6, extendPacket5 0x180118011801180164d7000000000000⟩,
      ⟨2, 3, extendPacket5 0x536053605360536107d0bde21890780⟩,
      ⟨2, 4, extendPacket5 0xabc0abc0abc0abc0000053600000000⟩,
      ⟨2, 5, extendPacket5 0x1560156015601560000095c00000000⟩,
      ⟨2, 6, extendPacket5 0x1560156015601560000000000000000⟩,
      ⟨3, 4, extendPacket5 0x4540454045404540034003400000000⟩,
      ⟨3, 5, extendPacket5 0x502050205020502000001d600000000⟩,
      ⟨3, 6, extendPacket5 0x53605360536053602b6000000000000⟩,
      ⟨4, 5, extendPacket5 0x1560156015601560000000000000000⟩,
      ⟨4, 6, extendPacket5 0x2b602b602b602b602b6000000000000⟩,
      ⟨5, 6, extendPacket5 0x1560156015601560000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x340034003400340015003400150003, extendPacket5 0x20002000200020015000200130013, extendPacket5 0x78007800780078000c2178002d000033⟩,
      ⟨extendPacket5 0x5000500050005000600080014000b, extendPacket5 0xb000b000b000b001e0004002a0017, extendPacket5 0x2d2d2d2d2d2d2d2d14142d0078000033⟩,
      ⟨extendPacket5 0x6100610061006100c1000500010003, extendPacket5 0x190019001900190039000b00390013, extendPacket5 0x50055005500550050055002d55000000⟩,
      ⟨extendPacket5 0x4000400040004000a006100150003, extendPacket5 0x32003200320032006a001900130013, extendPacket5 0x780078007800781860500500000000⟩,
      ⟨extendPacket5 0x700070007000700015000400150003, extendPacket5 0x380038003800380015003200130013, extendPacket5 0x5500550055005500000007800000000⟩,
      ⟨extendPacket5 0x340034003400340015007000150003, extendPacket5 0x20002000200020015003800130013, extendPacket5 0x55000000000⟩], [
      ⟨0, 1, extendPacket5 0x68896889688968890000408965d45280⟩,
      ⟨0, 2, extendPacket5 0x51545154515451544803000000004201⟩,
      ⟨0, 3, extendPacket5 0x5462546254625462145f51e005020000⟩,
      ⟨0, 4, extendPacket5 0x40094009400940095036408900000000⟩,
      ⟨0, 5, extendPacket5 0x404b00001c000000⟩,
      ⟨0, 6, extendPacket5 0x500251d400000000⟩,
      ⟨1, 2, extendPacket5 0x51545154515451544c15280000005002⟩,
      ⟨1, 3, extendPacket5 0x25bc25bc25bc25bc003408be28e10000⟩,
      ⟨1, 4, extendPacket5 0x103f103f103f103f445d10bf78e30000⟩,
      ⟨1, 5, extendPacket5 0x95c095c095c095c445d095c00000000⟩,
      ⟨1, 6, extendPacket5 0x445d51d400000000⟩,
      ⟨2, 3, extendPacket5 0xd080d080d080d081c170f0a00000000⟩,
      ⟨2, 4, extendPacket5 0x34050200000034⟩,
      ⟨2, 5, extendPacket5 0xd080d080d080d0818010f0a21890000⟩,
      ⟨3, 4, extendPacket5 0x5360536053605360422003400000000⟩,
      ⟨3, 5, extendPacket5 0x460046004600460041601e200000000⟩,
      ⟨3, 6, extendPacket5 0x422078000000000⟩,
      ⟨4, 5, extendPacket5 0x87c000000000000⟩,
      ⟨5, 6, extendPacket5 0x848078000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1b001b001b001b0019001d00040002, extendPacket5 0x4d004d004d004d006100170032002a, extendPacket5 0x4830483048304830a41420978000066⟩,
      ⟨extendPacket5 0xf000f000f000f000f0018001b000a, extendPacket5 0x670067006700670067001c004d002e, extendPacket5 0x4830483048304830483078048030066⟩,
      ⟨extendPacket5 0x1b001b001b001b001c00d6000f0002, extendPacket5 0x4d004d004d004d006c00420067002a, extendPacket5 0x660410a30030000⟩,
      ⟨extendPacket5 0x1b001b001b001b001a009b00040002, extendPacket5 0x4d004d004d004d007200450032002a, extendPacket5 0x8a2048300000000⟩], [
      ⟨0, 1, extendPacket5 0x180118011801180164d7108b61d50000⟩,
      ⟨0, 2, extendPacket5 0x580858085808580830c3578200000000⟩,
      ⟨0, 3, extendPacket5 0x100b100b100b100b5002000018010000⟩,
      ⟨0, 4, extendPacket5 0x5002408900000000⟩,
      ⟨0, 5, extendPacket5 0x100b100b100b100b584a000001030000⟩,
      ⟨0, 6, extendPacket5 0x282415f00000000⟩,
      ⟨1, 2, extendPacket5 0x53d653d653d653d6041612097b560502⟩,
      ⟨1, 3, extendPacket5 0x1d031d031d031d0342c9000060e20000⟩,
      ⟨1, 4, extendPacket5 0x46eb088a78e30000⟩,
      ⟨1, 5, extendPacket5 0x18011801180118016889000048030780⟩,
      ⟨1, 6, extendPacket5 0x2820282028202820000415f7a550000⟩,
      ⟨2, 3, extendPacket5 0xf8a0f8a0f8a0f8a1c230780208a0034⟩,
      ⟨2, 4, extendPacket5 0x18010d8800000000⟩,
      ⟨2, 5, extendPacket5 0xf8a0f8a0f8a0f8a30c300000103065c⟩,
      ⟨2, 6, extendPacket5 0x282458b00000000⟩,
      ⟨3, 4, extendPacket5 0x422000000000000⟩,
      ⟨3, 5, extendPacket5 0x5020502050205020848000000000000⟩,
      ⟨3, 6, extendPacket5 0x2820282028202820000000000000000⟩,
      ⟨4, 6, extendPacket5 0x282000000000000⟩,
      ⟨5, 6, extendPacket5 0x2820282028202820000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
