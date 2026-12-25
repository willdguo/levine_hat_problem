import Levine.ChartWalshData.SignedPivot4_3532Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet5 = true)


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
def block5 : Section.Block 4 3532 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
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
def extendPacket6 := widen 8 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 8 2 [0xfc00fd00760075], 7, ![
    ⟨extendPacket6 0x79002a00b100e2, extendPacket6 0x2b81198253216122⟩,
    ⟨extendPacket6 0x2a007100220071, extendPacket6 0x1982540166025401⟩,
    ⟨extendPacket6 0x3c003c00080008, extendPacket6 0x78807887f807f80⟩,
    ⟨extendPacket6 0x88008800800080, extendPacket6 0x7984798406040604⟩,
    ⟨extendPacket6 0x90009000500050, extendPacket6 0x610061001300130⟩,
    ⟨extendPacket6 0x60006000600060, extendPacket6 0x140014001400140⟩,
    ⟨extendPacket6 0xc000c000f400f4, extendPacket6 0x72007207f287f28⟩], [
    ⟨16, [
      ⟨extendPacket6 0x45001600ac0082, extendPacket6 0x5000500540021, extendPacket6 0x24091e0001986060⟩,
      ⟨extendPacket6 0x1600ac000e0068, extendPacket6 0x60014005e0024, extendPacket6 0x140a0198001e6600⟩,
      ⟨extendPacket6 0xac0086009c0019, extendPacket6 0x14001500640026, extendPacket6 0x198181801e020c1⟩,
      ⟨extendPacket6 0x860069000f0002, extendPacket6 0x16001a00670029, extendPacket6 0x1818028504c82222⟩,
      ⟨extendPacket6 0x1800f0001c006f, extendPacket6 0x180030006c0047, extendPacket6 0x6180055002a80483⟩,
      ⟨extendPacket6 0x17000900660082, extendPacket6 0x3f003a007a0021, extendPacket6 0x4803005506060000⟩], [
      ⟨0, 1, extendPacket6 0x123f01e001e0603b⟩,
      ⟨0, 2, extendPacket6 0x2dda05d901e004b7⟩,
      ⟨0, 3, extendPacket6 0x7bd901e00000603b⟩,
      ⟨0, 4, extendPacket6 0x20051a3900000000⟩,
      ⟨0, 5, extendPacket6 0x8070000035601da⟩,
      ⟨0, 6, extendPacket6 0x48e0356⟩,
      ⟨1, 2, extendPacket6 0xcb00000048e4750⟩,
      ⟨1, 3, extendPacket6 0x408b00000601468a⟩,
      ⟨1, 4, extendPacket6 0x123f023806380000⟩,
      ⟨1, 5, extendPacket6 0x8f055703560557⟩,
      ⟨1, 6, extendPacket6 0x4b7⟩,
      ⟨2, 3, extendPacket6 0x42b20000028f0601⟩,
      ⟨2, 4, extendPacket6 0x60101e00000⟩,
      ⟨2, 5, extendPacket6 0x28f01da⟩,
      ⟨2, 6, extendPacket6 0x1e0⟩,
      ⟨3, 4, extendPacket6 0x23800390000⟩,
      ⟨3, 5, extendPacket6 0x408b016e028f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4a006c002a0008, extendPacket6 0x22005400060004, extendPacket6 0x10c2061819806600⟩,
      ⟨extendPacket6 0xf001d00690062, extendPacket6 0x270056001d0009, extendPacket6 0x4b42092a800606⟩,
      ⟨extendPacket6 0xf000a0004a00f1, extendPacket6 0x3000600026000a, extendPacket6 0x550066010c25005⟩,
      ⟨extendPacket6 0x1000200120013, extendPacket6 0x3900690032000b, extendPacket6 0x1144424222223003⟩,
      ⟨extendPacket6 0xd006b001a0008, extendPacket6 0x4d007300360004, extendPacket6 0x285003301e00000⟩,
      ⟨extendPacket6 0x6c006c002a0008, extendPacket6 0x54005400060004, extendPacket6 0x618000000000000⟩], [
      ⟨0, 1, extendPacket6 0x8f055723dc75df⟩,
      ⟨0, 2, extendPacket6 0x68e06010eb06001⟩,
      ⟨0, 3, extendPacket6 0x1089416b468a628d⟩,
      ⟨0, 4, extendPacket6 0x76e13df00000000⟩,
      ⟨0, 5, extendPacket6 0x239116910b00000⟩,
      ⟨0, 6, extendPacket6 0x3d9023800000000⟩,
      ⟨1, 2, extendPacket6 0x8f408b29db0356⟩,
      ⟨1, 3, extendPacket6 0x108944b26001028c⟩,
      ⟨1, 4, extendPacket6 0x1089523a028f0000⟩,
      ⟨1, 5, extendPacket6 0x543b22050000⟩,
      ⟨1, 6, extendPacket6 0x16e00000000⟩,
      ⟨2, 3, extendPacket6 0x2b6060108880601⟩,
      ⟨2, 4, extendPacket6 0x23904b70a070000⟩,
      ⟨2, 5, extendPacket6 0x5d802b600000000⟩,
      ⟨2, 6, extendPacket6 0x5d8000000000000⟩,
      ⟨3, 4, extendPacket6 0x8f000000000000⟩,
      ⟨3, 5, extendPacket6 0x16f01e000000000⟩,
      ⟨3, 6, extendPacket6 0x8f000000000000⟩,
      ⟨4, 5, extendPacket6 0x239023801e00000⟩,
      ⟨4, 6, extendPacket6 0x356016e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2a002a0001006a, extendPacket6 0x200010039000d, extendPacket6 0x19801980055010a4⟩,
      ⟨extendPacket6 0x5300670009001b, extendPacket6 0x30007003d000f, extendPacket6 0x3003480328500483⟩,
      ⟨extendPacket6 0x3c004a00450011, extendPacket6 0x4002100410022, extendPacket6 0x78010c224091441⟩,
      ⟨extendPacket6 0x6f00110015000a, extendPacket6 0x700220051002d, extendPacket6 0x483414109090066⟩,
      ⟨extendPacket6 0x19002a0001006a, extendPacket6 0x2100010039000d, extendPacket6 0x2a80000000000000⟩], [
      ⟨0, 1, extendPacket6 0x39e448030000548f⟩,
      ⟨0, 2, extendPacket6 0x7e1080606384151⟩,
      ⟨0, 3, extendPacket6 0x468a4151⟩,
      ⟨0, 4, extendPacket6 0x28f0000⟩,
      ⟨0, 5, extendPacket6 0x2ab411e70000416b⟩,
      ⟨1, 2, extendPacket6 0x4b74005220557d9⟩,
      ⟨1, 3, extendPacket6 0x66005603⟩,
      ⟨1, 4, extendPacket6 0x24040000⟩,
      ⟨1, 5, extendPacket6 0x416b24045555⟩,
      ⟨1, 6, extendPacket6 0x24040000⟩,
      ⟨2, 3, extendPacket6 0x9510000⟩,
      ⟨2, 4, extendPacket6 0x390000⟩,
      ⟨2, 5, extendPacket6 0x9510356⟩,
      ⟨2, 6, extendPacket6 0x9510000⟩,
      ⟨3, 5, extendPacket6 0x356⟩,
      ⟨4, 6, extendPacket6 0x28f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xa2000e00610007, extendPacket6 0xa001d00190063, extendPacket6 0x6006210c44110942⟩,
      ⟨extendPacket6 0x6100620067009c, extendPacket6 0x19004900430064, extendPacket6 0x44112222480301e0⟩,
      ⟨extendPacket6 0xe0013006f000f, extendPacket6 0x1e004b00470067, extendPacket6 0x21120303140a208a⟩,
      ⟨extendPacket6 0x62000500860014, extendPacket6 0x4a004e00520068, extendPacket6 0x606002d18182828⟩,
      ⟨extendPacket6 0x3000e00610007, extendPacket6 0x53001d00190063, extendPacket6 0x303000000000000⟩], [
      ⟨0, 1, extendPacket6 0x123f543b45e520b0⟩,
      ⟨0, 2, extendPacket6 0x24b2168818382a8e⟩,
      ⟨0, 3, extendPacket6 0x53db508c46b32150⟩,
      ⟨0, 4, extendPacket6 0x223c01e0503b0000⟩,
      ⟨0, 5, extendPacket6 0x4151⟩,
      ⟨0, 6, extendPacket6 0x8f0238423d028c⟩,
      ⟨1, 2, extendPacket6 0x4b7123f05570888⟩,
      ⟨1, 3, extendPacket6 0x408b143e06010000⟩,
      ⟨1, 4, extendPacket6 0x239000006380000⟩,
      ⟨1, 5, extendPacket6 0x45dc⟩,
      ⟨1, 6, extendPacket6 0x16e0601003a⟩,
      ⟨2, 3, extendPacket6 0x24b300000952⟩,
      ⟨2, 4, extendPacket6 0x4b7008e0a070000⟩,
      ⟨2, 5, extendPacket6 0x557⟩,
      ⟨2, 6, extendPacket6 0x557016e0039003a⟩,
      ⟨3, 4, extendPacket6 0x408b200400390000⟩,
      ⟨3, 6, extendPacket6 0x8f20040000003a⟩,
      ⟨4, 6, extendPacket6 0x390000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x5c003c00220067, extendPacket6 0x24000400020043, extendPacket6 0x4c8078066004803⟩,
      ⟨extendPacket6 0xa0005c001b001e, extendPacket6 0x600024000f0045, extendPacket6 0x66004c84c80410a⟩,
      ⟨extendPacket6 0x2000700680005, extendPacket6 0x6a00270024004a, extendPacket6 0x222203482a800909⟩,
      ⟨extendPacket6 0x14003c00220067, extendPacket6 0x6c000400020043, extendPacket6 0x2828000000000000⟩,
      ⟨extendPacket6 0x1a003c00220067, extendPacket6 0x72000400020043, extendPacket6 0x8a2000000000000⟩], [
      ⟨0, 1, extendPacket6 0x88800000000416b⟩,
      ⟨0, 2, extendPacket6 0x255202384a8c4b6f⟩,
      ⟨0, 3, extendPacket6 0x8880000468a40b1⟩,
      ⟨0, 4, extendPacket6 0x968000000000000⟩,
      ⟨0, 5, extendPacket6 0x2b6116900000000⟩,
      ⟨0, 6, extendPacket6 0x5d800000000028c⟩,
      ⟨1, 2, extendPacket6 0xab102382c8c0000⟩,
      ⟨1, 3, extendPacket6 0x208a00000601408b⟩,
      ⟨1, 4, extendPacket6 0x8f000000000000⟩,
      ⟨1, 5, extendPacket6 0x155022050000⟩,
      ⟨1, 6, extendPacket6 0x3a⟩,
      ⟨2, 3, extendPacket6 0x239000008880952⟩,
      ⟨2, 5, extendPacket6 0x1e002b608880000⟩,
      ⟨2, 6, extendPacket6 0x43800000000003a⟩,
      ⟨3, 6, extendPacket6 0x3a⟩,
      ⟨4, 6, extendPacket6 0x16f000000000000⟩,
      ⟨5, 6, extendPacket6 0x356000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6e00a2001d0016, extendPacket6 0x3e000900550041, extendPacket6 0x208a600642090a0a⟩,
      ⟨extendPacket6 0x1b006e00060096, extendPacket6 0x4b003d005a0049, extendPacket6 0x8a220940a0a1806⟩,
      ⟨extendPacket6 0x15000b0007000d, extendPacket6 0x5500530063004e, extendPacket6 0x282840924803120c⟩], [
      ⟨0, 1, extendPacket6 0x3b5244b246b35038⟩,
      ⟨0, 2, extendPacket6 0x5d807e14e3b423d⟩,
      ⟨0, 3, extendPacket6 0x3b52408b476a02b6⟩,
      ⟨0, 4, extendPacket6 0x96811e7408b0000⟩,
      ⟨0, 5, extendPacket6 0x208a0000408b0000⟩,
      ⟨0, 6, extendPacket6 0x255213df048e028c⟩,
      ⟨1, 2, extendPacket6 0xa3e02b600005002⟩,
      ⟨1, 3, extendPacket6 0x44b2408b028c⟩,
      ⟨1, 4, extendPacket6 0x8f523a028f0000⟩,
      ⟨1, 5, extendPacket6 0x8f0000028f0000⟩,
      ⟨1, 6, extendPacket6 0x16f50020039003a⟩,
      ⟨2, 3, extendPacket6 0x239260509510a04⟩,
      ⟨2, 4, extendPacket6 0x2b60a070000⟩,
      ⟨2, 5, extendPacket6 0x8f02b60a070000⟩,
      ⟨2, 6, extendPacket6 0x16f03560039003a⟩,
      ⟨3, 4, extendPacket6 0x223c00000000⟩,
      ⟨3, 5, extendPacket6 0x200400000000⟩,
      ⟨3, 6, extendPacket6 0x1e000000039003a⟩,
      ⟨4, 5, extendPacket6 0x23800000000⟩,
      ⟨4, 6, extendPacket6 0x16f035600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6d001800080065, extendPacket6 0x6d00180004006a, extendPacket6 0x122134803300002d⟩,
      ⟨extendPacket6 0x63001f0013006d, extendPacket6 0x73003f000b006e, extendPacket6 0x122134803300002d⟩], [
      ⟨0, 1, extendPacket6 0x3d9443c35540000⟩,
      ⟨0, 2, extendPacket6 0xb51000011500000⟩,
      ⟨0, 3, extendPacket6 0x3d9708857da4151⟩,
      ⟨0, 4, extendPacket6 0x7e1000000000000⟩,
      ⟨0, 6, extendPacket6 0x5d8000000000000⟩,
      ⟨1, 2, extendPacket6 0x180114b022050601⟩,
      ⟨1, 3, extendPacket6 0x1089343a6001468a⟩,
      ⟨1, 4, extendPacket6 0x1089000000000000⟩,
      ⟨1, 5, extendPacket6 0x143e00000000⟩,
      ⟨1, 6, extendPacket6 0x1e0000000000000⟩,
      ⟨2, 3, extendPacket6 0x24b300000557⟩,
      ⟨2, 6, extendPacket6 0x1e000000000003a⟩,
      ⟨3, 5, extendPacket6 0x208a00000000⟩,
      ⟨3, 6, extendPacket6 0x1e0000000000000⟩,
      ⟨4, 6, extendPacket6 0x16f000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
