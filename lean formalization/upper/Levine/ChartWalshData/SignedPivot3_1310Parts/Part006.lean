import Levine.ChartWalshData.SignedPivot3_1310Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x68006800410014], 6, ![
    ⟨extendPacket2 0x11001100220041, extendPacket2 0x5501550167420551⟩,
    ⟨extendPacket2 0x2a002a00340022, extendPacket2 0x18c218c279086742⟩,
    ⟨extendPacket2 0x3c003c00080008, extendPacket2 0x68806887f807f80⟩,
    ⟨extendPacket2 0x48004800200040, extendPacket2 0x2f842f8401245004⟩,
    ⟨extendPacket2 0x58005800300034, extendPacket2 0x2fd02fd001707908⟩,
    ⟨extendPacket2 0x60006000710060, extendPacket2 0x5120512004215120⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a002a00080008, extendPacket2 0x2000200040004, extendPacket2 0x10c210c21e001e00⟩,
      ⟨extendPacket2 0x6000600020002, extendPacket2 0x1e001e0009002a, extendPacket2 0x120c120c06600606⟩,
      ⟨extendPacket2 0x4d004d0004000a, extendPacket2 0x2500250012002e, extendPacket2 0x2a802a818601806⟩,
      ⟨extendPacket2 0x2000200080008, extendPacket2 0x2a002a00040004, extendPacket2 0x66006600000000⟩], [
      ⟨0, 1, extendPacket2 0x528052800000528⟩,
      ⟨0, 2, extendPacket2 0x130a130a0601146c⟩,
      ⟨0, 3, extendPacket2 0x1188118807f804c0⟩,
      ⟨0, 4, extendPacket2 0x1cc0000⟩,
      ⟨0, 5, extendPacket2 0x528052800001584⟩,
      ⟨1, 2, extendPacket2 0x6cd06cd18001b4e⟩,
      ⟨1, 3, extendPacket2 0x1ab01ab000002c1⟩,
      ⟨1, 4, extendPacket2 0x1188118818670000⟩,
      ⟨1, 5, extendPacket2 0x167016700000000⟩,
      ⟨2, 3, extendPacket2 0x21c021c00001824⟩,
      ⟨2, 4, extendPacket2 0x24e024e00000000⟩,
      ⟨2, 5, extendPacket2 0x7aa07aa00001b0d⟩,
      ⟨3, 4, extendPacket2 0xcc00cc01ab0000⟩,
      ⟨3, 5, extendPacket2 0x135013500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110011000a0001, extendPacket2 0x10001000d0009, extendPacket2 0x5500550018060055⟩,
      ⟨extendPacket2 0x7000700060009, extendPacket2 0x70007001b000d, extendPacket2 0x4141414118060055⟩,
      ⟨extendPacket2 0x10001000a0001, extendPacket2 0x190019000d0009, extendPacket2 0x1441144100000000⟩], [
      ⟨0, 1, extendPacket2 0x40ed40ed09160000⟩,
      ⟨0, 2, extendPacket2 0x5137513709160011⟩,
      ⟨0, 3, extendPacket2 0x483048323f101e8⟩,
      ⟨0, 4, extendPacket2 0x44f044f01ab0000⟩,
      ⟨1, 2, extendPacket2 0x1071107118005041⟩,
      ⟨1, 3, extendPacket2 0x1071107121145041⟩,
      ⟨1, 4, extendPacket2 0x1144114418000000⟩,
      ⟨2, 3, extendPacket2 0x31c4105⟩,
      ⟨3, 4, extendPacket2 0x1cc0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x50005000c0003, extendPacket2 0x2d002d00160023, extendPacket2 0x2828282801980033⟩,
      ⟨extendPacket2 0x30003000e000b, extendPacket2 0x330033001f0027, extendPacket2 0x3030303001980033⟩,
      ⟨extendPacket2 0x40004000c0003, extendPacket2 0x34003400160023, extendPacket2 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket2 0x1900190008880000⟩,
      ⟨0, 2, extendPacket2 0x1188118808881155⟩,
      ⟨0, 3, extendPacket2 0x1188118823f10000⟩,
      ⟨0, 4, extendPacket2 0x1116111600350000⟩,
      ⟨0, 5, extendPacket2 0x1144⟩,
      ⟨1, 2, extendPacket2 0x43⟩,
      ⟨1, 3, extendPacket2 0x38213821208a0000⟩,
      ⟨1, 4, extendPacket2 0x1835183500000000⟩,
      ⟨1, 5, extendPacket2 0x1f901f9000002c1⟩,
      ⟨2, 3, extendPacket2 0x208a208a02820000⟩,
      ⟨2, 4, extendPacket2 0x9e009e00000000⟩,
      ⟨2, 5, extendPacket2 0x135013500000329⟩,
      ⟨3, 4, extendPacket2 0x208a208a00520000⟩,
      ⟨3, 5, extendPacket2 0x1ab01ab00000000⟩,
      ⟨4, 5, extendPacket2 0x167016700000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x740074002a0063, extendPacket2 0xc000c00050003, extendPacket2 0x210c210c10c22211⟩,
      ⟨extendPacket2 0x3b003b00220023, extendPacket2 0x300030001000b, extendPacket2 0x4803480342423003⟩,
      ⟨extendPacket2 0x2d002d00340075, extendPacket2 0x5000500020011, extendPacket2 0x5280528078001818⟩,
      ⟨extendPacket2 0x16001600160016, extendPacket2 0x6000600030012, extendPacket2 0x140a140a0a0a0a0a⟩,
      ⟨extendPacket2 0x480048001e0063, extendPacket2 0x8000800070003, extendPacket2 0x7800780208a0000⟩,
      ⟨extendPacket2 0x650065002a0063, extendPacket2 0xd000d00050003, extendPacket2 0x2805280500000000⟩], [
      ⟨0, 1, extendPacket2 0x541f541f528001ba⟩,
      ⟨0, 2, extendPacket2 0x560356032850036a⟩,
      ⟨0, 3, extendPacket2 0x2497249700000043⟩,
      ⟨0, 4, extendPacket2 0x8da⟩,
      ⟨1, 2, extendPacket2 0x18ab18ab10884865⟩,
      ⟨1, 3, extendPacket2 0x8880888000070cb⟩,
      ⟨1, 4, extendPacket2 0x36a⟩,
      ⟨2, 3, extendPacket2 0x329032900005002⟩,
      ⟨2, 4, extendPacket2 0x1107⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x73007300140022, extendPacket2 0xb000b000a0002, extendPacket2 0x2244224428282442⟩,
      ⟨extendPacket2 0x49004900280049, extendPacket2 0x110011000c0005, extendPacket2 0x285028502a8020c1⟩,
      ⟨extendPacket2 0x7200720012006b, extendPacket2 0x12001200110007, extendPacket2 0x1212121222220483⟩,
      ⟨extendPacket2 0x3a003a002e0022, extendPacket2 0x1a001a00170002, extendPacket2 0x18061806208a0000⟩], [
      ⟨0, 1, extendPacket2 0x8440844019e224b⟩,
      ⟨0, 2, extendPacket2 0x282028202820642⟩,
      ⟨0, 3, extendPacket2 0x9e009e22080000⟩,
      ⟨0, 4, extendPacket2 0x52005203290000⟩,
      ⟨1, 2, extendPacket2 0x888208a⟩,
      ⟨1, 3, extendPacket2 0x398a398a208a0000⟩,
      ⟨1, 4, extendPacket2 0x1f901f901ab0000⟩,
      ⟨2, 3, extendPacket2 0x282028201ab0000⟩,
      ⟨2, 4, extendPacket2 0x282028201ab0000⟩,
      ⟨3, 4, extendPacket2 0x2046204601ab0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x620062004d0062, extendPacket2 0xa000a0026000a, extendPacket2 0x2442244202a82244⟩,
      ⟨extendPacket2 0x4f004f001c0048, extendPacket2 0xf000f000e000c, extendPacket2 0x2442244202a82a80⟩,
      ⟨extendPacket2 0x620062004d006a, extendPacket2 0xa000a0026000e, extendPacket2 0x8c4⟩], [
      ⟨0, 1, extendPacket2 0x52005200000000⟩,
      ⟨0, 2, extendPacket2 0x5b605b600000000⟩,
      ⟨0, 3, extendPacket2 0x208a208a240901e8⟩,
      ⟨0, 5, extendPacket2 0x31c0000⟩,
      ⟨1, 2, extendPacket2 0x52005200007ac1⟩,
      ⟨1, 3, extendPacket2 0x208a5041⟩,
      ⟨1, 5, extendPacket2 0x19e0000⟩,
      ⟨2, 3, extendPacket2 0x2121212102824105⟩,
      ⟨2, 5, extendPacket2 0x19e0000⟩,
      ⟨3, 5, extendPacket2 0x5280000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1310 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
