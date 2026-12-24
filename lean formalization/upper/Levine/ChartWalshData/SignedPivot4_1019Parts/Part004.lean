import Levine.ChartWalshData.SignedPivot4_1019Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1019 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1019 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x1100f6, 0xee0018], 6, ![
    ⟨extendPacket0 0xe20039, extendPacket0 0x7a262a81⟩,
    ⟨extendPacket0 0x2400ba, extendPacket0 0x782800a2⟩,
    ⟨extendPacket0 0x710058, extendPacket0 0x50017a84⟩,
    ⟨extendPacket0 0xc00024, extendPacket0 0x1c107828⟩,
    ⟨extendPacket0 0x4800c0, extendPacket0 0x7a801c10⟩,
    ⟨extendPacket0 0xa000a0, extendPacket0 0x19401940⟩], [
    ⟨16, [
      ⟨extendPacket0 0x240039, extendPacket0 0x20001, extendPacket0 0x50282a80⟩,
      ⟨extendPacket0 0x1d0024, extendPacket0 0x160008, extendPacket0 0x10892828⟩,
      ⟨extendPacket0 0x42001d, extendPacket0 0x210009, extendPacket0 0x661089⟩,
      ⟨extendPacket0 0xd10043, extendPacket0 0x240013, extendPacket0 0x41411221⟩,
      ⟨extendPacket0 0x2e0039, extendPacket0 0x330001, extendPacket0 0x1860000⟩], [
      ⟨0, 1, extendPacket0 0x58a60af5⟩,
      ⟨0, 2, extendPacket0 0x505008da⟩,
      ⟨0, 3, extendPacket0 0x388b⟩,
      ⟨0, 4, extendPacket0 0x8f61a83⟩,
      ⟨0, 5, extendPacket0 0x1400000⟩,
      ⟨1, 2, extendPacket0 0x10db10f1⟩,
      ⟨1, 3, extendPacket0 0x8f0⟩,
      ⟨1, 4, extendPacket0 0x2a00ad⟩,
      ⟨1, 5, extendPacket0 0x9b00000⟩,
      ⟨2, 3, extendPacket0 0x10f1⟩,
      ⟨2, 4, extendPacket0 0x10db1801⟩,
      ⟨2, 5, extendPacket0 0x41cb0000⟩,
      ⟨4, 5, extendPacket0 0x99a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22007c, extendPacket0 0x9000c, extendPacket0 0x60602a8⟩,
      ⟨extendPacket0 0x60045, extendPacket0 0xb000d, extendPacket0 0x618002d⟩,
      ⟨extendPacket0 0x4e0022, extendPacket0 0x1b0016, extendPacket0 0x1e0606⟩,
      ⟨extendPacket0 0x22001b, extendPacket0 0x90017, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x60087⟩,
      ⟨0, 2, extendPacket0 0x105c⟩,
      ⟨0, 3, extendPacket0 0x2a8022f⟩,
      ⟨0, 4, extendPacket0 0x61649⟩,
      ⟨1, 2, extendPacket0 0x205⟩,
      ⟨1, 3, extendPacket0 0xce00000⟩,
      ⟨1, 4, extendPacket0 0xa580000⟩,
      ⟨2, 3, extendPacket0 0x87⟩,
      ⟨2, 4, extendPacket0 0x87⟩,
      ⟨3, 4, extendPacket0 0xa580000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x440006, extendPacket0 0x2a001e, extendPacket0 0x18600c12⟩,
      ⟨extendPacket0 0xa001a, extendPacket0 0x310022, extendPacket0 0x1e00942⟩,
      ⟨extendPacket0 0x280060, extendPacket0 0x380030, extendPacket0 0x19800550⟩], [
      ⟨0, 1, extendPacket0 0x10f102a8⟩,
      ⟨0, 2, extendPacket0 0x8da⟩,
      ⟨0, 3, extendPacket0 0x2a808f0⟩,
      ⟨0, 4, extendPacket0 0x10f11886⟩,
      ⟨0, 5, extendPacket0 0x3e81886⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x87⟩,
      ⟨1, 4, extendPacket0 0x497⟩,
      ⟨1, 5, extendPacket0 0x8f001c7⟩,
      ⟨2, 4, extendPacket0 0x410⟩,
      ⟨3, 4, extendPacket0 0x2820410⟩,
      ⟨3, 5, extendPacket0 0x1400000⟩,
      ⟨4, 5, extendPacket0 0xa580550⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b0023, extendPacket0 0x1d0023, extendPacket0 0x48030303⟩,
      ⟨extendPacket0 0x170007, extendPacket0 0x27002b, extendPacket0 0x48030303⟩], [
      ⟨0, 1, extendPacket0 0x52d20000⟩,
      ⟨0, 2, extendPacket0 0x2a80000⟩,
      ⟨0, 3, extendPacket0 0x588a1a83⟩,
      ⟨0, 4, extendPacket0 0x507a0000⟩,
      ⟨0, 5, extendPacket0 0x588a1886⟩,
      ⟨1, 2, extendPacket0 0x10f10000⟩,
      ⟨1, 3, extendPacket0 0x87⟩,
      ⟨1, 4, extendPacket0 0xa720000⟩,
      ⟨1, 5, extendPacket0 0xad⟩,
      ⟨2, 3, extendPacket0 0x18010000⟩,
      ⟨2, 4, extendPacket0 0x12590000⟩,
      ⟨2, 5, extendPacket0 0x18010000⟩,
      ⟨3, 5, extendPacket0 0x937⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1019 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1019 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1019 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1019
