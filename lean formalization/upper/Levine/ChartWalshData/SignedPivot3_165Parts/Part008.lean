import Levine.ChartWalshData.SignedPivot3_165Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 7 3 [0x4e004e004e00440049000500430006], 6, ![
    ⟨extendPacket4 0x31003100310031005a005200710031, extendPacket4 0x540154015401540115c26a4258215401⟩,
    ⟨extendPacket4 0x52005200520012006c005500240036, extendPacket4 0x6a426a426a4266620a88210979281f4a⟩,
    ⟨extendPacket4 0x640064006400080039000800080008, extendPacket4 0x7508750875087f802b817f807f807f80⟩,
    ⟨extendPacket4 0x100010001000100010001000100010, extendPacket4 0x40004000400040004000400040004⟩,
    ⟨extendPacket4 0x200020002000200020002000200020, extendPacket4 0x1500150015001500150015001500150⟩,
    ⟨extendPacket4 0x480048004800640048004000520040, extendPacket4 0x73a073a073a0750873a00c206a420c20⟩], [
    ⟨16, [
      ⟨extendPacket4 0x70007000700120006000f0008001f, extendPacket4 0x7000700070002001b00070004000f, extendPacket4 0x48034803480366000c1210891e0004c8⟩,
      ⟨extendPacket4 0x11001100110008000900170004001e, extendPacket4 0x11001100110004001c000b00120016, extendPacket4 0x55005500550033002850090918180198⟩,
      ⟨extendPacket4 0x1a001a001a001100120018000c0001, extendPacket4 0x220022002200110021000c00160019, extendPacket4 0x19801980198055002442198006180550⟩,
      ⟨extendPacket4 0xb000b000b00120006000f0008001f, extendPacket4 0x33003300330002001b00070004000f, extendPacket4 0x4830483048300000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x3c083c083c0852800cf229b018020058⟩,
      ⟨0, 2, extendPacket4 0x6001600160011718220838a118020192⟩,
      ⟨0, 3, extendPacket4 0x4fb000000000000⟩,
      ⟨0, 4, extendPacket4 0x102910291029500204fb000010a00052⟩,
      ⟨0, 5, extendPacket4 0x559355935593000006d2000000000000⟩,
      ⟨1, 2, extendPacket4 0x80208020802365808a2319b05180531⟩,
      ⟨1, 3, extendPacket4 0x900000058⟩,
      ⟨1, 4, extendPacket4 0x402b402b402b06090052000001e30679⟩,
      ⟨1, 5, extendPacket4 0x49434943494300000000000002d00000⟩,
      ⟨2, 3, extendPacket4 0x208a108000000192⟩,
      ⟨2, 4, extendPacket4 0x34820d800000f1102d0⟩,
      ⟨2, 5, extendPacket4 0x208a000000000000⟩,
      ⟨3, 4, extendPacket4 0x52⟩,
      ⟨4, 5, extendPacket4 0x1ca01ca01ca00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1700170017001a001d001a00180007, extendPacket4 0xf000f000f000600260025000c0003, extendPacket4 0x410a410a410a1122502819801e004b00⟩,
      ⟨extendPacket4 0x10001000100020002001d00140008, extendPacket4 0x1900190019000a00290026001a0004, extendPacket4 0x55005500550022226060108918184b00⟩,
      ⟨extendPacket4 0x1d001d001d000300040005001c0007, extendPacket4 0x250025002500130032002a001e0003, extendPacket4 0x10891089108933003048090906180000⟩,
      ⟨extendPacket4 0x1b001b001b001a001d001a00180007, extendPacket4 0x3b003b003b000600260025000c0003, extendPacket4 0x4830483048300000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x40904090409348802d029b018024f90⟩,
      ⟨0, 2, extendPacket4 0x111111111111171833e038a118024422⟩,
      ⟨0, 3, extendPacket4 0x102910291029000000f9282100000000⟩,
      ⟨0, 4, extendPacket4 0x102910291029140211e8000010a00000⟩,
      ⟨0, 5, extendPacket4 0x15181518151800004020000000000000⟩,
      ⟨1, 2, extendPacket4 0x402b402b402b1472208a319b05180f11⟩,
      ⟨1, 3, extendPacket4 0x222a0000211b00000000⟩,
      ⟨1, 4, extendPacket4 0x402b402b402b240100ab000001e30000⟩,
      ⟨1, 5, extendPacket4 0x1ca01ca01ca00004020000002d00000⟩,
      ⟨2, 3, extendPacket4 0x138013801380000208a000000000000⟩,
      ⟨2, 4, extendPacket4 0x348214000000f110000⟩,
      ⟨2, 5, extendPacket4 0x1980198019800004020000000000000⟩,
      ⟨3, 5, extendPacket4 0x1980198019800004020000000000000⟩,
      ⟨4, 5, extendPacket4 0x1ca01ca01ca00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16001600160018000f0007000f000f, extendPacket4 0x1600160016000c0007000300270007, extendPacket4 0x618061806182d00140a4b000483004b⟩,
      ⟨extendPacket4 0xc000c000c001900160008000b0017, extendPacket4 0x34003400340015001300040035000b, extendPacket4 0x618061806182850140a4b000483004b⟩,
      ⟨extendPacket4 0x16001600160001000f0007000f000f, extendPacket4 0x160016001600190007000300270007, extendPacket4 0x5500000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x348803b16bb0091345b0⟩,
      ⟨0, 2, extendPacket4 0x91816a26a21093a0531⟩,
      ⟨0, 3, extendPacket4 0x4a3⟩,
      ⟨0, 4, extendPacket4 0x148b0000088b0000⟩,
      ⟨1, 2, extendPacket4 0x409040904091450019821120ea0447a⟩,
      ⟨1, 3, extendPacket4 0x220800000000000004fb⟩,
      ⟨1, 4, extendPacket4 0x13801380138240100ab000000000000⟩,
      ⟨1, 5, extendPacket4 0x3480348034800000000000002820000⟩,
      ⟨2, 3, extendPacket4 0xa020000000000000000⟩,
      ⟨2, 4, extendPacket4 0x918000000000e890000⟩,
      ⟨2, 5, extendPacket4 0x4090409040900000000000000000000⟩,
      ⟨3, 4, extendPacket4 0x520000000000000000⟩,
      ⟨4, 5, extendPacket4 0x520052005200000000000002820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x600060006000b001f001f001f0018, extendPacket4 0x1e001e001e0017000f000f002f000c, extendPacket4 0x61806180618003320c1240904835500⟩,
      ⟨extendPacket4 0x1c001c001c001300190015001b0011, extendPacket4 0x3c003c003c001b00140022003d0011, extendPacket4 0x61806180618003320c1240904835500⟩], [
      ⟨0, 1, extendPacket4 0x168002d00009091345b0⟩,
      ⟨0, 2, extendPacket4 0x60923692821093a5002⟩,
      ⟨0, 3, extendPacket4 0x48b00f9000000005002⟩,
      ⟨0, 4, extendPacket4 0x1610000088b5002⟩,
      ⟨0, 5, extendPacket4 0x2c8100000000⟩,
      ⟨1, 2, extendPacket4 0x409040904091472202100090ea04470⟩,
      ⟨1, 3, extendPacket4 0x4fb0000211b00000531⟩,
      ⟨1, 4, extendPacket4 0x1380138013800000000000000000621⟩,
      ⟨1, 5, extendPacket4 0x3480348034800000000000902820000⟩,
      ⟨2, 3, extendPacket4 0x2021053100000000⟩,
      ⟨2, 4, extendPacket4 0x5221eb00000e890342⟩,
      ⟨2, 5, extendPacket4 0x40904090409000000000c0200000000⟩,
      ⟨3, 4, extendPacket4 0x520000000000000000⟩,
      ⟨4, 5, extendPacket4 0x520052005200000000000002820000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 165 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 165 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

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

end Levine.ChartWalshPrice.SignedPivot3_165
