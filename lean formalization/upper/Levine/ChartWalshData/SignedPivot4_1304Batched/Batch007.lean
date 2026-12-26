import Levine.ChartWalshData.SignedPivot4_1304Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 1304 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1304 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 1304 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 3 0

def packet7 : Section.Packet :=
  ⟨3, masks 8 3 [0x2100af002c00aa002900a200a70024], 7, ![
    ⟨extendPacket7 0xd2003100390039007a00f100310091, extendPacket7 0x424255012a812a811f82712155017741⟩,
    ⟨extendPacket7 0x440072007a00e400ec00e4007200d2, extendPacket7 0x7e4860021f825c0823885c0860024242⟩,
    ⟨extendPacket7 0x800ec00e400720031000800080008, extendPacket7 0x7f8023885c08600255017f807f807f80⟩,
    ⟨extendPacket7 0x100010001000100010001000100010, extendPacket7 0x40004000400040004000400040004⟩,
    ⟨extendPacket7 0x3100880080008800800072002400e4, extendPacket7 0x55015d9022105d902210600278285c08⟩,
    ⟨extendPacket7 0x8000c800c000c800c0004000400080, extendPacket7 0x22105ba024205ba02420063006302210⟩,
    ⟨extendPacket7 0xc000a000a800a000a800a000a000c0, extendPacket7 0x242022405dc022405dc0224022402420⟩], [
    ⟨16, [
      ⟨extendPacket7 0x31003100b9006c006c002a00210001, extendPacket7 0x100001001100120012003c00090029, extendPacket7 0x55005500089101980198198005051111⟩,
      ⟨extendPacket7 0x390016001e000e0016002300290009, extendPacket7 0x1400160016001e00130051000d002d, extendPacket7 0x2a8006182112208a1212030302850891⟩,
      ⟨extendPacket7 0x210027008300830027002b00220083, extendPacket7 0x1800170023002500170055002a0043, extendPacket7 0x5050303112211220303048306061122⟩,
      ⟨extendPacket7 0x29002400240005001d0026002a001a, extendPacket7 0x1c00240024002b0026005a002e0046, extendPacket7 0x28550282828212110891e00018608a2⟩,
      ⟨extendPacket7 0x60003001d0011006c002a00210001, extendPacket7 0x2b0033002500510012003c00090029, extendPacket7 0x1e1e0033108911110000000000000000⟩,
      ⟨extendPacket7 0xe003100b9006c006c002a00210001, extendPacket7 0x2f0001001100120012003c00090029, extendPacket7 0x1e0000000000000000000000000000⟩,
      ⟨extendPacket7 0x12003100b9006c006c002a00210001, extendPacket7 0x410001001100120012003c00090029, extendPacket7 0x66000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket7 0x3c106468014220432510714064d0332a⟩,
      ⟨0, 2, extendPacket7 0x56237830a9b20f21293378373990ef1⟩,
      ⟨0, 3, extendPacket7 0x28cb0000110800001108⟩,
      ⟨0, 4, extendPacket7 0x4390059028b908393130714011300000⟩,
      ⟨0, 5, extendPacket7 0x10312031090911080000052810ca⟩,
      ⟨0, 6, extendPacket7 0x42110000000008390000000000001420⟩,
      ⟨1, 2, extendPacket7 0x2e49410a1562307b05280f4143da08cb⟩,
      ⟨1, 3, extendPacket7 0x18010000000008390000141100000000⟩,
      ⟨1, 4, extendPacket7 0x3c100000217318b000ca70c100000000⟩,
      ⟨1, 5, extendPacket7 0x1801403305eb18b000ca180100002261⟩,
      ⟨1, 6, extendPacket7 0x24110000000018010000180100000000⟩,
      ⟨2, 3, extendPacket7 0x181000000002043000002d000000888⟩,
      ⟨2, 4, extendPacket7 0x63300b8021321c2014b214211300000⟩,
      ⟨2, 5, extendPacket7 0x63300b80c2120f2014b018102e80b9a⟩,
      ⟨2, 6, extendPacket7 0x18100000da0⟩,
      ⟨3, 4, extendPacket7 0x1810000000000000000⟩,
      ⟨3, 5, extendPacket7 0xb10000000000000000⟩,
      ⟨4, 5, extendPacket7 0xb8000000000000000000000000⟩,
      ⟨4, 6, extendPacket7 0x1300000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2700210039007c0006001500080011, extendPacket7 0x3300090001001a001b000300040021, extendPacket7 0x90905052a8001981212090919804411⟩,
      ⟨extendPacket7 0x2f000600a9000b002c000800150019, extendPacket7 0x37001e001900350022000400110025, extendPacket7 0x1089060608914c8002a8198009092211⟩,
      ⟨extendPacket7 0x1a0015000e00d2000d001d001d0012, extendPacket7 0x450025001e0044002e000700150042, extendPacket7 0x19800528601842421089108910896600⟩,
      ⟨extendPacket7 0x27000500d20026000b001500080011, extendPacket7 0x33002d0042004e0035000300040021, extendPacket7 0x2d42420a0a0033000000000000⟩,
      ⟨extendPacket7 0x270022000f00010006001500080011, extendPacket7 0x33003a00470059001b000300040021, extendPacket7 0x606004b05500000000000000000⟩], [
      ⟨0, 1, extendPacket7 0x6140073b2eb20732198000004730⟩,
      ⟨0, 2, extendPacket7 0x60c1268b60c817bb018101812261⟩,
      ⟨0, 3, extendPacket7 0x52828b920f2014b000000000000⟩,
      ⟨0, 4, extendPacket7 0x28b90f7015a1000019800000⟩,
      ⟨0, 5, extendPacket7 0x408b00000888156b0000000067c2⟩,
      ⟨0, 6, extendPacket7 0x351287a0000000000006600⟩,
      ⟨1, 2, extendPacket7 0x88841b200c3245b014b088800000351⟩,
      ⟨1, 3, extendPacket7 0xc2100ca000000000000⟩,
      ⟨1, 4, extendPacket7 0x19800000203141bb02d0000000000000⟩,
      ⟨1, 5, extendPacket7 0x1801408b000044930463000000002261⟩,
      ⟨1, 6, extendPacket7 0x18010000000004180000000000000000⟩,
      ⟨2, 3, extendPacket7 0xb840482043014b000000000000⟩,
      ⟨2, 4, extendPacket7 0x1810000425b00000351000008880000⟩,
      ⟨2, 5, extendPacket7 0x1810351000000000528000000000312⟩,
      ⟨2, 6, extendPacket7 0x1810000404860790000000000000000⟩,
      ⟨3, 4, extendPacket7 0x21a000000000000⟩,
      ⟨3, 5, extendPacket7 0xb8000000000000000000000000⟩,
      ⟨3, 6, extendPacket7 0x2610000000000000000⟩,
      ⟨4, 5, extendPacket7 0x679000000000000⟩,
      ⟨4, 6, extendPacket7 0x3510000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x800130029002700d2000500180008, extendPacket7 0x4003b000900170041000b000c0004, extendPacket7 0x1e0033002a8003034242090919801e00⟩,
      ⟨extendPacket7 0x1600d20003002c002e001800050026, extendPacket7 0x23004200330022004b000c0019001a, extendPacket7 0x1e00424230030780410a198009091e00⟩,
      ⟨extendPacket7 0x8000f0026000f001f000d000d0008, extendPacket7 0x40047004e0047004f000f001d0004, extendPacket7 0x10c21e00048304c8108910890000⟩,
      ⟨extendPacket7 0x8002e001f00270028000500180008, extendPacket7 0x4004e004f00170050000b000c0004, extendPacket7 0x6180048300000780000000000000⟩], [
      ⟨0, 1, extendPacket7 0x3c10204a11080c902173198000001420⟩,
      ⟨0, 2, extendPacket7 0x559202130a5844e8018101811842⟩,
      ⟨0, 3, extendPacket7 0x5002203100000463000000001732⟩,
      ⟨0, 4, extendPacket7 0x500222e123a327c0000019801a92⟩,
      ⟨0, 5, extendPacket7 0x22685002245b0a580000000000000000⟩,
      ⟨0, 6, extendPacket7 0x526a090900b14291000000000000⟩,
      ⟨1, 2, extendPacket7 0x1e32222218c20c2144e8088800000a58⟩,
      ⟨1, 3, extendPacket7 0x104a00000000000000000000⟩,
      ⟨1, 4, extendPacket7 0x60c132ab00000000000000000000⟩,
      ⟨1, 5, extendPacket7 0x1ce260c1104a0c900000000000000000⟩,
      ⟨1, 6, extendPacket7 0x6211129a442202d0000000000000⟩,
      ⟨2, 3, extendPacket7 0x2d000000000410a000000000909⟩,
      ⟨2, 4, extendPacket7 0x740000021c20000000008880c21⟩,
      ⟨2, 5, extendPacket7 0x351000000000000000000000000⟩,
      ⟨2, 6, extendPacket7 0x3510000403a00ca000000000000⟩,
      ⟨3, 6, extendPacket7 0xca000000000000⟩,
      ⟨4, 5, extendPacket7 0x1810000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1800c20027001e001b002700030018, extendPacket7 0xc004a00170016003d00330023000c, extendPacket7 0x618042424209208a0483420900336180⟩,
      ⟨extendPacket7 0x1e001f000d0015000f002f000b002e, extendPacket7 0x27004f002d0023004700370027001e, extendPacket7 0x61802442420924090483240900336180⟩,
      ⟨extendPacket7 0x1800280027001f001b002200030018, extendPacket7 0xc00500017004f003d00380023000c, extendPacket7 0x6600000004830000660000000000⟩], [
      ⟨0, 1, extendPacket7 0x421125622031088820f264d061c06328⟩,
      ⟨0, 2, extendPacket7 0x18143620000204341c0221360410a58⟩,
      ⟨0, 3, extendPacket7 0x40c10528021328cb05e2714000000000⟩,
      ⟨0, 4, extendPacket7 0x52800c3088805e20000000068b2⟩,
      ⟨0, 5, extendPacket7 0x62a900000213204325da000000000000⟩,
      ⟨0, 6, extendPacket7 0x4362000000b145a3000000000000⟩,
      ⟨1, 2, extendPacket7 0x18141b24048041804630648410a02d0⟩,
      ⟨1, 3, extendPacket7 0x20f2607900000c210000141100000000⟩,
      ⟨1, 4, extendPacket7 0x60c122e108880000000000000000⟩,
      ⟨1, 5, extendPacket7 0x22220000000004180000000000000000⟩,
      ⟨1, 6, extendPacket7 0x6211000044220000000000000000⟩,
      ⟨2, 3, extendPacket7 0x181035140482043014b035100000000⟩,
      ⟨2, 4, extendPacket7 0x74040482043014b000000000181⟩,
      ⟨2, 5, extendPacket7 0x181000040480000014b000000380000⟩,
      ⟨2, 6, extendPacket7 0x21730000403a0181000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 1304 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1304 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 1304 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304
