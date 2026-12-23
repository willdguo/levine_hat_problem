import Levine.ChartWalshData.SignedPivot4_2567Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2567 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2567 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x34005200360056], 7, ![
    ⟨extendPacket0 0x71007100710071, extendPacket0 0x5001500150015001⟩,
    ⟨extendPacket0 0xc200d4002200c2, extendPacket0 0x6862766866226862⟩,
    ⟨extendPacket0 0x88008800880088, extendPacket0 0x7480748074807480⟩,
    ⟨extendPacket0 0xc000c200c00020, extendPacket0 0xe0468620e040044⟩,
    ⟨extendPacket0 0x30002000300034, extendPacket0 0x50004400507828⟩,
    ⟨extendPacket0 0xd400d000d400d0, extendPacket0 0x76680e1076680e10⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0xb000b000b000b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88002d00880088, extendPacket0 0x4000700040004, extendPacket0 0x3480420934803480⟩,
      ⟨extendPacket0 0x9001600410034, extendPacket0 0x1d000a00110010, extendPacket0 0x2a80140a50507800⟩,
      ⟨extendPacket0 0x16005100120029, extendPacket0 0x22001100120025, extendPacket0 0xa0a500566002a80⟩,
      ⟨extendPacket0 0x2d003600090032, extendPacket0 0x25001a001d002a, extendPacket0 0x1089060602d06600⟩,
      ⟨extendPacket0 0x2f002d00880088, extendPacket0 0x2f000700040004, extendPacket0 0x483000000000000⟩], [
      ⟨0, 1, extendPacket0 0x49a7176d07802990⟩,
      ⟨0, 2, extendPacket0 0x208a4413548c5492⟩,
      ⟨0, 3, extendPacket0 0x470b502800000000⟩,
      ⟨0, 4, extendPacket0 0x40c550025002⟩,
      ⟨0, 5, extendPacket0 0x5028000000000780⟩,
      ⟨1, 2, extendPacket0 0x4a6031860014d01⟩,
      ⟨1, 3, extendPacket0 0x6a0b43dd07806001⟩,
      ⟨1, 4, extendPacket0 0x298c174760012990⟩,
      ⟨1, 5, extendPacket0 0x498d000000004a81⟩,
      ⟨2, 3, extendPacket0 0xa0a000007800000⟩,
      ⟨2, 4, extendPacket0 0x48c000004d60000⟩,
      ⟨2, 5, extendPacket0 0x2a000000000780⟩,
      ⟨3, 4, extendPacket0 0x780004e00580000⟩,
      ⟨3, 5, extendPacket0 0x780000000000780⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x39008800220087, extendPacket0 0xd000400020013, extendPacket0 0x28534806600004b⟩,
      ⟨extendPacket0 0xb005c0039000f, extendPacket0 0x170006000d0017, extendPacket0 0x48302a82a80004b⟩,
      ⟨extendPacket0 0x32000d001b0087, extendPacket0 0x1a0017000f0013, extendPacket0 0x60650284c800000⟩,
      ⟨extendPacket0 0x39003200220087, extendPacket0 0xd003800020013, extendPacket0 0x660000000000⟩], [
      ⟨0, 1, extendPacket0 0x3003002a77087088⟩,
      ⟨0, 2, extendPacket0 0x2406500200006001⟩,
      ⟨0, 3, extendPacket0 0x4387000050020000⟩,
      ⟨0, 4, extendPacket0 0x1089000000000000⟩,
      ⟨0, 5, extendPacket0 0x500200000000⟩,
      ⟨1, 2, extendPacket0 0x198f37837088506e⟩,
      ⟨1, 3, extendPacket0 0x438767812a800000⟩,
      ⟨1, 4, extendPacket0 0x37a900000000⟩,
      ⟨1, 5, extendPacket0 0x378300000000⟩,
      ⟨2, 3, extendPacket0 0xe86000017090000⟩,
      ⟨2, 4, extendPacket0 0x108900000000002a⟩,
      ⟨3, 4, extendPacket0 0x30c000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x41003b0087003b, extendPacket0 0x11000d00230007, extendPacket0 0x50504422004b0483⟩,
      ⟨extendPacket0 0x140012000f002f, extendPacket0 0x2800280027001f, extendPacket0 0x48484422004b0483⟩,
      ⟨extendPacket0 0x24003b0087003b, extendPacket0 0x38000d00230007, extendPacket0 0x1818000000000000⟩], [
      ⟨0, 1, extendPacket0 0x54b0548c5028⟩,
      ⟨0, 2, extendPacket0 0x500244050000⟩,
      ⟨0, 3, extendPacket0 0x500250020000408b⟩,
      ⟨0, 4, extendPacket0 0x5a0000000040a1⟩,
      ⟨0, 5, extendPacket0 0x5002500200000000⟩,
      ⟨1, 2, extendPacket0 0x141150020000⟩,
      ⟨1, 3, extendPacket0 0x59100000408b⟩,
      ⟨1, 4, extendPacket0 0x498d000000005002⟩,
      ⟨1, 5, extendPacket0 0x1d0300000000⟩,
      ⟨2, 3, extendPacket0 0x2a00000490⟩,
      ⟨2, 4, extendPacket0 0x490⟩,
      ⟨2, 5, extendPacket0 0x580000⟩,
      ⟨3, 4, extendPacket0 0x5a000000000000⟩,
      ⟨3, 5, extendPacket0 0x2a00000000⟩,
      ⟨4, 5, extendPacket0 0x5a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3b001b002b001b, extendPacket0 0x7001d001f000f, extendPacket0 0x4422048304834422⟩,
      ⟨extendPacket0 0x2003f003f0012, extendPacket0 0xa002f00370022, extendPacket0 0x4422048304834422⟩], [
      ⟨0, 1, extendPacket0 0x70a240a1502870a2⟩,
      ⟨0, 2, extendPacket0 0x240600000000241a⟩,
      ⟨0, 3, extendPacket0 0x50025028408b5002⟩,
      ⟨0, 4, extendPacket0 0x108900000000⟩,
      ⟨0, 5, extendPacket0 0x108940a15002⟩,
      ⟨1, 2, extendPacket0 0x592e078003245932⟩,
      ⟨1, 3, extendPacket0 0x2a5002408b002a⟩,
      ⟨1, 4, extendPacket0 0x10a300000000⟩,
      ⟨1, 5, extendPacket0 0x10a35002002a⟩,
      ⟨2, 3, extendPacket0 0x1d03000007801419⟩,
      ⟨2, 4, extendPacket0 0x49800000000⟩,
      ⟨2, 5, extendPacket0 0x78004a41d03⟩,
      ⟨3, 4, extendPacket0 0x2a00000000⟩,
      ⟨3, 5, extendPacket0 0x2a00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567


namespace Levine.ChartWalshPrice.SignedPivot4_2567

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2567 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2567 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2567
