import Levine.ChartWalshData.SignedPivot4_4872Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4872 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4872 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x91001100b300e500160036001100b2, 0xe000e00fd00ab00580038001e00bc], 6, ![
    ⟨extendPacket0 0x2a002a00b1002100210071002a0071, extendPacket0 0x18a218a23c4154115411520118a25201⟩,
    ⟨extendPacket0 0x9c006c003c00d200d2002a006c003c, extendPacket0 0x6fa800b806a80832083218a200b806a8⟩,
    ⟨extendPacket0 0x710071002a001000e8004000d9002a, extendPacket0 0x5201520118a2001410840604448118a2⟩,
    ⟨extendPacket0 0x4000400090003c003c00f000400090, extendPacket0 0x6040604685006a806a86f1006046850⟩,
    ⟨extendPacket0 0x6000c000e800680068009c00c00040, extendPacket0 0x7406e40108478c078c06fa86e400604⟩,
    ⟨extendPacket0 0xf000a000a000a000a000c000a000a0, extendPacket0 0x6f1069006900690069006e4069006900⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a002a003c00f300f3003100f3003c, extendPacket0 0x10001000200030003000500050002, extendPacket0 0x8a208a202a844220c215005480302a8⟩,
      ⟨extendPacket0 0xf6004600160031001b001b0006000d, extendPacket0 0xb00030006000500070007000b0013, extendPacket0 0x60061818140a500504834c800a0a02a8⟩,
      ⟨extendPacket0 0x31001d0021003c001d00f000f5003c, extendPacket0 0xc00060009000800090008000e0002, extendPacket0 0x500540a1441102a810892d0042090000⟩,
      ⟨extendPacket0 0x1b0006001d001d00f500f600f3003c, extendPacket0 0xd000b000b0009000d001600050002, extendPacket0 0x4c80001e52801089002d210c00000000⟩,
      ⟨extendPacket0 0xfc0031000b00fe0006001d00f3003c, extendPacket0 0x12000c000d000e000e001900050002, extendPacket0 0x60605005003306061806108900000000⟩,
      ⟨extendPacket0 0x11002a003c00f300f3003100f3003c, extendPacket0 0x140001000200030003000500050002, extendPacket0 0x14410000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x263309e206f4415609424204008b04ac⟩,
      ⟨0, 2, extendPacket0 0x8901ba4145f5117144c145f458f0000⟩,
      ⟨0, 3, extendPacket0 0xae71246140e14bd10560a070f430000⟩,
      ⟨0, 4, extendPacket0 0x25d00001602⟩,
      ⟨1, 2, extendPacket0 0x5045307002a0017192d0c8c458f0000⟩,
      ⟨1, 3, extendPacket0 0x6477025d43c7022209b73be406010000⟩,
      ⟨1, 4, extendPacket0 0x6477000000000000000010890b06008a⟩,
      ⟨2, 3, extendPacket0 0x145f4505007b06161089274141410000⟩,
      ⟨2, 4, extendPacket0 0x115b0d06000000000000025d0b061029⟩,
      ⟨3, 4, extendPacket0 0x216a00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872


namespace Levine.ChartWalshPrice.SignedPivot4_4872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4872 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4872 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4872
