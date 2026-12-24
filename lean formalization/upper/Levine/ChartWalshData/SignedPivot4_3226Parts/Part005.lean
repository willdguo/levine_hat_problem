import Levine.ChartWalshData.SignedPivot4_3226Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3226 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3226 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0x1100e60011001100f6003500110061001100a700b700110011001100110011, 0x780079006c003c00690028006400fe00be0038002800680038002800e600b6], 6, ![
    ⟨extendPacket0 0xaa00e200aa00aa00e200c200e200e200aa0071001100aa00aa00aa00e200c2, extendPacket0 0x7b8201227b827b8201220142012201227b82500155417b827b827b8201220142⟩,
    ⟨extendPacket0 0x2c00710024002400310011000800fc002400c200c2002c002c002c00080008, extendPacket0 0x798500178187818552155417f8060a87818014201420798079807987f807f80⟩,
    ⟨extendPacket0 0x7900c80071007100c8008000710088007100e800e800710071007900710071, extendPacket0 0x2f8118a45001500118a4620450011d84500118c418c4500150012f8150015001⟩,
    ⟨extendPacket0 0x4800fc0048004000bc00d400240031004000dc00bc00480040004000240024, extendPacket0 0x7aa060a87aa0052065881f4878185521052060c865887aa00520052078187818⟩,
    ⟨extendPacket0 0x60006000600068006000400060006000680040004000600068006800600040, extendPacket0 0x540054005407ac005400520054005407ac00520052005407ac07ac005400520⟩,
    ⟨extendPacket0 0x8000d000800080009000f800800090008800f0009000800080008000c000e0, extendPacket0 0x6204673062046204621018d0620462101d846750621062046204620467246744⟩], [
    ⟨16, [
      ⟨extendPacket0 0xaa002a00aa00aa00c800160008001e00aa002a002a00aa00aa00aa00a600a6, extendPacket0 0x1000500010001000400090002000300010006000600010001000100190019, extendPacket0 0x330001863300198010a40a0a0780208a19801980198019801980198000780078⟩,
      ⟨extendPacket0 0x2c001e002a0015002a00c50013002f002800a800a800280028002800ae00ae, extendPacket0 0x200090021000e0005000a0025000b001800140014001800180018001b001b, extendPacket0 0x198208a01862828180642090303208a19801980198019801980198000780078⟩,
      ⟨extendPacket0 0x1d004500a40028001b0007001b001e00aa002a002a00aa00aa00aa00a600a6, extendPacket0 0xe000e002200180007000b0027000300010006000600010001000100190019, extendPacket0 0x10892805120c198008a248030483000000000000000000000000000000000000⟩,
      ⟨extendPacket0 0x4c00a7000e00a600c800160008001e00aa002a002a00aa00aa00aa00a600a6, extendPacket0 0x12000f0023001b000400090002000300010006000600010001000100190019, extendPacket0 0x2d00909208a2828000000000000000000000000000000000000000000000000⟩,
      ⟨extendPacket0 0x19002a00aa00aa00c800160008001e00aa002a002a00aa00aa00aa00a600a6, extendPacket0 0x14000500010001000400090002000300010006000600010001000100190019, extendPacket0 0x20c1000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1644116912af08881022005b078601e000000000142c0cc00ca00ca105240544⟩,
      ⟨0, 2, extendPacket0 0x35ac19df0000216c008c4209000004c900000000000000000000000000000000⟩,
      ⟨0, 3, extendPacket0 0x108921c6000019e1000008180000046e1dc50000000018011dc91dc800000000⟩,
      ⟨0, 4, extendPacket0 0x220800000000388d00000000000000001801000010421da91801180105240544⟩,
      ⟨0, 5, extendPacket0 0x1b650000000009680000000006a00000000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xab003e0000084a08880000458f000000001801088800000000000000000000⟩,
      ⟨1, 3, extendPacket0 0x14b2018000000000000020c000021f800002094000009c20000000000180018⟩,
      ⟨1, 4, extendPacket0 0x15300000000088800000000000000000000055c0545000009a209a303420322⟩,
      ⟨1, 5, extendPacket0 0x28040000000009685782000000002428000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x14b008c00000122000000000000000000000000000000000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x14b0000000000000000000000000000000018d3088800000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x214a00000000000000005280000000000000000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x122000000000000000000000000000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x3a20000000000000000000002a202c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3226 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3226 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3226 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226
