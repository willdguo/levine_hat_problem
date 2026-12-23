import Levine.ChartWalshData.SignedPivot4_1302Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1302 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1302 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x22002200f5002500f100f400f300f2, 0x9d009d009900b8006c0069009d006c], 6, ![
    ⟨extendPacket0 0x99009900f200d200f200f200b90039, extendPacket0 0xbc10bc141124142411241120b912a81⟩,
    ⟨extendPacket0 0x4c004c00b90031006c0031006c006c, extendPacket0 0x1c801c80b9155010198550101980198⟩,
    ⟨extendPacket0 0x1800180090001800b90090007a0072, extendPacket0 0x7f847f8421147f840b9121141f826002⟩,
    ⟨extendPacket0 0x7a007a00ec00e4009000e400900090, extendPacket0 0x1f821f8220885f0821145f0821142114⟩,
    ⟨extendPacket0 0x88008800c8008800c800c800c800c8, extendPacket0 0x5e905e9058a05e9058a058a058a058a0⟩,
    ⟨extendPacket0 0xc800c800a800c800a800a800a800a8, extendPacket0 0x58a058a05ec058a05ec05ec05ec05ec0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe300e3007c0031006c0031001600a9, extendPacket0 0x90009000c00020002000200060009, extendPacket0 0x144114410198550001985500140a0285⟩,
      ⟨extendPacket0 0x620062008300e3002700a100af000d, extendPacket0 0xc000c00130003000700060007001b, extendPacket0 0x600660061221144109094411140a0285⟩,
      ⟨extendPacket0 0x11001100aa001800a40016001600a9, extendPacket0 0x110011001500040012000900060009, extendPacket0 0x5500550008a261801818181800000000⟩,
      ⟨extendPacket0 0x9000900130007001d0027001600a9, extendPacket0 0x1500150017000b0016000b00060009, extendPacket0 0x285028503333004b1089090900000000⟩,
      ⟨extendPacket0 0x2700270024002e006c0031001600a9, extendPacket0 0x1b001b0018000d0002000200060009, extendPacket0 0x90909092828208a0000000000000000⟩,
      ⟨extendPacket0 0xa600a6007c0031006c0031001600a9, extendPacket0 0x1e001e000c00020002000200060009, extendPacket0 0x1e001e000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xb2f0b2f09661132407d510d02a82a27⟩,
      ⟨0, 2, extendPacket0 0x68b868b86079663a0971011914d60000⟩,
      ⟨0, 3, extendPacket0 0x9380938011003510000097100000000⟩,
      ⟨0, 4, extendPacket0 0xbf00bf01f941840000490c00000241⟩,
      ⟨1, 2, extendPacket0 0x25e025e2a3b051200f6453b02b50000⟩,
      ⟨1, 3, extendPacket0 0xf600f60876010f0000106900002007⟩,
      ⟨1, 4, extendPacket0 0xf600f6000044224094490c00000894⟩,
      ⟨2, 3, extendPacket0 0x74107410201b22180000000000000000⟩,
      ⟨2, 4, extendPacket0 0x74af74af500206011801000000000000⟩,
      ⟨3, 4, extendPacket0 0xbf00bf00e903a7000000000000001c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1800180062001f0062000b00a40027, extendPacket0 0x400040005000f0009001300120007, extendPacket0 0x348034806006140a600608a250280303⟩,
      ⟨extendPacket0 0xaf00af002900a1002900aa001d0013, extendPacket0 0xb000b00060016000c00150013001d, extendPacket0 0x140a140a028514142a8008a250280303⟩,
      ⟨extendPacket0 0x2e002e001e00a600aa000b00a40027, extendPacket0 0xe000e0009001d0019001300120007, extendPacket0 0x208a208a208a001e1806000000000000⟩,
      ⟨extendPacket0 0x18001800a7001f00a8000b00a40027, extendPacket0 0x40004000b000f0020001300120007, extendPacket0 0x420900005280000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a802a842dd50024094417202a80ad5⟩,
      ⟨0, 2, extendPacket0 0x10c010c00017041d0888406b1094608c⟩,
      ⟨0, 3, extendPacket0 0x41604164062000060790971000022b3⟩,
      ⟨0, 4, extendPacket0 0x403f1096490c406062cd⟩,
      ⟨0, 5, extendPacket0 0x4094000000000000⟩,
      ⟨1, 2, extendPacket0 0x367a367a02bf021c0ad6417202b520f2⟩,
      ⟨1, 3, extendPacket0 0x2bf163c00000000000021e2⟩,
      ⟨1, 4, extendPacket0 0x5510480349ec00000984⟩,
      ⟨1, 5, extendPacket0 0x2b7000000000000⟩,
      ⟨2, 3, extendPacket0 0x349b349b20f200b4225a09710000201b⟩,
      ⟨2, 4, extendPacket0 0x408b0000088800e000002007⟩,
      ⟨2, 5, extendPacket0 0x2a8000000000000⟩,
      ⟨3, 4, extendPacket0 0x1bb1096000000000000⟩,
      ⟨4, 5, extendPacket0 0x1089000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302


namespace Levine.ChartWalshPrice.SignedPivot4_1302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1302 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1302 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1302
