import Levine.ChartWalshData.SignedPivot5_3270Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270


namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3270 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270


namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3270 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0xd5017c009c00e6], 8, ![
    ⟨extendPacket0 0xe2011100910111, extendPacket0 0x6b02014159410141⟩,
    ⟨extendPacket0 0x11100e2016200e2, extendPacket0 0x1416b0233026b02⟩,
    ⟨extendPacket0 0x108007400740108, extendPacket0 0x2b80790879082b80⟩,
    ⟨extendPacket0 0x2001a0002001a0, extendPacket0 0x44584400445844⟩,
    ⟨extendPacket0 0x1f4003001b001f4, extendPacket0 0x2108005058502108⟩,
    ⟨extendPacket0 0x1b001c0004001b0, extendPacket0 0x5850592001205850⟩,
    ⟨extendPacket0 0x1c00080008801c0, extendPacket0 0x59200c0073805920⟩,
    ⟨extendPacket0 0x100010801000100, extendPacket0 0x54002b8054005400⟩], [
    ⟨16, [
      ⟨extendPacket0 0x10800270162004a, extendPacket0 0x4000f0002000e, extendPacket0 0x2a80090933001806⟩,
      ⟨extendPacket0 0x19004400430116, extendPacket0 0x6001400130012, extendPacket0 0x20c1181830030a0a⟩,
      ⟨extendPacket0 0x700810037015c, extendPacket0 0x1300190017001c, extendPacket0 0x4b0011110303120c⟩,
      ⟨extendPacket0 0x1b000270162004a, extendPacket0 0x20000f0002000e, extendPacket0 0x5050000000000000⟩,
      ⟨extendPacket0 0x15200270162004a, extendPacket0 0x21000f0002000e, extendPacket0 0x2112000000000000⟩,
      ⟨extendPacket0 0x4300270162004a, extendPacket0 0x23000f0002000e, extendPacket0 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6c5f0d05164c037c⟩,
      ⟨0, 2, extendPacket0 0xa301d292121037c⟩,
      ⟨0, 3, extendPacket0 0xd5000000000⟩,
      ⟨0, 4, extendPacket0 0x46b0005500000000⟩,
      ⟨0, 5, extendPacket0 0x51fc000000000000⟩,
      ⟨1, 2, extendPacket0 0x2d7102c02824e02⟩,
      ⟨1, 3, extendPacket0 0x1d2900001ffe⟩,
      ⟨1, 4, extendPacket0 0x21740000376d0b9f⟩,
      ⟨1, 5, extendPacket0 0x1465000000000000⟩,
      ⟨2, 3, extendPacket0 0x107900004463⟩,
      ⟨2, 4, extendPacket0 0x1fe00000329⟩,
      ⟨3, 4, extendPacket0 0xcfb0000159f⟩,
      ⟨4, 5, extendPacket0 0x8e7000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270


namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3270 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3270 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270
