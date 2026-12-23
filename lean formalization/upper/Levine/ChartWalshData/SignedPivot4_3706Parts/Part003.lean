import Levine.ChartWalshData.SignedPivot4_3706Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3706 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3706 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x5f001d00dd003a0079005e00fb003b], 7, ![
    ⟨extendPacket0 0x9100e200e200d900e2005100110051, extendPacket0 0x5e416802680224c16802504155415041⟩,
    ⟨extendPacket0 0xe2005100110034003400e200340034, extendPacket0 0x68025041554178087808680278087808⟩,
    ⟨extendPacket0 0x340034003400e20091003400e200e2, extendPacket0 0x78087808780868025e41780868026802⟩,
    ⟨extendPacket0 0x200020002000a800e00020006000a8, extendPacket0 0x640064006474e40e640064056474e4⟩,
    ⟨extendPacket0 0xf000b800700030003000f000300030, extendPacket0 0xe7074f00570007000700e7000700070⟩,
    ⟨extendPacket0 0x480040008800400048004800880040, extendPacket0 0x7a800500748005007a807a8074800500⟩,
    ⟨extendPacket0 0x8000c000c000c00080008000c000c0, extendPacket0 0xb000e000e000e000b000b000e000e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd0003400700034003400340034004e, extendPacket0 0x18000400100002000200040002001e, extendPacket0 0xa14780005507800780078007800001e⟩,
      ⟨extendPacket0 0x4800710088000f007100870071000a, extendPacket0 0x20000a00200007000c00070009002c, extendPacket0 0x78005005348030485005004b50050066⟩,
      ⟨extendPacket0 0xd9004e004f00710006001400450044, extendPacket0 0x21001d00270009001b000c000b0032, extendPacket0 0x20c1600620c1500506064848002d0078⟩,
      ⟨extendPacket0 0x1d001f001a0045004800430004004e, extendPacket0 0x35001f0031000b002000130012001e, extendPacket0 0x5028004b1122002d2a80300328280000⟩,
      ⟨extendPacket0 0x90011000b0004000f00340034004e, extendPacket0 0x39002200330012002700040002001e, extendPacket0 0x2854141003318600483000000000000⟩,
      ⟨extendPacket0 0x4e000500700034003400340034004e, extendPacket0 0x3e002e00100002000200040002001e, extendPacket0 0x1e0909000000000000000000000000⟩,
      ⟨extendPacket0 0x42003400700034003400340034004e, extendPacket0 0x4a000400100002000200040002001e, extendPacket0 0x660000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a8050577d027a07600139cc70dd7a06⟩,
      ⟨0, 2, extendPacket0 0x59cc101960012a50435b108900004a50⟩,
      ⟨0, 3, extendPacket0 0x552a240061306240de40ea56d23062⟩,
      ⟨0, 4, extendPacket0 0x53a72a2400340000098f192710e8106c⟩,
      ⟨0, 5, extendPacket0 0x6910000208a0000265a0000⟩,
      ⟨0, 6, extendPacket0 0x40de0000000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x99b1a464c45100c3003208a0000400f⟩,
      ⟨1, 3, extendPacket0 0x61102d0000700d1906000010dc106c⟩,
      ⟨1, 4, extendPacket0 0x99b402f16791a060000208a3a091a07⟩,
      ⟨1, 5, extendPacket0 0xa0a404e078000000385000000000a0a⟩,
      ⟨1, 6, extendPacket0 0x408b0000000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x9ce0034000000000e0f099a00000000⟩,
      ⟨2, 4, extendPacket0 0x340d2e000000000d8a000000000a3e⟩,
      ⟨2, 5, extendPacket0 0xd1a069100002e85000000000a0a⟩,
      ⟨3, 4, extendPacket0 0x3a50745000000610385000000610034⟩,
      ⟨3, 5, extendPacket0 0x3f00710006100000000000016590034⟩,
      ⟨3, 6, extendPacket0 0x340000000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x3910000003400000000000000000034⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x34008700110041004700710011004a, extendPacket0 0x4000700020019000700090001000c, extendPacket0 0x7800004b55000055004b500514411860⟩,
      ⟨extendPacket0 0x470014003400050002004500150004, extendPacket0 0x7000c0004002b0009000d00130012, extendPacket0 0x420948487800002d0066280524091860⟩,
      ⟨extendPacket0 0x14000b0014004400450012004f004a, extendPacket0 0xc0013000c0032000e00120027000c, extendPacket0 0x2828480328280078002d660030480000⟩,
      ⟨extendPacket0 0x12008700050041004700060011004a, extendPacket0 0x120007000e00190007001e0001000c, extendPacket0 0x442200000528000000001e0000000000⟩,
      ⟨extendPacket0 0x41008700110041004700710011004a, extendPacket0 0x19000700020019000700090001000c, extendPacket0 0x50050000000000000000000000000000⟩,
      ⟨extendPacket0 0x6008700110041004700710011004a, extendPacket0 0x1e000700020019000700090001000c, extendPacket0 0x6060000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x29114a442a80200f098f39cc7ad74a50⟩,
      ⟨0, 2, extendPacket0 0x3d890a0a0000000020df50574ad45a08⟩,
      ⟨0, 3, extendPacket0 0x57d700002a80205a09ee000000000000⟩,
      ⟨0, 4, extendPacket0 0x134d0a0a0000203b0000500206850000⟩,
      ⟨0, 5, extendPacket0 0x550000000030560000⟩,
      ⟨1, 2, extendPacket0 0x99b401b5d8800002950600170884a05⟩,
      ⟨1, 3, extendPacket0 0x20be407a0780206e10bd606000001a33⟩,
      ⟨1, 4, extendPacket0 0x402f162c203b00002924208a1a07⟩,
      ⟨1, 5, extendPacket0 0x264e000000000000260f0000⟩,
      ⟨2, 3, extendPacket0 0x9af0a0a000000001967005500000061⟩,
      ⟨2, 4, extendPacket0 0x78000000000⟩,
      ⟨3, 4, extendPacket0 0x610000000000340000078000000061⟩,
      ⟨3, 5, extendPacket0 0x6100340000000000000000⟩,
      ⟨4, 5, extendPacket0 0x162c00340000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf00450044004a0004000b0041001b, extendPacket0 0x27000e0014000c001200330019000d, extendPacket0 0x483002d505008a23030048350050483⟩,
      ⟨extendPacket0 0x1b004b0041000b0043001f000a001f, extendPacket0 0x2b0033001a00150015003f002c001f, extendPacket0 0x4830033505008a23030048310a40483⟩,
      ⟨extendPacket0 0xf000e0044004a0004000b001b001b, extendPacket0 0x27003d0014000c00120033002d000d, extendPacket0 0x1e000000000000000040a10000⟩], [
      ⟨0, 1, extendPacket0 0x3998204f00000000290559982a804a05⟩,
      ⟨0, 2, extendPacket0 0x2e91401b00000a0a398c49115a5d5a08⟩,
      ⟨0, 3, extendPacket0 0xe1b404e000000d00000408b00340000⟩,
      ⟨0, 4, extendPacket0 0x4a25000000e4003400005107100d⟩,
      ⟨0, 5, extendPacket0 0x4a11000000000000000070dd0000⟩,
      ⟨1, 2, extendPacket0 0x1912401b500200001906500200005002⟩,
      ⟨1, 3, extendPacket0 0x99b402f517200000000408b00000780⟩,
      ⟨1, 4, extendPacket0 0x6035003400000034000000001a07⟩,
      ⟨1, 5, extendPacket0 0x401b000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x610a0a0000000000550000⟩,
      ⟨2, 4, extendPacket0 0xa3e00340a0a0034078000000a0a⟩,
      ⟨2, 5, extendPacket0 0x3910a0a000000000000039000000000⟩,
      ⟨3, 4, extendPacket0 0x34011100610000078001050780⟩,
      ⟨3, 5, extendPacket0 0x3910034000000000000039000550000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706


namespace Levine.ChartWalshPrice.SignedPivot4_3706

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3706 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3706 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3706
