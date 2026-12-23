import Levine.ChartWalshData.SignedPivot3_807Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 7 3 [0x4c004c004c00280019001b00250016], 6, ![
    ⟨extendPacket3 0x110011001100510062005100520061, extendPacket3 0x55415541554141417162414172724251⟩,
    ⟨extendPacket3 0x2200220022002a007c007c00610052, extendPacket3 0x6562656265621ae210e810e842517272⟩,
    ⟨extendPacket3 0x7400740074007c0051002a00480048, extendPacket3 0x6f686f686f6810e841411ae26b806b80⟩,
    ⟨extendPacket3 0x200020002000680020002000100020, extendPacket3 0x3040304030468840304030400140304⟩,
    ⟨extendPacket3 0x300030003000780078007800340034, extendPacket3 0x310031003106890689068907b687b68⟩,
    ⟨extendPacket3 0x480048004800400040004000400040, extendPacket3 0x6b806b806b8014001400140014001400⟩], [
    ⟨16, [
      ⟨extendPacket3 0x4700470047002a001e002a00330033, extendPacket3 0x70007000700020003000400030003, extendPacket3 0x3480348034810c26180186030033003⟩,
      ⟨extendPacket3 0x200020002002d0051005600480009, extendPacket3 0xa000a000a0005000400060004000d, extendPacket3 0x6060606060640a141410a0a2a802211⟩,
      ⟨extendPacket3 0x44004400440042002d0007001a001d, extendPacket3 0x1400140014000a0006000700050015, extendPacket3 0x7800780078606040a1034819805280⟩,
      ⟨extendPacket3 0x1000100010013004200030007002e, extendPacket3 0x1900190019000b0009001500130016, extendPacket3 0x5050505050530036060112203034092⟩,
      ⟨extendPacket3 0x2300230023002a001e002a00330033, extendPacket3 0x1b001b001b00020003000400030003, extendPacket3 0x330033003300000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x40b040b040b54ab20a0156e348040d3⟩,
      ⟨0, 2, extendPacket3 0x1fe01fe01fe4015014c02063e94019f⟩,
      ⟨0, 3, extendPacket3 0x1d401d401d460016060000000000303⟩,
      ⟨0, 4, extendPacket3 0x6dc06dc06dc00000000014e001702c4⟩,
      ⟨1, 2, extendPacket3 0x2fd02fd02fd00b401b5081203143493⟩,
      ⟨1, 3, extendPacket3 0x2fd02fd02fd146b0000000000002099⟩,
      ⟨1, 4, extendPacket3 0x19f019f019f00000000144100171452⟩,
      ⟨2, 3, extendPacket3 0x3030303030300000000000000000000⟩,
      ⟨2, 4, extendPacket3 0x19f019f019f00000000002a03030000⟩,
      ⟨3, 4, extendPacket3 0x19f019f019f00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x110011001100070033000d00230048, extendPacket3 0x10001000100070005000b000b0004, extendPacket3 0x414141414141004b300340a130306180⟩,
      ⟨extendPacket3 0x45004500450014004f000a000a0029, extendPacket3 0xd000d000d000c0007000c000d0005, extendPacket3 0x2d002d002d282820c1006610c220c1⟩,
      ⟨extendPacket3 0x1e001e001e0029001a002e002e0041, extendPacket3 0x260026002600110011001600150009, extendPacket3 0x410a410a410a285008a24092208a4141⟩,
      ⟨extendPacket3 0x4a004a004a00030004000900240048, extendPacket3 0x2a002a002a00130012001900180004, extendPacket3 0x660066006600331860005500780000⟩], [
      ⟨0, 1, extendPacket3 0x40c040c040c048fc34e100d116bc0000⟩,
      ⟨0, 2, extendPacket3 0x423d423d423d004b140a4338355462c5⟩,
      ⟨0, 3, extendPacket3 0x19f019f019f208a0000425c222b43c3⟩,
      ⟨0, 4, extendPacket3 0x4b1ce3415f23ff0000⟩,
      ⟨0, 5, extendPacket3 0x425c425c425c00000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x2a002a002a002a00d3087322160000⟩,
      ⟨1, 3, extendPacket3 0x1fe01fe01fe68890000006100000000⟩,
      ⟨1, 4, extendPacket3 0x28b608a2081200000000⟩,
      ⟨2, 3, extendPacket3 0x93d093d093d28280000012f028b0303⟩,
      ⟨2, 4, extendPacket3 0x9a028b0000⟩,
      ⟨2, 5, extendPacket3 0x2a002a002a00000000000000000000⟩,
      ⟨3, 4, extendPacket3 0x208a0000019f002a0000⟩,
      ⟨3, 5, extendPacket3 0x9170917091700000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x220022002200510013002d00290013, extendPacket3 0x2000200020001000d00030006000b, extendPacket3 0x44224422442241413003108920c12222⟩,
      ⟨extendPacket3 0x210021002100450024002900420014, extendPacket3 0x1100110011000d001a001100090018, extendPacket3 0x44114411441121211818089160602828⟩,
      ⟨extendPacket3 0x300030003000400460004001d0046, extendPacket3 0x13001300130014001b00120016001a, extendPacket3 0x33003300330078001e181840a10a0a⟩,
      ⟨extendPacket3 0x2200220022002e0009002d00290013, extendPacket3 0x2000200020016001c00030006000b, extendPacket3 0x60182805000000000000⟩], [
      ⟨0, 1, extendPacket3 0x451f451f451f0000351f15bf606002ee⟩,
      ⟨0, 2, extendPacket3 0x2b602b602b641751527083863492216⟩,
      ⟨0, 3, extendPacket3 0x218b014c000060600000⟩,
      ⟨0, 4, extendPacket3 0x47c847c847c840c0345300d143b502c4⟩,
      ⟨1, 2, extendPacket3 0x88800b20a1400000a14⟩,
      ⟨1, 3, extendPacket3 0x60010107030300000000⟩,
      ⟨1, 4, extendPacket3 0x1fe01fe01fe00b4280214db001720eb⟩,
      ⟨2, 3, extendPacket3 0x8a2014c000000000000⟩,
      ⟨2, 4, extendPacket3 0x8c3000002a10000⟩,
      ⟨3, 4, extendPacket3 0x208a0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x13001300130041000d00240045001a, extendPacket3 0xb000b000b0019000e001a001a0006, extendPacket3 0x212121212121411440a1601809090942⟩,
      ⟨extendPacket3 0x480048004800280029000e00170007, extendPacket3 0x200020002000280014001e001b0013, extendPacket3 0x6180618061804c800891601809090942⟩,
      ⟨extendPacket3 0x2d002d002d0001004b00240045001a, extendPacket3 0x250025002500390015001a001a0006, extendPacket3 0x40a140a140a105054830000000000000⟩,
      ⟨extendPacket3 0x1300130013002b000d00240045001a, extendPacket3 0xb000b000b003b000e001a001a0006, extendPacket3 0x8910000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x20c120c120c15c0961b401642201002a⟩,
      ⟨0, 2, extendPacket3 0x43c343c343c30000000040700a14095c⟩,
      ⟨0, 3, extendPacket3 0x3030303030300004058000000000000⟩,
      ⟨0, 4, extendPacket3 0x40c048d0000001880072⟩,
      ⟨0, 5, extendPacket3 0x19f019f019f551e0000000000000000⟩,
      ⟨1, 2, extendPacket3 0x610061006100000107024d22160013⟩,
      ⟨1, 3, extendPacket3 0x20a020a020a0600100b2030300000000⟩,
      ⟨1, 4, extendPacket3 0x3cdd20a0000000000013⟩,
      ⟨1, 5, extendPacket3 0x21152115211500000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x4b000000000000⟩,
      ⟨2, 4, extendPacket3 0x4b201000000904⟩,
      ⟨2, 5, extendPacket3 0x1b501b501b500000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x9e0000000000000000⟩,
      ⟨4, 5, extendPacket3 0x14940000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 807 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 807 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807
