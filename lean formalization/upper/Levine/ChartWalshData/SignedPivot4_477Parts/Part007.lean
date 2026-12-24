import Levine.ChartWalshData.SignedPivot4_477Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 477 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 477 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 477 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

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

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x61006100560061, 0x580058006b0056], 6, ![
    ⟨extendPacket1 0x72007200510012, extendPacket1 0x6702670254016662⟩,
    ⟨extendPacket1 0x6c006c009a0088, extendPacket1 0x698069821e24780⟩,
    ⟨extendPacket1 0x98009800700070, extendPacket1 0x4784478401640164⟩,
    ⟨extendPacket1 0x51005100a80051, extendPacket1 0x5401540147b05401⟩,
    ⟨extendPacket1 0xe800e8004c00e4, extendPacket1 0x46e046e006a84118⟩,
    ⟨extendPacket1 0x80008000800080, extendPacket1 0x3800380038003800⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e001e004c0012, extendPacket1 0x3000300100001, extendPacket1 0x410a410a02a82442⟩,
      ⟨extendPacket1 0xf400f4001d0021, extendPacket1 0x600060011000c, extendPacket1 0x4114411452801441⟩,
      ⟨extendPacket1 0x840084000e0033, extendPacket1 0x120012001e000d, extendPacket1 0x780078410a3003⟩,
      ⟨extendPacket1 0x20002001a0012, extendPacket1 0x15001500220001, extendPacket1 0x66006611220000⟩], [
      ⟨0, 1, extendPacket1 0x22e022e70882d0d⟩,
      ⟨0, 2, extendPacket1 0x430f430f44082d4b⟩,
      ⟨0, 3, extendPacket1 0x462e32c7⟩,
      ⟨0, 4, extendPacket1 0x16601661c260000⟩,
      ⟨0, 5, extendPacket1 0x341a0000⟩,
      ⟨1, 2, extendPacket1 0x236023601b20000⟩,
      ⟨1, 3, extendPacket1 0x30e1e00⟩,
      ⟨1, 4, extendPacket1 0x780078025e0000⟩,
      ⟨1, 5, extendPacket1 0x1163003⟩,
      ⟨2, 3, extendPacket1 0x4830000⟩,
      ⟨2, 4, extendPacket1 0x166016600780000⟩,
      ⟨3, 4, extendPacket1 0x50f0000⟩,
      ⟨3, 5, extendPacket1 0x4270000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6c006c00210088, extendPacket1 0x2000200050002, extendPacket1 0x618061814410780⟩,
      ⟨extendPacket1 0x3d003d0032006c, extendPacket1 0xa000a000a0012, extendPacket1 0x5280528024420618⟩,
      ⟨extendPacket1 0x1c001c0013001c, extendPacket1 0x160016000f0016, extendPacket1 0x198019830030198⟩,
      ⟨extendPacket1 0x21002100210088, extendPacket1 0x1c001c00050002, extendPacket1 0x5500550000000000⟩], [
      ⟨0, 1, extendPacket1 0x41214121307b4121⟩,
      ⟨0, 2, extendPacket1 0x4209420900000000⟩,
      ⟨0, 3, extendPacket1 0x328032818010000⟩,
      ⟨0, 4, extendPacket1 0x4209420944364584⟩,
      ⟨1, 2, extendPacket1 0x29a029a287a01aa⟩,
      ⟨1, 3, extendPacket1 0x1c821c8206010000⟩,
      ⟨1, 4, extendPacket1 0x29a029a03304385⟩,
      ⟨2, 3, extendPacket1 0x1c821c8204610000⟩,
      ⟨2, 4, extendPacket1 0x18⟩,
      ⟨3, 4, extendPacket1 0x1c821c8245200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x230023003c003d, extendPacket1 0x900090014001a, extendPacket1 0x303030304c81089⟩,
      ⟨extendPacket1 0x3f003f002f002f, extendPacket1 0x1f001f001b001b, extendPacket1 0x1089108904c8004b⟩,
      ⟨extendPacket1 0x180018003c001a, extendPacket1 0x24002400140023, extendPacket1 0x19801980000010c2⟩,
      ⟨extendPacket1 0x60006003c003d, extendPacket1 0x2700270014001a, extendPacket1 0xa0a0a0a00000000⟩], [
      ⟨0, 1, extendPacket1 0x4626462600dc018c⟩,
      ⟨0, 2, extendPacket1 0x7ab07ab00000000⟩,
      ⟨0, 3, extendPacket1 0x2b2a2b2a000032c7⟩,
      ⟨0, 4, extendPacket1 0x440807cb⟩,
      ⟨0, 5, extendPacket1 0x1f061f0600000647⟩,
      ⟨1, 2, extendPacket1 0x780000⟩,
      ⟨1, 3, extendPacket1 0x42f042f04c50282⟩,
      ⟨1, 4, extendPacket1 0x408b408b00780282⟩,
      ⟨1, 5, extendPacket1 0x18ad18ad00000282⟩,
      ⟨2, 3, extendPacket1 0x483048304830000⟩,
      ⟨2, 4, extendPacket1 0x780000⟩,
      ⟨3, 4, extendPacket1 0x1801180144081c82⟩,
      ⟨3, 5, extendPacket1 0x342c342c00003480⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6a006a003b000e, extendPacket1 0x25002500270017, extendPacket1 0x180618064c800186⟩,
      ⟨extendPacket1 0x3b003b00280008, extendPacket1 0x2d002d00280022, extendPacket1 0x48304834c801980⟩,
      ⟨extendPacket1 0x250025003b006a, extendPacket1 0x2e002e00270027, extendPacket1 0x505050500001806⟩,
      ⟨extendPacket1 0x1a001a003b000e, extendPacket1 0x31003100270017, extendPacket1 0x1980198000000000⟩], [
      ⟨0, 1, extendPacket1 0x708840ad⟩,
      ⟨0, 2, extendPacket1 0x384038458100000⟩,
      ⟨0, 3, extendPacket1 0x7070707582e0000⟩,
      ⟨0, 4, extendPacket1 0x3840384443643a3⟩,
      ⟨0, 5, extendPacket1 0x28021827⟩,
      ⟨1, 2, extendPacket1 0x3840384000001aa⟩,
      ⟨1, 3, extendPacket1 0x601060106a50000⟩,
      ⟨1, 4, extendPacket1 0x282028203304385⟩,
      ⟨1, 5, extendPacket1 0x1801018c⟩,
      ⟨2, 3, extendPacket1 0xac00ac04830000⟩,
      ⟨2, 4, extendPacket1 0x26⟩,
      ⟨2, 5, extendPacket1 0x1801180118011827⟩,
      ⟨3, 4, extendPacket1 0x45200000⟩,
      ⟨3, 5, extendPacket1 0x18010000⟩,
      ⟨4, 5, extendPacket1 0x1801180100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 477 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 477 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 477 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477
