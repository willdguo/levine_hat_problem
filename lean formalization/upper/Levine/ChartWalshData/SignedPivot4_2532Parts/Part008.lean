import Levine.ChartWalshData.SignedPivot4_2532Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 8 3 [0x16001600160017006200e100310063], 7, ![
    ⟨extendPacket4 0x61006100610051009100a200c20051, extendPacket4 0x50115011501150414e417d2278665041⟩,
    ⟨extendPacket4 0xd200d200d200d200f40074003400f4, extendPacket4 0x787278727872787266287d2878286628⟩,
    ⟨extendPacket4 0x88008800880088008800c800880088, extendPacket4 0x64806480648064806480618064806480⟩,
    ⟨extendPacket4 0x2000200020002000e00060005100e0, extendPacket4 0x440044004400441e44054450411e44⟩,
    ⟨extendPacket4 0x340034003400340022005100300022, extendPacket4 0x78287828782878286622504100506622⟩,
    ⟨extendPacket4 0x4000400040004000f00070004000f0, extendPacket4 0x5000500050005001e50055005001e50⟩,
    ⟨extendPacket4 0xc000c000c000c0008000c000c00080, extendPacket4 0x1e001e001e001e001b001e001e001b00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1b001b001b0071001900c800340045, extendPacket4 0xf000f000f0009000500040002000b, extendPacket4 0x40a140a140a150050a41618078002805⟩,
      ⟨extendPacket4 0x2f002f002f00450014001e002f0022, extendPacket4 0x1f001f001f0019000a0007000f0010, extendPacket4 0x30033003300328055028208a10894422⟩,
      ⟨extendPacket4 0x210021002100c60047001400c6004a, extendPacket4 0x2100210021001a0013000a0013001c, extendPacket4 0x441144114411001e48034848001e08c4⟩,
      ⟨extendPacket4 0x1a001a001a004e00040025004e001b, extendPacket4 0x2600260026001e002200120017001d, extendPacket4 0x10c210c210c260060078090960060483⟩,
      ⟨extendPacket4 0x10001000100050026004f00dd0004, extendPacket4 0x2900290029003900320017001e0022, extendPacket4 0x550055005509091212004b08916060⟩,
      ⟨extendPacket4 0xd300d300d300d7001900c800340045, extendPacket4 0x2b002b002b003b000500040002000b, extendPacket4 0x24242424242411110000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x52c652c652c640990a756001000064b5⟩,
      ⟨0, 2, extendPacket4 0x40984098409860460a5f40a138a7408b⟩,
      ⟨0, 3, extendPacket4 0x5293529352930000034a58a078794ad4⟩,
      ⟨0, 4, extendPacket4 0x1300130013408b4aab0a5f4af8007f⟩,
      ⟨0, 5, extendPacket4 0x528052805280124c00000000000043c0⟩,
      ⟨1, 2, extendPacket4 0x277527752775270a000001b4002a4721⟩,
      ⟨1, 3, extendPacket4 0x4600460046000043eb002a002a6df4⟩,
      ⟨1, 4, extendPacket4 0x329232923292124c00000000002a40a1⟩,
      ⟨1, 5, extendPacket4 0x2a002a002a0df5034a0000000020a0⟩,
      ⟨2, 3, extendPacket4 0x7800780078000470000000060520a5f⟩,
      ⟨2, 4, extendPacket4 0x5520d9002a⟩,
      ⟨2, 5, extendPacket4 0x208a208a208a00000000000000000000⟩,
      ⟨3, 4, extendPacket4 0x47114113c00053093e⟩,
      ⟨3, 5, extendPacket4 0x1141000000000000⟩,
      ⟨4, 5, extendPacket4 0x2a007f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3b003b003b0034007c00dc00c800d9, extendPacket4 0x70007000700100006000e00240005, extendPacket4 0x480348034803780002a808c4618020c1⟩,
      ⟨extendPacket4 0xdd00dd00dd003f000d0045000a007c, extendPacket4 0x15001500150017000f001a00250006, extendPacket4 0x89108910891208a002d280501e002a8⟩,
      ⟨extendPacket4 0xf000f000f0011004a002f0011002d, extendPacket4 0x17001700170021001c001f00280007, extendPacket4 0x208a208a208a41410066348041414209⟩,
      ⟨extendPacket4 0xc600c600c6001a0009007000d30014, extendPacket4 0x1a001a001a0026002d00200029000a, extendPacket4 0x1e001e001e10c202d0055021216060⟩,
      ⟨extendPacket4 0x4e004e004e0025002b002100c800d9, extendPacket4 0x1e001e001e0031003d003000240005, extendPacket4 0x60066006600609090033111100000000⟩], [
      ⟨0, 1, extendPacket4 0x52b952b952b96a6607ff1415000020df⟩,
      ⟨0, 2, extendPacket4 0x601260126012528007803e9520a040de⟩,
      ⟨0, 3, extendPacket4 0x409840984098000016941440007943c0⟩,
      ⟨0, 4, extendPacket4 0x52b952b952b940a1007f0c1400000000⟩,
      ⟨0, 5, extendPacket4 0x528016c1144000000000⟩,
      ⟨1, 2, extendPacket4 0x40e740e740e7606c07800000000020a0⟩,
      ⟨1, 3, extendPacket4 0x20a020a020a00000007f0000000020a0⟩,
      ⟨1, 4, extendPacket4 0x181218121812120b0000005500000000⟩,
      ⟨1, 5, extendPacket4 0x2aaa0000000000000000⟩,
      ⟨2, 3, extendPacket4 0x4600460046000004ca005560520000⟩,
      ⟨2, 4, extendPacket4 0x2a002a002a07aa0000019e00000000⟩,
      ⟨2, 5, extendPacket4 0x208a04ca000000000000⟩,
      ⟨3, 4, extendPacket4 0x2a002a002a00000055005500000000⟩,
      ⟨4, 5, extendPacket4 0x7aa007f005500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3a003a003a00d20022000a004a0039, extendPacket4 0x2e002e002e00020010000d0005000d, extendPacket4 0x8a208a208a230302222018610c20285⟩,
      ⟨extendPacket4 0x150015001500d9003b003b00d9000f, extendPacket4 0x3100310031000500150015000c0017, extendPacket4 0x28282828282834804803048314410483⟩,
      ⟨extendPacket4 0x4f004f004f000b00360031001b0036, extendPacket4 0x37003700370007001a0018000d001a, extendPacket4 0x30033003300304b01e00050504830606⟩,
      ⟨extendPacket4 0x350035003500d200d2000a004a0039, extendPacket4 0x390039003900020030000d0005000d, extendPacket4 0x2d002d002d00006060000000000000⟩,
      ⟨extendPacket4 0xdc00dc00dc00d20011000a004a0039, extendPacket4 0x3c003c003c00020041000d0005000d, extendPacket4 0x10a410a410a400001441000000000000⟩], [
      ⟨0, 1, extendPacket4 0x6a676a676a6752b82d000000000004e1⟩,
      ⟨0, 2, extendPacket4 0x600160016001720a6a0b000047580000⟩,
      ⟨0, 3, extendPacket4 0x124d124d124d00005f0a15de52d34395⟩,
      ⟨0, 4, extendPacket4 0x1232123212320000049f01cb0000007f⟩,
      ⟨0, 5, extendPacket4 0x51ca000000000000⟩,
      ⟨0, 6, extendPacket4 0x16c1000000000000⟩,
      ⟨1, 2, extendPacket4 0x4aed4aed4aed67b90335000000000780⟩,
      ⟨1, 3, extendPacket4 0xa0a0a0a0a0a000052800000000040f4⟩,
      ⟨1, 4, extendPacket4 0x38b238b238b200000000000000000780⟩,
      ⟨1, 5, extendPacket4 0x20a0000000000000⟩,
      ⟨2, 3, extendPacket4 0x46004600460000000007d540d8049e⟩,
      ⟨2, 4, extendPacket4 0x20a020a020a00000002a01cb0000049e⟩,
      ⟨3, 4, extendPacket4 0x2a002a002a0000114113950000007f⟩,
      ⟨3, 6, extendPacket4 0x120b000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd200d200d2002b002f00d200040029, extendPacket4 0x200020002000f001f002100120025, extendPacket4 0x3030303030304803208a483000780891⟩,
      ⟨extendPacket4 0x41004100410014001d004b002b00dd, extendPacket4 0x900090009001800270035001d0027, extendPacket4 0x50505050505048481089483000330891⟩,
      ⟨extendPacket4 0x3400340034001f003200d2001f0029, extendPacket4 0x1000100010001f00380021001f0025, extendPacket4 0x282828282828004b06060000004b0000⟩,
      ⟨extendPacket4 0x1400140014002b00df00d200040029, extendPacket4 0x1800180018000f003f002100120025, extendPacket4 0x48484848484800002805000000000000⟩,
      ⟨extendPacket4 0xd200d200d2002b000800d200040029, extendPacket4 0x200020002000f0044002100120025, extendPacket4 0x1e00000000000000⟩], [
      ⟨0, 1, extendPacket4 0x1274127412746a4c0a200000002a4415⟩,
      ⟨0, 2, extendPacket4 0x6046034a4b3500004440⟩,
      ⟨0, 3, extendPacket4 0x12181218121800000a5f214100000000⟩,
      ⟨0, 4, extendPacket4 0x40b240b240b2408b093f4b6012580000⟩,
      ⟨0, 5, extendPacket4 0x940000000000000⟩,
      ⟨0, 6, extendPacket4 0x1c9e000000000000⟩,
      ⟨1, 2, extendPacket4 0xa2000000000002a4395⟩,
      ⟨1, 3, extendPacket4 0xa200a200a200000125e000000790941⟩,
      ⟨1, 4, extendPacket4 0x20f520f520f50a0a031f000000530000⟩,
      ⟨1, 5, extendPacket4 0x23ea000000000055⟩,
      ⟨2, 3, extendPacket4 0x49f21410000034b⟩,
      ⟨2, 4, extendPacket4 0x2a049f000000530000⟩,
      ⟨2, 5, extendPacket4 0x4ca005500000000⟩,
      ⟨3, 4, extendPacket4 0x2a002a002a00000000000012580000⟩,
      ⟨3, 5, extendPacket4 0x1141000000000000⟩,
      ⟨3, 6, extendPacket4 0x120b000000000000⟩,
      ⟨4, 5, extendPacket4 0x2a019e00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 2532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2532 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 2532 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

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

end Levine.ChartWalshPrice.SignedPivot4_2532
