import Levine.ChartWalshData.SignedPivot3_993Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 993 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x110003, 0x120034], 5, ![
    ⟨extendPacket0 0x240073, extendPacket0 0x7d382e03⟩,
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0x730040, extendPacket0 0x2e031864⟩,
    ⟨extendPacket0 0x200054, extendPacket0 0x5406008⟩,
    ⟨extendPacket0 0x600070, extendPacket0 0x1d241d30⟩], [
    ⟨8, [
      ⟨extendPacket0 0x80040, extendPacket0 0x20004, extendPacket0 0x19801860⟩,
      ⟨extendPacket0 0x2c0003, extendPacket0 0x30011, extendPacket0 0x2a81111⟩,
      ⟨extendPacket0 0x4006f, extendPacket0 0x9000f, extendPacket0 0x18180924⟩,
      ⟨extendPacket0 0x130043, extendPacket0 0x140015, extendPacket0 0x3030055⟩,
      ⟨extendPacket0 0x570040, extendPacket0 0x50004, extendPacket0 0x330000⟩], [
      ⟨0, 1, extendPacket0 0x1ccc0000⟩,
      ⟨0, 2, extendPacket0 0x7b71871⟩,
      ⟨0, 3, extendPacket0 0x18190a14⟩,
      ⟨1, 2, extendPacket0 0x64c1835⟩,
      ⟨1, 3, extendPacket0 0x311⟩,
      ⟨1, 4, extendPacket0 0x3611104⟩,
      ⟨2, 3, extendPacket0 0x34⟩,
      ⟨2, 4, extendPacket0 0x301d4⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x400033, extendPacket0 0x180005, extendPacket0 0x18600066⟩,
      ⟨extendPacket0 0x17003b, extendPacket0 0x1d0007, extendPacket0 0x3480066⟩,
      ⟨extendPacket0 0x600033, extendPacket0 0x100005, extendPacket0 0x9240000⟩,
      ⟨extendPacket0 0x4c0033, extendPacket0 0x130005, extendPacket0 0x120c0000⟩], [
      ⟨0, 1, extendPacket0 0x170c1802⟩,
      ⟨0, 2, extendPacket0 0x64c1a80⟩,
      ⟨0, 3, extendPacket0 0x116c0000⟩,
      ⟨0, 4, extendPacket0 0x21450000⟩,
      ⟨1, 2, extendPacket0 0x64c0a64⟩,
      ⟨1, 3, extendPacket0 0xa0c0000⟩,
      ⟨1, 4, extendPacket0 0x21450000⟩,
      ⟨2, 3, extendPacket0 0x1cc0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xc0048, extendPacket0 0xb0006, extendPacket0 0x4b04224⟩,
      ⟨extendPacket0 0x1b0067, extendPacket0 0x16000d, extendPacket0 0x4834224⟩,
      ⟨extendPacket0 0x5f0048, extendPacket0 0x70006, extendPacket0 0x330000⟩], [
      ⟨0, 1, extendPacket0 0x1e02208⟩,
      ⟨0, 2, extendPacket0 0x370034⟩,
      ⟨0, 3, extendPacket0 0x346280⟩,
      ⟨0, 4, extendPacket0 0x5010000⟩,
      ⟨1, 2, extendPacket0 0x1cc0034⟩,
      ⟨1, 3, extendPacket0 0x2816001⟩,
      ⟨1, 4, extendPacket0 0x1e00000⟩,
      ⟨2, 3, extendPacket0 0x7800034⟩,
      ⟨2, 4, extendPacket0 0x30000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 993 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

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

end Levine.ChartWalshPrice.SignedPivot3_993
