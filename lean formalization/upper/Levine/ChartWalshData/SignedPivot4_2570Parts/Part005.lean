import Levine.ChartWalshData.SignedPivot4_2570Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2570 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2570 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb600b6, 0xa90099], 6, ![
    ⟨extendPacket0 0xca00ca, extendPacket0 0xdc20dc2⟩,
    ⟨extendPacket0 0x710071, extendPacket0 0x50015001⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x5040504⟩,
    ⟨extendPacket0 0x380038, extendPacket0 0x7fd07fd0⟩,
    ⟨extendPacket0 0xb400b4, extendPacket0 0x69086908⟩,
    ⟨extendPacket0 0xe000e8, extendPacket0 0x14606be0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x830031, extendPacket0 0xb0006, extendPacket0 0x22115500⟩,
      ⟨extendPacket0 0x60038, extendPacket0 0x1d0008, extendPacket0 0xc126180⟩,
      ⟨extendPacket0 0x2a000f, extendPacket0 0x210013, extendPacket0 0x8a23480⟩,
      ⟨extendPacket0 0x1b0031, extendPacket0 0x270006, extendPacket0 0x4830000⟩,
      ⟨extendPacket0 0x120031, extendPacket0 0x290006, extendPacket0 0x22220000⟩], [
      ⟨0, 1, extendPacket0 0x4d600c0⟩,
      ⟨0, 2, extendPacket0 0x8880528⟩,
      ⟨0, 3, extendPacket0 0x3c0531a5⟩,
      ⟨0, 4, extendPacket0 0x2c4604a4⟩,
      ⟨0, 5, extendPacket0 0x1c8f0000⟩,
      ⟨1, 2, extendPacket0 0x10315028⟩,
      ⟨1, 3, extendPacket0 0x3239204a⟩,
      ⟨1, 4, extendPacket0 0x5116⟩,
      ⟨1, 5, extendPacket0 0x10430000⟩,
      ⟨2, 3, extendPacket0 0x10310000⟩,
      ⟨3, 4, extendPacket0 0x726001⟩,
      ⟨3, 5, extendPacket0 0x32ab0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x310009, extendPacket0 0x6000e, extendPacket0 0x55000285⟩,
      ⟨extendPacket0 0x38003e, extendPacket0 0x80015, extendPacket0 0x61800186⟩,
      ⟨extendPacket0 0xf0037, extendPacket0 0x13001b, extendPacket0 0x34800303⟩], [
      ⟨0, 1, extendPacket0 0xe010a3⟩,
      ⟨0, 2, extendPacket0 0x5280976⟩,
      ⟨0, 3, extendPacket0 0x31a532ab⟩,
      ⟨0, 4, extendPacket0 0x4a421b4⟩,
      ⟨1, 2, extendPacket0 0x5028112f⟩,
      ⟨1, 3, extendPacket0 0x206a0000⟩,
      ⟨1, 4, extendPacket0 0x51361011⟩,
      ⟨2, 3, extendPacket0 0x136d⟩,
      ⟨2, 4, extendPacket0 0x904⟩,
      ⟨3, 4, extendPacket0 0x60011221⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x90083, extendPacket0 0xe000b, extendPacket0 0x2852211⟩,
      ⟨extendPacket0 0x3e0006, extendPacket0 0x15001d, extendPacket0 0x1861212⟩,
      ⟨extendPacket0 0x370013, extendPacket0 0x1b0027, extendPacket0 0x3033003⟩], [
      ⟨0, 1, extendPacket0 0x10a30072⟩,
      ⟨0, 2, extendPacket0 0x9760000⟩,
      ⟨0, 3, extendPacket0 0x32ab0242⟩,
      ⟨0, 4, extendPacket0 0x21940072⟩,
      ⟨0, 5, extendPacket0 0x242⟩,
      ⟨1, 2, extendPacket0 0x112f1011⟩,
      ⟨1, 3, extendPacket0 0x1253⟩,
      ⟨1, 4, extendPacket0 0x10310000⟩,
      ⟨1, 5, extendPacket0 0x1011⟩,
      ⟨2, 3, extendPacket0 0x134d3219⟩,
      ⟨2, 4, extendPacket0 0x9040000⟩,
      ⟨3, 4, extendPacket0 0x12211253⟩,
      ⟨3, 5, extendPacket0 0x204a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2570 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2570 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2570 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570
