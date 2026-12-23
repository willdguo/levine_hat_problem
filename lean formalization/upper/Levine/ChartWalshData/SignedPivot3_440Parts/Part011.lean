import Levine.ChartWalshData.SignedPivot3_440Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 440 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 440 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 440 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 7 2 [0x25006b0063001b], 6, ![
    ⟨extendPacket6 0x52003100310031, extendPacket6 0x6012540154015401⟩,
    ⟨extendPacket6 0x31004c00640044, extendPacket6 0x540101987f587e18⟩,
    ⟨extendPacket6 0x8005200080052, extendPacket6 0x7f8060127f806012⟩,
    ⟨extendPacket6 0x10001000100018, extendPacket6 0x14001400147f94⟩,
    ⟨extendPacket6 0x64002800520020, extendPacket6 0x7f587ec060120140⟩,
    ⟨extendPacket6 0x40006000600060, extendPacket6 0x660072007200720⟩], [
    ⟨16, [
      ⟨extendPacket6 0x42004c00420027, extendPacket6 0x9000200180007, extendPacket6 0x6006019860064803⟩,
      ⟨extendPacket6 0x26002100260018, extendPacket6 0x190009001a0008, extendPacket6 0x61844110c124b00⟩,
      ⟨extendPacket6 0x2e0042002e0029, extendPacket6 0x1d000c001e0009, extendPacket6 0x60066006408c0285⟩,
      ⟨extendPacket6 0x1f000e001f000e, extendPacket6 0x1f000e001f000e, extendPacket6 0x4b210c04c80186⟩,
      ⟨extendPacket6 0x40000900040027, extendPacket6 0x20001900220007, extendPacket6 0x660028528500000⟩,
      ⟨extendPacket6 0x2b002600420027, extendPacket6 0x27001e00180007, extendPacket6 0x33060600000000⟩], [
      ⟨0, 1, extendPacket6 0x44f401fe0e13⟩,
      ⟨0, 2, extendPacket6 0x661e443c458a0433⟩,
      ⟨0, 3, extendPacket6 0x408b443c000041ef⟩,
      ⟨0, 4, extendPacket6 0x60010601443c0000⟩,
      ⟨0, 5, extendPacket6 0x76000000001544⟩,
      ⟨1, 2, extendPacket6 0x61ff00564c30⟩,
      ⟨1, 3, extendPacket6 0x408b012828540896⟩,
      ⟨1, 4, extendPacket6 0x4df02b66c760000⟩,
      ⟨1, 5, extendPacket6 0x4a9000028541544⟩,
      ⟨2, 3, extendPacket6 0x61f405d001e01fe⟩,
      ⟨2, 4, extendPacket6 0x1e02b600000000⟩,
      ⟨2, 5, extendPacket6 0x68000000000000⟩,
      ⟨3, 4, extendPacket6 0x7604a900000000⟩,
      ⟨4, 5, extendPacket6 0x2c0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x12001e00080016, extendPacket6 0x21000600040006, extendPacket6 0x244261805280140a⟩,
      ⟨extendPacket6 0x23002f00210011, extendPacket6 0x23000700090011, extendPacket6 0x33300350051441⟩,
      ⟨extendPacket6 0x1a002800290007, extendPacket6 0x250010000d0017, extendPacket6 0x186052800285004b⟩,
      ⟨extendPacket6 0x24000700080016, extendPacket6 0x30001700040006, extendPacket6 0x1818030300000000⟩,
      ⟨extendPacket6 0x15001e00080016, extendPacket6 0x32000600040006, extendPacket6 0x2409000000000000⟩], [
      ⟨0, 1, extendPacket6 0x300351344694100d⟩,
      ⟨0, 2, extendPacket6 0xc21347c54ab1013⟩,
      ⟨0, 3, extendPacket6 0x5002017a⟩,
      ⟨0, 4, extendPacket6 0x20941221443c1420⟩,
      ⟨0, 5, extendPacket6 0x1544⟩,
      ⟨1, 2, extendPacket6 0x1420000024230601⟩,
      ⟨1, 3, extendPacket6 0x3000000⟩,
      ⟨1, 4, extendPacket6 0x10ff03806500017a⟩,
      ⟨1, 5, extendPacket6 0x68000000001544⟩,
      ⟨2, 3, extendPacket6 0x1b60348⟩,
      ⟨2, 4, extendPacket6 0xc21468a213c017a⟩,
      ⟨2, 5, extendPacket6 0x68000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x800190018002e, extendPacket6 0x40011000c001e, extendPacket6 0x52800a414b006006⟩,
      ⟨extendPacket6 0x2100170007001f, extendPacket6 0xa001f0013001f, extendPacket6 0x500548484b003003⟩,
      ⟨extendPacket6 0x29001d0018000d, extendPacket6 0xe0023000c002b, extendPacket6 0x285420900005005⟩], [
      ⟨0, 1, extendPacket6 0x64a804b74fb42010⟩,
      ⟨0, 2, extendPacket6 0x443c443c4422542f⟩,
      ⟨0, 3, extendPacket6 0x44224422001e⟩,
      ⟨0, 4, extendPacket6 0x408b443c542f⟩,
      ⟨0, 5, extendPacket6 0x40430000400f⟩,
      ⟨1, 2, extendPacket6 0x32ab00c80f210601⟩,
      ⟨1, 3, extendPacket6 0x500200c80f210000⟩,
      ⟨1, 4, extendPacket6 0xf690f210433⟩,
      ⟨1, 5, extendPacket6 0xc800001013⟩,
      ⟨2, 3, extendPacket6 0x2b600000000022c⟩,
      ⟨2, 4, extendPacket6 0xce900000000⟩,
      ⟨3, 4, extendPacket6 0xce90000001e⟩,
      ⟨3, 5, extendPacket6 0x1e⟩,
      ⟨4, 5, extendPacket6 0x38000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x180003000f0024, extendPacket6 0xc002500170022, extendPacket6 0x4b000033004b4830⟩,
      ⟨extendPacket6 0x7002b00170003, extendPacket6 0x130035001b0025, extendPacket6 0x4b000033004b0033⟩,
      ⟨extendPacket6 0x180003000f001b, extendPacket6 0xc00250017002d, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0x64a800d645944c30⟩,
      ⟨0, 2, extendPacket6 0xf01443c0501443c⟩,
      ⟨0, 3, extendPacket6 0x4a94011⟩,
      ⟨0, 4, extendPacket6 0x408b443c0000⟩,
      ⟨0, 5, extendPacket6 0x1420⟩,
      ⟨1, 2, extendPacket6 0x6f000000246b0c21⟩,
      ⟨1, 3, extendPacket6 0x44220000246b0812⟩,
      ⟨1, 4, extendPacket6 0x4422013665000000⟩,
      ⟨1, 5, extendPacket6 0x1420⟩,
      ⟨2, 3, extendPacket6 0xf0100000000017a⟩,
      ⟨2, 4, extendPacket6 0xf01442221220000⟩,
      ⟨2, 5, extendPacket6 0x164⟩,
      ⟨3, 4, extendPacket6 0x208a0000⟩,
      ⟨4, 5, extendPacket6 0x12800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf000d00250009, extendPacket6 0x17002b002b0019, extendPacket6 0x4b002d002d2850⟩,
      ⟨extendPacket6 0x170025002d0015, extendPacket6 0x1b003b002f0023, extendPacket6 0x4b002d002d2828⟩,
      ⟨extendPacket6 0xf000d00250004, extendPacket6 0x17002b002b0032, extendPacket6 0x78⟩], [
      ⟨0, 1, extendPacket6 0x64a800d60000001e⟩,
      ⟨0, 2, extendPacket6 0x4422443c05010000⟩,
      ⟨0, 3, extendPacket6 0x408b000000000000⟩,
      ⟨0, 4, extendPacket6 0x408b00000164⟩,
      ⟨0, 5, extendPacket6 0x15880164⟩,
      ⟨1, 2, extendPacket6 0x60010000051f0000⟩,
      ⟨1, 3, extendPacket6 0x408b000000002a30⟩,
      ⟨1, 4, extendPacket6 0x12800002978⟩,
      ⟨1, 5, extendPacket6 0x1d002b54⟩,
      ⟨2, 3, extendPacket6 0x1e0000⟩,
      ⟨2, 4, extendPacket6 0x68443c00000000⟩,
      ⟨2, 5, extendPacket6 0x9200000⟩,
      ⟨3, 4, extendPacket6 0x68001e0000017a⟩,
      ⟨3, 5, extendPacket6 0x348⟩,
      ⟨4, 5, extendPacket6 0x12800000164⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
