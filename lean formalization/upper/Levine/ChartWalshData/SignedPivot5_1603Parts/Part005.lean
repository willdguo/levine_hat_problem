import Levine.ChartWalshData.SignedPivot5_1603Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1603 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1603


namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1603 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1d101d1, 0x1340134, 0x4800f8], 6, ![
    ⟨extendPacket0 0x1da01da, extendPacket0 0x3cc23cc2⟩,
    ⟨extendPacket0 0x310031, extendPacket0 0x55015501⟩,
    ⟨extendPacket0 0x184018c, extendPacket0 0x5c4823c8⟩,
    ⟨extendPacket0 0x780078, extendPacket0 0x7ec47ec4⟩,
    ⟨extendPacket0 0x1680160, extendPacket0 0x5ed02150⟩,
    ⟨extendPacket0 0x1a001a0, extendPacket0 0x24602460⟩], [
    ⟨16, [
      ⟨extendPacket0 0x310031, extendPacket0 0x20002, extendPacket0 0x55005500⟩,
      ⟨extendPacket0 0x1b5001f, extendPacket0 0x6000f, extendPacket0 0x909140a⟩,
      ⟨extendPacket0 0x17008b, extendPacket0 0xf0013, extendPacket0 0x48034803⟩,
      ⟨extendPacket0 0x830107, extendPacket0 0x130017, extendPacket0 0x11110909⟩,
      ⟨extendPacket0 0x1210031, extendPacket0 0x1a0002, extendPacket0 0x5050000⟩,
      ⟨extendPacket0 0x14e0031, extendPacket0 0x1d0002, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x4162445c⟩,
      ⟨0, 2, extendPacket0 0x401d1f33⟩,
      ⟨0, 3, extendPacket0 0x4c3c120b⟩,
      ⟨0, 4, extendPacket0 0x3406008e⟩,
      ⟨1, 2, extendPacket0 0x411c0167⟩,
      ⟨1, 3, extendPacket0 0x411c0540⟩,
      ⟨1, 4, extendPacket0 0x7e4162⟩,
      ⟨2, 3, extendPacket0 0x7e0119⟩,
      ⟨2, 4, extendPacket0 0x7e008e⟩,
      ⟨3, 4, extendPacket0 0x20580000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6f0067, extendPacket0 0x70007, extendPacket0 0x4834803⟩,
      ⟨extendPacket0 0x490049, extendPacket0 0xa000a, extendPacket0 0x2852805⟩,
      ⟨extendPacket0 0x26002e, extendPacket0 0xd000d, extendPacket0 0x6066006⟩], [
      ⟨0, 1, extendPacket0 0x43f2467⟩,
      ⟨0, 2, extendPacket0 0x44b42c61⟩,
      ⟨0, 3, extendPacket0 0x429f0c5f⟩,
      ⟨1, 2, extendPacket0 0x4410427⟩,
      ⟨1, 3, extendPacket0 0x6554545⟩,
      ⟨2, 3, extendPacket0 0x2140167⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1603


namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1603 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1603 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1603


namespace Levine.ChartWalshPrice.SignedPivot5_1603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1603 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1603
