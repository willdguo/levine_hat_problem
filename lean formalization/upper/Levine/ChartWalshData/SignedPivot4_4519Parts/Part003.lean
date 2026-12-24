import Levine.ChartWalshData.SignedPivot4_4519Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519


namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4519 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519


namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4519 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x320032003200320032003200320032, 0x1d001d001d00b8002d0088009500e5], 6, ![
    ⟨extendPacket0 0x310031003100310031003100310031, extendPacket0 0x54015401540154015401540154015401⟩,
    ⟨extendPacket0 0x4c004c004c0044004c0044000800c8, extendPacket0 0x1d801d801d87e5801d87e587f800980⟩,
    ⟨extendPacket0 0x9a009a009a009200520052009200d2, extendPacket0 0x69d269d269d216526052605216521072⟩,
    ⟨extendPacket0 0xf800f800f8003000f8003000f000b0, extendPacket0 0x8d408d408d4015408d4015477547174⟩,
    ⟨extendPacket0 0x800080008000400080004000400084, extendPacket0 0x70207020702006207020062006200858⟩,
    ⟨extendPacket0 0xc000c000c000c800c000c8008400c0, extendPacket0 0x76007600760009807600098008587600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4c004c004c0001004c00160008002b, extendPacket0 0x20002000200090002000600020007, extendPacket0 0x19801980198411401981e0033004803⟩,
      ⟨extendPacket0 0xf800f800f80004002f002700710062, extendPacket0 0x8000800080012000700070011000c, extendPacket0 0x8c408c408c478780483480312216006⟩,
      ⟨extendPacket0 0x2e002e002e00e20005000100220005, extendPacket0 0xe000e000e001c001b0009001c0019, extendPacket0 0x20942094209411220505500522222805⟩,
      ⟨extendPacket0 0x1f001f001f001e002600260013002b, extendPacket0 0xf000f000f0026002e000e001d0007, extendPacket0 0x304830483048208a001e060603030000⟩,
      ⟨extendPacket0 0x1a001a001a00f8004c00160008002b, extendPacket0 0x140014001400280002000600020007, extendPacket0 0x19801980198008c40000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x504c504c504c50020184188117024205⟩,
      ⟨0, 2, extendPacket0 0x722072207220501c061f1017061f421b⟩,
      ⟨0, 3, extendPacket0 0x5002500250025186061f543504b9601f⟩,
      ⟨0, 4, extendPacket0 0x50025002500250020601000014201207⟩,
      ⟨1, 2, extendPacket0 0x437943794379622b008c40152701001e⟩,
      ⟨1, 3, extendPacket0 0x1e001e001e00500108023627010000⟩,
      ⟨1, 4, extendPacket0 0x184018401843aef0116000027010912⟩,
      ⟨1, 5, extendPacket0 0x28ce001e000000000000⟩,
      ⟨2, 3, extendPacket0 0x4a254a254a25022a001e001e0000601f⟩,
      ⟨2, 4, extendPacket0 0x580458045804022a0000000002b81a91⟩,
      ⟨2, 5, extendPacket0 0x19a001e000000000000⟩,
      ⟨3, 4, extendPacket0 0x3b0001e000002b82b16⟩,
      ⟨3, 5, extendPacket0 0x896001e000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519


namespace Levine.ChartWalshPrice.SignedPivot4_4519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4519 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4519 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4519
