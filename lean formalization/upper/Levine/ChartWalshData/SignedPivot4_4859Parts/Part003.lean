import Levine.ChartWalshData.SignedPivot4_4859Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859


namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4859 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859


namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4859 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x620062006200520011006200b10062, 0x9d009d009900990062007900520095], 6, ![
    ⟨extendPacket0 0x710071009400f40064009c00040071, extendPacket0 0x5201520128282f687f3857a878785201⟩,
    ⟨extendPacket0 0x9c009c007100710008007100a80008, extendPacket0 0x57a857a8520152017f8052012e807f80⟩,
    ⟨extendPacket0 0xe800e800e80042007100e000210074, extendPacket0 0x28842884288460625201570454117f2c⟩,
    ⟨extendPacket0 0x220022002200200022002a00420022, extendPacket0 0x6722672267220144672218a260626722⟩,
    ⟨extendPacket0 0x600060006000f00060006000d00060, extendPacket0 0x7400740074057100740074056540740⟩,
    ⟨extendPacket0 0xf000f000f000a800e000f800a000f0, extendPacket0 0x5710571057102e805704289051005710⟩], [
    ⟨16, [
      ⟨extendPacket0 0x50005001100a80004000d00040008, extendPacket0 0x70007001200200011000700010002, extendPacket0 0x2805280555002a80483010a448304b00⟩,
      ⟨extendPacket0 0xbe00be0042001e000c002a00210011, extendPacket0 0xa000a001800250013000800040011, extendPacket0 0x208a208a6060208a033008a244114141⟩,
      ⟨extendPacket0 0x5600560018000d00110056001b0019, extendPacket0 0xe000e0024002b0014000d001e0013, extendPacket0 0x18061806078002a8414118060c210a41⟩,
      ⟨extendPacket0 0x11001100d2001a0019000d00040008, extendPacket0 0x110011002800340016000700010002, extendPacket0 0x55005500303008a20a41000000000000⟩,
      ⟨extendPacket0 0x1d001d000900a80004000d00040008, extendPacket0 0x230023003600200011000700010002, extendPacket0 0x4209420902d000000000000000000000⟩,
      ⟨extendPacket0 0x180018001100a80004000d00040008, extendPacket0 0x240024001200200011000700010002, extendPacket0 0x7800780000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x54fe54fe0826163a0a7501d62e034813⟩,
      ⟨0, 2, extendPacket0 0x3897389700000a3b4b0600b04d660000⟩,
      ⟨0, 3, extendPacket0 0x126812680000002a00000ba328350000⟩,
      ⟨0, 4, extendPacket0 0x5002500228021a001b04000002b34396⟩,
      ⟨0, 5, extendPacket0 0x41414141202423250000000000000000⟩,
      ⟨1, 2, extendPacket0 0x27d127d1088800000301014c001d0000⟩,
      ⟨1, 3, extendPacket0 0x225d225d463800000000126824250000⟩,
      ⟨1, 4, extendPacket0 0x500050012420000094600000c100952⟩,
      ⟨1, 5, extendPacket0 0x58c058c131004980000000000000000⟩,
      ⟨2, 3, extendPacket0 0x288e288e050000000000095e001d0000⟩,
      ⟨2, 4, extendPacket0 0x9da002a138c000000530000⟩,
      ⟨2, 5, extendPacket0 0x15222390000000000000000⟩,
      ⟨3, 4, extendPacket0 0x47800000000000000000000⟩,
      ⟨3, 5, extendPacket0 0x161002990000000000000000⟩,
      ⟨4, 5, extendPacket0 0x15203850000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x140014000d00130008009100a80005, extendPacket0 0x1600160007000e0002000600020005, extendPacket0 0x3048304802a830034b0005052a80002d⟩,
      ⟨extendPacket0 0xd200d2001c00040015001c001f000d, extendPacket0 0x2800280015001100050015001f0007, extendPacket0 0x3030303002a83048090907803480002d⟩,
      ⟨extendPacket0 0xc000c000d0017001d000900080005, extendPacket0 0x3200320007001f0007003600220005, extendPacket0 0x7800780000004b420902851e000000⟩], [
      ⟨0, 1, extendPacket0 0x13321332080c31c90a6d17f202840301⟩,
      ⟨0, 2, extendPacket0 0x124212420000230f4ae20000350201f0⟩,
      ⟨0, 3, extendPacket0 0x12681268000022391b041a5061851264⟩,
      ⟨0, 4, extendPacket0 0x13181318080c20a00000050033030000⟩,
      ⟨0, 5, extendPacket0 0x1242124200000000000009c458a00000⟩,
      ⟨1, 2, extendPacket0 0x32b032b08881288030100000498000c⟩,
      ⟨1, 3, extendPacket0 0x23a123a101781288096c126804851264⟩,
      ⟨1, 4, extendPacket0 0x3a703a74312110d0000100f04980000⟩,
      ⟨1, 5, extendPacket0 0x2fd02fd000000000000024d06010000⟩,
      ⟨2, 3, extendPacket0 0x20a020a0000001781268000000000000⟩,
      ⟨2, 4, extendPacket0 0x21d021d00888002a0000100f00000000⟩,
      ⟨2, 5, extendPacket0 0x208a208a000000000000014c00000000⟩,
      ⟨3, 4, extendPacket0 0x403900000000000000000000⟩,
      ⟨3, 5, extendPacket0 0x1700170000000000000000050280000⟩,
      ⟨4, 5, extendPacket0 0x15a015a000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859


namespace Levine.ChartWalshPrice.SignedPivot4_4859

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4859 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4859 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4859
