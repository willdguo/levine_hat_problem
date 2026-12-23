import Levine.ChartWalshData.SignedPivot4_488Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 488 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 488 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 488 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x1900d4], 7, ![
    ⟨extendPacket3 0xba0091, extendPacket3 0x8824401⟩,
    ⟨extendPacket3 0x2400b2, extendPacket3 0x78487702⟩,
    ⟨extendPacket3 0x910008, extendPacket3 0x44017f80⟩,
    ⟨extendPacket3 0x580050, extendPacket3 0x7c840304⟩,
    ⟨extendPacket3 0xc000c0, extendPacket3 0x12501250⟩,
    ⟨extendPacket3 0x400064, extendPacket3 0x3007b48⟩,
    ⟨extendPacket3 0xe000e0, extendPacket3 0x12601260⟩], [
    ⟨16, [
      ⟨extendPacket3 0x240023, extendPacket3 0x20003, extendPacket3 0x30483300⟩,
      ⟨extendPacket3 0x2b0008, extendPacket3 0x50004, extendPacket3 0x48037f80⟩,
      ⟨extendPacket3 0xf0051, extendPacket3 0x70011, extendPacket3 0x10894411⟩,
      ⟨extendPacket3 0x5e0059, extendPacket3 0x130015, extendPacket3 0x40920891⟩,
      ⟨extendPacket3 0x90023, extendPacket3 0x1c0003, extendPacket3 0x28500000⟩], [
      ⟨0, 1, extendPacket3 0x184a7438⟩,
      ⟨0, 2, extendPacket3 0x86498d⟩,
      ⟨0, 4, extendPacket3 0xfe46ce⟩,
      ⟨0, 5, extendPacket3 0x4470⟩,
      ⟨1, 2, extendPacket3 0x703d353d⟩,
      ⟨1, 3, extendPacket3 0x28020000⟩,
      ⟨1, 4, extendPacket3 0x68770348⟩,
      ⟨1, 5, extendPacket3 0x4470⟩,
      ⟨2, 4, extendPacket3 0x780bb8⟩,
      ⟨3, 4, extendPacket3 0x780000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x22002b, extendPacket3 0x190007, extendPacket3 0x6060483⟩,
      ⟨extendPacket3 0x60058, extendPacket3 0x1b000c, extendPacket3 0x6063480⟩,
      ⟨extendPacket3 0x220001, extendPacket3 0x190019, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x220022, extendPacket3 0x19001a, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x8651bf⟩,
      ⟨0, 2, extendPacket3 0x483⟩,
      ⟨0, 3, extendPacket3 0x50d⟩,
      ⟨0, 4, extendPacket3 0x8880483⟩,
      ⟨1, 2, extendPacket3 0x34b3⟩,
      ⟨1, 3, extendPacket3 0x14c71687⟩,
      ⟨1, 4, extendPacket3 0x1b023783⟩,
      ⟨2, 3, extendPacket3 0x483⟩,
      ⟨3, 4, extendPacket3 0x10c2138a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488
