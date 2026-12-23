import Levine.ChartWalshData.SignedPivot3_732Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 732 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 732 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 732 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x60053, 0x5b0055], 5, ![
    ⟨extendPacket1 0x110011, extendPacket1 0x55415541⟩,
    ⟨extendPacket1 0x160008, extendPacket1 0x1e0a7f80⟩,
    ⟨extendPacket1 0x200016, extendPacket1 0x1641e0a⟩,
    ⟨extendPacket1 0x700020, extendPacket1 0x15700164⟩,
    ⟨extendPacket1 0x480070, extendPacket1 0x6b801570⟩], [
    ⟨16, [
      ⟨extendPacket1 0x70008, extendPacket1 0x30002, extendPacket1 0x3030780⟩,
      ⟨extendPacket1 0x90007, extendPacket1 0x1d0005, extendPacket1 0x2850303⟩,
      ⟨extendPacket1 0xe000f, extendPacket1 0x1e0007, extendPacket1 0x1860483⟩], [
      ⟨0, 1, extendPacket1 0x2d70195⟩,
      ⟨0, 2, extendPacket1 0x4270784⟩,
      ⟨0, 3, extendPacket1 0x1a10000⟩,
      ⟨0, 4, extendPacket1 0x2d70000⟩,
      ⟨1, 2, extendPacket1 0x4460282⟩,
      ⟨1, 3, extendPacket1 0x2820000⟩,
      ⟨1, 4, extendPacket1 0x2820000⟩,
      ⟨2, 4, extendPacket1 0x3420000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x110011, extendPacket1 0x10001, extendPacket1 0x55001441⟩,
      ⟨extendPacket1 0x160019, extendPacket1 0x20003, extendPacket1 0x1e0020c1⟩,
      ⟨extendPacket1 0x180049, extendPacket1 0x1c001b, extendPacket1 0x7800285⟩,
      ⟨extendPacket1 0x1f0031, extendPacket1 0x1f0009, extendPacket1 0x4835005⟩,
      ⟨extendPacket1 0x310028, extendPacket1 0x5000a, extendPacket1 0x50056600⟩,
      ⟨extendPacket1 0x360011, extendPacket1 0x60001, extendPacket1 0x18060000⟩], [
      ⟨0, 1, extendPacket1 0x2d76610⟩,
      ⟨0, 2, extendPacket1 0x44a60000⟩,
      ⟨0, 3, extendPacket1 0x1a110f2⟩,
      ⟨0, 4, extendPacket1 0x2d70061⟩,
      ⟨1, 2, extendPacket1 0xcc40000⟩,
      ⟨1, 3, extendPacket1 0x28220d5⟩,
      ⟨1, 4, extendPacket1 0x2820282⟩,
      ⟨2, 4, extendPacket1 0x3420000⟩,
      ⟨3, 4, extendPacket1 0x4c6⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x41001e, extendPacket1 0xd0006, extendPacket1 0x41416180⟩,
      ⟨extendPacket1 0x46004e, extendPacket1 0xe001e, extendPacket1 0x1e0186⟩,
      ⟨extendPacket1 0x27003e, extendPacket1 0x7000e, extendPacket1 0x42096006⟩,
      ⟨extendPacket1 0x70001e, extendPacket1 0x80006, extendPacket1 0x5500000⟩,
      ⟨extendPacket1 0x68001e, extendPacket1 0x140006, extendPacket1 0x22440000⟩,
      ⟨extendPacket1 0x7e001e, extendPacket1 0x160006, extendPacket1 0x24420000⟩], [
      ⟨0, 1, extendPacket1 0x44cd0000⟩,
      ⟨0, 3, extendPacket1 0x44c745d2⟩,
      ⟨0, 4, extendPacket1 0x70401c0⟩,
      ⟨1, 2, extendPacket1 0x6a50000⟩,
      ⟨1, 3, extendPacket1 0x3e2080⟩,
      ⟨1, 4, extendPacket1 0x22020282⟩,
      ⟨2, 3, extendPacket1 0x550000⟩,
      ⟨2, 4, extendPacket1 0x3170282⟩,
      ⟨3, 4, extendPacket1 0x4c6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732
