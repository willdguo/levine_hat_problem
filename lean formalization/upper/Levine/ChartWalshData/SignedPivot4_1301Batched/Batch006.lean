import Levine.ChartWalshData.SignedPivot4_1301Batched.Batch005

namespace Levine.ChartWalshPrice.SignedPivot4_1301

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

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x6d006d002b0061], 7, ![
    ⟨extendPacket5 0x72007200b10072, extendPacket5 0x6002600274016002⟩,
    ⟨extendPacket5 0xb100b100440064, extendPacket5 0x740174017e487e18⟩,
    ⟨extendPacket5 0x44004400720088, extendPacket5 0x7e487e4860025e80⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0xa800a800a800b1, extendPacket5 0x5ed05ed05ed07401⟩,
    ⟨extendPacket5 0x60006000e80060, extendPacket5 0x660066058e00660⟩,
    ⟨extendPacket5 0x80008000800080, extendPacket5 0x2100210021002100⟩], [
    ⟨16, [
      ⟨extendPacket5 0x19001900190088, extendPacket5 0x12001200110004, extendPacket5 0x20c120c122114c80⟩,
      ⟨extendPacket5 0x2f002f009e0039, extendPacket5 0x17001700160014, extendPacket5 0x483048340922a80⟩,
      ⟨extendPacket5 0x600060002f0012, extendPacket5 0x20002000170021, extendPacket5 0x6600660208a6600⟩,
      ⟨extendPacket5 0x120012001d0088, extendPacket5 0x21002100230004, extendPacket5 0x2222222242090000⟩], [
      ⟨0, 1, extendPacket5 0x401b401b21736781⟩,
      ⟨0, 2, extendPacket5 0x2772277225120000⟩,
      ⟨0, 4, extendPacket5 0x408b408b21bb0000⟩,
      ⟨0, 5, extendPacket5 0x2173217340436180⟩,
      ⟨1, 2, extendPacket5 0x2173217304194223⟩,
      ⟨1, 4, extendPacket5 0x4422442202182f82⟩,
      ⟨1, 5, extendPacket5 0x2180601⟩,
      ⟨2, 4, extendPacket5 0x21e321e3613025a2⟩,
      ⟨2, 5, extendPacket5 0x441044100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf500f500f50016, extendPacket5 0x6000600030003, extendPacket5 0xa410a410a41140a⟩,
      ⟨extendPacket5 0x8700870087002f, extendPacket5 0x7000700070017, extendPacket5 0x4b004b004b140a⟩,
      ⟨extendPacket5 0x26002600260016, extendPacket5 0xd000d000e0003, extendPacket5 0xa0a0a0a0a0a0000⟩], [
      ⟨0, 1, extendPacket5 0x401b401b0a586781⟩,
      ⟨0, 2, extendPacket5 0xa200a20403b4223⟩,
      ⟨0, 3, extendPacket5 0x210b210b25120000⟩,
      ⟨0, 4, extendPacket5 0x61686168614825a2⟩,
      ⟨1, 2, extendPacket5 0xa580a580a207109⟩,
      ⟨1, 3, extendPacket5 0x253225320e390000⟩,
      ⟨1, 4, extendPacket5 0x616861680000332a⟩,
      ⟨2, 3, extendPacket5 0xe190e19210b0000⟩,
      ⟨2, 4, extendPacket5 0x6148270a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 1301 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1301 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 1301 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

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

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 3 0

def packet6 : Section.Packet :=
  ⟨3, masks 8 3 [0x88008d0081008a008f008600870082], 7, ![
    ⟨extendPacket6 0x3100720072003100b1003100b10031, extendPacket6 0x55016002600255017401550174015501⟩,
    ⟨extendPacket6 0x7200b10044004400f200f200f20044, extendPacket6 0x600274017e487e484102410241027e48⟩,
    ⟨extendPacket6 0x4400c4000800f200c4000800080008, extendPacket6 0x7e485f487f8041025f487f807f807f80⟩,
    ⟨extendPacket6 0x100010001000100010001000100010, extendPacket6 0x40004000400040004000400040004⟩,
    ⟨extendPacket6 0x200020002000200020002000200020, extendPacket6 0x500050005000500050005000500050⟩,
    ⟨extendPacket6 0x600060006000600060006000600060, extendPacket6 0x6600660066006600660066006600660⟩,
    ⟨extendPacket6 0x88008800b10088008800c400c400f2, extendPacket6 0x5e805e8074015e805e805f485f484102⟩], [
    ⟨16, [
      ⟨extendPacket6 0x210027000800310087002800080008, extendPacket6 0x90017000400010007001400040004, extendPacket6 0x5054803348055000a411e004c801980⟩,
      ⟨extendPacket6 0x260012002e00240026008200810011, extendPacket6 0xe0021000f0022000e002a00190011, extendPacket6 0x6062222208a50281e00442244111111⟩,
      ⟨extendPacket6 0x170084000400050060008300890019, extendPacket6 0xf00340032002b00200033001d0015, extendPacket6 0x3484830181809090660122108910891⟩,
      ⟨extendPacket6 0x20039008700830023008b00080008, extendPacket6 0x2a0042004300350023003700040004, extendPacket6 0x662a80480312211221480300000000⟩,
      ⟨extendPacket6 0x50019008100880087002800080008, extendPacket6 0x2d0052005800400007001400040004, extendPacket6 0x2d089144111e000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x6180200368885b590000110200000da2⟩,
      ⟨0, 2, extendPacket6 0x67814ad3208b1089180159014aab15a3⟩,
      ⟨0, 3, extendPacket6 0x408b01031420442244220000⟩,
      ⟨0, 4, extendPacket6 0x2003600010890000442244221420⟩,
      ⟨0, 5, extendPacket6 0x40f340f3000041f010f113aa468a0000⟩,
      ⟨0, 6, extendPacket6 0x208b14200000000000000000⟩,
      ⟨1, 2, extendPacket6 0x445a4ad334ab02d006010f0200000552⟩,
      ⟨1, 3, extendPacket6 0x225b08880000018b00000000⟩,
      ⟨1, 4, extendPacket6 0x24d23a5a00000000018b00000c21⟩,
      ⟨1, 5, extendPacket6 0x40f3308a0c590a200078000041010000⟩,
      ⟨1, 6, extendPacket6 0x200328030a200000000000000000⟩,
      ⟨2, 3, extendPacket6 0x2a800000a20032308880000⟩,
      ⟨2, 4, extendPacket6 0xef1000000000000032308f001fb⟩,
      ⟨2, 5, extendPacket6 0x7810f10000007804d10f02055b0000⟩,
      ⟨3, 4, extendPacket6 0x7800000000000000000000⟩,
      ⟨3, 5, extendPacket6 0x2a800000000⟩,
      ⟨3, 6, extendPacket6 0x4a900000000000000000000⟩,
      ⟨4, 5, extendPacket6 0x7802d002a8000002a800000000⟩,
      ⟨4, 6, extendPacket6 0x2d004d100000000000000000000⟩,
      ⟨5, 6, extendPacket6 0xa58145800000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x310017001800870081000800180018, extendPacket6 0x1000f000c000700190004000c000c, extendPacket6 0x55000a41198048480055198061801980⟩,
      ⟨extendPacket6 0x110060000c00110006001100230001, extendPacket6 0x11002000360011001e001100230019, extendPacket6 0x5050066001985050001e111121211111⟩,
      ⟨extendPacket6 0x2700830089008600820019002b0009, extendPacket6 0x170033005c001e002a00150027001d, extendPacket6 0x3031221089118180066089140a10891⟩,
      ⟨extendPacket6 0x600088008d00870005000800180018, extendPacket6 0x200040006e0007002d0004000c000c, extendPacket6 0x6601e0010890000002d000000000000⟩,
      ⟨extendPacket6 0x30017001800870081000800180018, extendPacket6 0x33000f000c000700190004000c000c, extendPacket6 0x330000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x618014200000197a4528000024280da2⟩,
      ⟨0, 2, extendPacket6 0x67810c210000142041f91f8b678115a3⟩,
      ⟨0, 3, extendPacket6 0x142000000000600a0000⟩,
      ⟨0, 4, extendPacket6 0x55aa00000000445a40f3110200001420⟩,
      ⟨0, 5, extendPacket6 0x40f300780000000040f3078a26800000⟩,
      ⟨1, 2, extendPacket6 0x42230c2103504521445a000045a80552⟩,
      ⟨1, 3, extendPacket6 0x4a900780c590000000000000000⟩,
      ⟨1, 4, extendPacket6 0x7810890c590c5940f3000000000c21⟩,
      ⟨1, 5, extendPacket6 0x40f310f102d0000040f3000041010000⟩,
      ⟨1, 6, extendPacket6 0x1420187900000000000000000000⟩,
      ⟨2, 3, extendPacket6 0xef10180000000000000018a0000⟩,
      ⟨2, 4, extendPacket6 0x601000003280078007808f0000001fb⟩,
      ⟨2, 5, extendPacket6 0x60104d1035000000078055a04a90000⟩,
      ⟨2, 6, extendPacket6 0xa20000000000000000000000000⟩,
      ⟨3, 4, extendPacket6 0x7800780000000000000000⟩,
      ⟨4, 5, extendPacket6 0x7802a802d000000000000000000000⟩,
      ⟨4, 6, extendPacket6 0x4d100000000000000000000⟩,
      ⟨5, 6, extendPacket6 0x108900000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x70007002600010016001800280028, extendPacket6 0x70007000b00190016000c00140014, extendPacket6 0x30348480a0a11110c12198055001980⟩,
      ⟨extendPacket6 0x23008100f500150015000100820015, extendPacket6 0x23001a0042002300250019002a0023, extendPacket6 0x30350500a4109090c21111144220909⟩,
      ⟨extendPacket6 0x70086008f0004000300090003001d, extendPacket6 0x7001d004700320033001d00330027, extendPacket6 0x1818004b18180033089111221089⟩], [
      ⟨0, 1, extendPacket6 0x6428142008f01dab408b000015aa1982⟩,
      ⟨0, 2, extendPacket6 0x655164212223000048031f8b14200183⟩,
      ⟨0, 3, extendPacket6 0x6088208b15230000000044220000⟩,
      ⟨0, 4, extendPacket6 0x60f00000017b04d1110244221420⟩,
      ⟨0, 5, extendPacket6 0x455b00000000155b445a078a14200000⟩,
      ⟨0, 6, extendPacket6 0x208b00000000000000000000⟩,
      ⟨1, 2, extendPacket6 0x4422387a245a00004cd2000041010888⟩,
      ⟨1, 3, extendPacket6 0x24aa2aab04d100000000018a0000⟩,
      ⟨1, 4, extendPacket6 0x24d200000a5800000000018a0c21⟩,
      ⟨1, 5, extendPacket6 0x408b0000000004d140f3000041011801⟩,
      ⟨1, 6, extendPacket6 0x2caa00000000000000000000⟩,
      ⟨2, 3, extendPacket6 0xc59000000000000000003220000⟩,
      ⟨2, 4, extendPacket6 0xc590000000008f008f003220183⟩,
      ⟨2, 5, extendPacket6 0x60100000000000008f0055a00000183⟩,
      ⟨2, 6, extendPacket6 0x60100000000000000000000⟩,
      ⟨3, 4, extendPacket6 0x780000000000000000⟩,
      ⟨3, 5, extendPacket6 0x2a80000⟩,
      ⟨4, 5, extendPacket6 0x2d00078000002a80000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301
