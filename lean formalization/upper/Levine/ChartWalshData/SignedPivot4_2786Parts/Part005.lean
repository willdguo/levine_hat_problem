import Levine.ChartWalshData.SignedPivot4_2786Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2786 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2786 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xb500b500b500b50042009300d100a1, 0xf800f800f800f800a9004400420042], 6, ![
    ⟨extendPacket0 0xea00ea00ea00ea00b4001100b400b4, extendPacket0 0x44824482448244822928554129282928⟩,
    ⟨extendPacket0 0x190019001900190091000800080008, extendPacket0 0x2ac12ac12ac12ac104417f807f807f80⟩,
    ⟨extendPacket0 0xa000a000a000a000a000a2001100a0, extendPacket0 0x51445144514451445144372255415144⟩,
    ⟨extendPacket0 0x3000300030003000b0002000200091, extendPacket0 0x500050005000505150004400440441⟩,
    ⟨extendPacket0 0x4800480048004800e200f400e200e2, extendPacket0 0x73a073a073a073a03b0225083b023b02⟩,
    ⟨extendPacket0 0xf400f400f400f4008800b000b000b0, extendPacket0 0x25082508250825082e80515051505150⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1900190019001900250011000800b4, extendPacket0 0x20002000200020003000100020001, extendPacket0 0xa410a410a410a410909550019802828⟩,
      ⟨extendPacket0 0x2900290029002900a0000800040008, extendPacket0 0xa000a000a000a0004000200210002, extendPacket0 0x8910891089108911144198018182d00⟩,
      ⟨extendPacket0 0x90009000900090001400aa000c001c, extendPacket0 0xc000c000c000c0005000600230007, extendPacket0 0x4114411441144114484808a201980528⟩,
      ⟨extendPacket0 0x200020002000200310012000800b4, extendPacket0 0x150015001500150006002400020001, extendPacket0 0x66666666666666665005442200000000⟩,
      ⟨extendPacket0 0x1e001e001e001e00250011000800b4, extendPacket0 0x210021002100210003000100020001, extendPacket0 0x208a208a208a208a0000000000000000⟩,
      ⟨extendPacket0 0x1c001c001c001c00250011000800b4, extendPacket0 0x340034003400340003000100020001, extendPacket0 0x5280528052805280000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x42a442a442a442a408df12441c983c3f⟩,
      ⟨0, 2, extendPacket0 0x45f045f045f045f410a469804d419aa⟩,
      ⟨0, 4, extendPacket0 0x40264026402640260000000000000000⟩,
      ⟨0, 5, extendPacket0 0x40a040a040a040a0000410a09440000⟩,
      ⟨1, 2, extendPacket0 0x6302630263026302559d08a200000c0b⟩,
      ⟨1, 3, extendPacket0 0x8f708f708f708f70000000000000000⟩,
      ⟨1, 4, extendPacket0 0x22082208220822080000000000000000⟩,
      ⟨1, 5, extendPacket0 0x21a621a621a621a60000054510930000⟩,
      ⟨2, 3, extendPacket0 0x415f415f415f415f0000000000000000⟩,
      ⟨2, 4, extendPacket0 0x550055005500550a08000000000000⟩,
      ⟨2, 5, extendPacket0 0x40a040a040a040a0603002200000000⟩,
      ⟨4, 5, extendPacket0 0x12c012c012c012c0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2786 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2786 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786
