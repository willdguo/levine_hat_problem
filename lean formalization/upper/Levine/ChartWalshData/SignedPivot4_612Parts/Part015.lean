import Levine.ChartWalshData.SignedPivot4_612Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_612

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 612 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x82008200820082, 0xb900d5005c00f9], 6, ![
    ⟨extendPacket0 0x2c00310039002c, extendPacket0 0x7a855012a8107a8⟩,
    ⟨extendPacket0 0x390008002c0039, extendPacket0 0x2a817f8007a82a81⟩,
    ⟨extendPacket0 0x18007000180018, extendPacket0 0x7f8401447f847f84⟩,
    ⟨extendPacket0 0x40002000480048, extendPacket0 0x11000507e907e90⟩,
    ⟨extendPacket0 0x68004400680060, extendPacket0 0x7ec079687ec00140⟩,
    ⟨extendPacket0 0xba00b200ba00ba, extendPacket0 0x2fa250222fa22fa2⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2c003100150015, extendPacket0 0x1000100030003, extendPacket0 0x780550009090909⟩,
      ⟨extendPacket0 0x21000800180018, extendPacket0 0x6000200040004, extendPacket0 0x5500078019801980⟩,
      ⟨extendPacket0 0x6c0041000d000d, extendPacket0 0x9000500070007, extendPacket0 0x618500510891089⟩,
      ⟨extendPacket0 0x61004900150015, extendPacket0 0xe000700030003, extendPacket0 0x4411028500000000⟩,
      ⟨extendPacket0 0x68003100150015, extendPacket0 0x10000100030003, extendPacket0 0x4c80000000000000⟩,
      ⟨extendPacket0 0x44003100150015, extendPacket0 0x11000100030003, extendPacket0 0x4848000000000000⟩,
      ⟨extendPacket0 0x51003100150015, extendPacket0 0x12000100030003, extendPacket0 0x1441000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5500e89098609c6⟩,
      ⟨0, 2, extendPacket0 0x480355501803115a⟩,
      ⟨0, 3, extendPacket0 0x39e000000000000⟩,
      ⟨0, 4, extendPacket0 0xcf08d400000000⟩,
      ⟨1, 2, extendPacket0 0x1d1078c115a1803⟩,
      ⟨1, 3, extendPacket0 0x1d1000000000000⟩,
      ⟨1, 4, extendPacket0 0xcf000000000000⟩,
      ⟨2, 3, extendPacket0 0x415a000000000000⟩,
      ⟨2, 4, extendPacket0 0x108b000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x150011002c002c, extendPacket0 0x3000900020001, extendPacket0 0x909111107800780⟩,
      ⟨extendPacket0 0x18002800210021, extendPacket0 0x4000a00050006, extendPacket0 0x1980198005050505⟩,
      ⟨extendPacket0 0xd001900690069, extendPacket0 0x7000b000d000e, extendPacket0 0x1089089102850285⟩], [
      ⟨0, 1, extendPacket0 0x996108b0b060b46⟩,
      ⟨0, 2, extendPacket0 0x115a0550028007d0⟩,
      ⟨0, 3, extendPacket0 0x6010b46⟩,
      ⟨0, 4, extendPacket0 0x8d400000000⟩,
      ⟨1, 2, extendPacket0 0x1803055005500000⟩,
      ⟨1, 3, extendPacket0 0x5c09860481⟩,
      ⟨2, 3, extendPacket0 0x10e014e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_612
