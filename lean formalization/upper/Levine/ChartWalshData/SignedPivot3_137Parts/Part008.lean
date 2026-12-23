import Levine.ChartWalshData.SignedPivot3_137Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x5a005a00340051], 6, ![
    ⟨extendPacket4 0x39003900310072, extendPacket4 0x2aa12aa155217722⟩,
    ⟨extendPacket4 0x24002400720024, extendPacket4 0x7808780877227808⟩,
    ⟨extendPacket4 0x7a007a00080008, extendPacket4 0x8a208a27f807f80⟩,
    ⟨extendPacket4 0x18001800700031, extendPacket4 0x7f847f8411445521⟩,
    ⟨extendPacket4 0x48004800240020, extendPacket4 0x6eb06eb078080070⟩,
    ⟨extendPacket4 0x68006800400070, extendPacket4 0x6ec06ec011301144⟩], [
    ⟨16, [
      ⟨extendPacket4 0x7a007a007a0008, extendPacket4 0x4000400060004, extendPacket4 0x8a208a208a21980⟩,
      ⟨extendPacket4 0xb000b00020015, extendPacket4 0x150015000a000a, extendPacket4 0x33003322220909⟩,
      ⟨extendPacket4 0x1600160016001d, extendPacket4 0x1600160032000e, extendPacket4 0xa0a0a0a0a0a1089⟩,
      ⟨extendPacket4 0x130013001e0008, extendPacket4 0x1d001d00360004, extendPacket4 0x3030303208a0000⟩,
      ⟨extendPacket4 0xe000e007a0008, extendPacket4 0x1e001e00060004, extendPacket4 0x198019800000000⟩], [
      ⟨0, 1, extendPacket4 0x1ae21ae2000001b4⟩,
      ⟨0, 2, extendPacket4 0x2a642a6400000000⟩,
      ⟨0, 3, extendPacket4 0x1f811f8100000000⟩,
      ⟨0, 4, extendPacket4 0xcdc0cdc00000000⟩,
      ⟨1, 2, extendPacket4 0x2802280228310888⟩,
      ⟨1, 3, extendPacket4 0x95b095b223b1834⟩,
      ⟨1, 4, extendPacket4 0x3300332a800000⟩,
      ⟨1, 5, extendPacket4 0x22080000⟩,
      ⟨2, 3, extendPacket4 0x33003300000187⟩,
      ⟨2, 4, extendPacket4 0x266026608880000⟩,
      ⟨2, 5, extendPacket4 0x8880000⟩,
      ⟨3, 4, extendPacket4 0x33003300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d001d00080004, extendPacket4 0x3000300040012, extendPacket4 0x2a802a819800078⟩,
      ⟨extendPacket4 0x1800180015000c, extendPacket4 0x8000800110016, extendPacket4 0x780078009090078⟩,
      ⟨extendPacket4 0x50005001d0004, extendPacket4 0xb000b00150012, extendPacket4 0x528052810890000⟩], [
      ⟨0, 1, extendPacket4 0x1a061a0600001980⟩,
      ⟨0, 2, extendPacket4 0x1971834⟩,
      ⟨0, 3, extendPacket4 0x1fb21fb200000000⟩,
      ⟨0, 4, extendPacket4 0x19800000⟩,
      ⟨1, 2, extendPacket4 0x1108⟩,
      ⟨1, 3, extendPacket4 0xdd80dd800000000⟩,
      ⟨2, 4, extendPacket4 0x8880054⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf000f00170017, extendPacket4 0x270027001b002b, extendPacket4 0x4b004b004b004b⟩,
      ⟨extendPacket4 0x170017001f001f, extendPacket4 0x2f002f001f002f, extendPacket4 0x4b004b004b004b⟩], [
      ⟨0, 1, extendPacket4 0x1980⟩,
      ⟨0, 2, extendPacket4 0x113b1807⟩,
      ⟨0, 3, extendPacket4 0x8bb08bb11080000⟩,
      ⟨0, 5, extendPacket4 0x888088800000000⟩,
      ⟨1, 2, extendPacket4 0x331108⟩,
      ⟨1, 3, extendPacket4 0x888088800000000⟩,
      ⟨1, 5, extendPacket4 0x1884188400000000⟩,
      ⟨2, 3, extendPacket4 0x330033095b0033⟩,
      ⟨2, 4, extendPacket4 0x11080067⟩,
      ⟨3, 4, extendPacket4 0x19800000⟩,
      ⟨3, 5, extendPacket4 0x10db10db00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4000400140006, extendPacket4 0x32003200380033, extendPacket4 0x7800780078001e⟩,
      ⟨extendPacket4 0x1c001c001c000e, extendPacket4 0x3a003a003c0037, extendPacket4 0x7800780078001e⟩], [
      ⟨0, 1, extendPacket4 0x1980⟩,
      ⟨0, 2, extendPacket4 0x11081807⟩,
      ⟨0, 3, extendPacket4 0x888088811080000⟩,
      ⟨0, 5, extendPacket4 0x888088800000000⟩,
      ⟨1, 2, extendPacket4 0x1108⟩,
      ⟨1, 3, extendPacket4 0x888088800000000⟩,
      ⟨1, 5, extendPacket4 0x1884188400000000⟩,
      ⟨2, 3, extendPacket4 0x95b0000⟩,
      ⟨2, 4, extendPacket4 0x11080054⟩,
      ⟨2, 5, extendPacket4 0x330054⟩,
      ⟨3, 4, extendPacket4 0x33003319800000⟩,
      ⟨3, 5, extendPacket4 0x10db10db00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x710071000a0024, extendPacket4 0x110011000e0002, extendPacket4 0x4411441119807800⟩,
      ⟨extendPacket4 0x1900190024002c, extendPacket4 0x31003100100006, extendPacket4 0xa410a4178000780⟩,
      ⟨extendPacket4 0x10001002c0011, extendPacket4 0x39003900140018, extendPacket4 0x55005507801111⟩,
      ⟨extendPacket4 0x67006700670019, extendPacket4 0x700070013001c, extendPacket4 0x4209420942090891⟩,
      ⟨extendPacket4 0x460046006f0067, extendPacket4 0xe000e0017000b, extendPacket4 0xc0c0c0c24094209⟩,
      ⟨extendPacket4 0x710071000a006f, extendPacket4 0x110011000e000f, extendPacket4 0x2409⟩], [
      ⟨0, 1, extendPacket4 0x12bd12bd770801b4⟩,
      ⟨0, 2, extendPacket4 0x255025518172208⟩,
      ⟨0, 3, extendPacket4 0x148f148f11086600⟩,
      ⟨0, 4, extendPacket4 0x601060119800000⟩,
      ⟨0, 5, extendPacket4 0xeba0eba00000000⟩,
      ⟨1, 2, extendPacket4 0x483048302a800888⟩,
      ⟨1, 3, extendPacket4 0xcdc0cdc00001834⟩,
      ⟨1, 4, extendPacket4 0x4803480300001807⟩,
      ⟨2, 3, extendPacket4 0x4540454088801b4⟩,
      ⟨2, 4, extendPacket4 0x88801b4⟩,
      ⟨3, 4, extendPacket4 0x454045400000000⟩,
      ⟨3, 5, extendPacket4 0xd700d700000000⟩,
      ⟨4, 5, extendPacket4 0x33003300000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2400240071007a, extendPacket4 0x2000200210005, extendPacket4 0x78007800441108a2⟩,
      ⟨extendPacket4 0x39003900030070, extendPacket4 0x1000100230020, extendPacket4 0x2a802a8021121144⟩,
      ⟨extendPacket4 0x210021000b0002, extendPacket4 0x9000900270021, extendPacket4 0x5005500548030066⟩,
      ⟨extendPacket4 0x69006900010035, extendPacket4 0x1900190029001a, extendPacket4 0x285028505050909⟩,
      ⟨extendPacket4 0x2400240065003d, extendPacket4 0x200020019001e, extendPacket4 0x28051089⟩], [
      ⟨0, 1, extendPacket4 0x7852785243ad01b4⟩,
      ⟨0, 2, extendPacket4 0x5a2d19b3⟩,
      ⟨0, 3, extendPacket4 0x632063204b00000⟩,
      ⟨0, 4, extendPacket4 0x601060119b30000⟩,
      ⟨0, 5, extendPacket4 0x527116f⟩,
      ⟨1, 2, extendPacket4 0x330888⟩,
      ⟨1, 3, extendPacket4 0x5050505022081834⟩,
      ⟨1, 4, extendPacket4 0x28311807⟩,
      ⟨1, 5, extendPacket4 0x26b80000⟩,
      ⟨2, 3, extendPacket4 0xa0a0187⟩,
      ⟨2, 4, extendPacket4 0x18170187⟩,
      ⟨2, 5, extendPacket4 0xa0a0000⟩,
      ⟨3, 4, extendPacket4 0xe400e401970000⟩,
      ⟨3, 5, extendPacket4 0x1a40000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1200120009000a, extendPacket4 0x240024002d0025, extendPacket4 0x6600660028508a2⟩,
      ⟨extendPacket4 0xa000a006d0061, extendPacket4 0x2c002c001d0038, extendPacket4 0x66006602854411⟩,
      ⟨extendPacket4 0x62006200090013, extendPacket4 0xc000c002d0039, extendPacket4 0x606060600000033⟩,
      ⟨extendPacket4 0x12001200090047, extendPacket4 0x240024002d001b, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0x1200120009004f, extendPacket4 0x240024002d001f, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x4c80⟩,
      ⟨0, 2, extendPacket4 0x92c0c0b⟩,
      ⟨0, 3, extendPacket4 0x63206321108113b⟩,
      ⟨0, 4, extendPacket4 0x19b3113b⟩,
      ⟨0, 5, extendPacket4 0x632063204835500⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x2b11834⟩,
      ⟨1, 4, extendPacket4 0x2b11860⟩,
      ⟨1, 5, extendPacket4 0x6011853⟩,
      ⟨2, 3, extendPacket4 0xa0a01b4⟩,
      ⟨2, 4, extendPacket4 0x1970187⟩,
      ⟨2, 5, extendPacket4 0x33003301a401d3⟩,
      ⟨3, 4, extendPacket4 0x18170000⟩,
      ⟨3, 5, extendPacket4 0x454045401a40000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 137 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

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

end Levine.ChartWalshPrice.SignedPivot3_137
