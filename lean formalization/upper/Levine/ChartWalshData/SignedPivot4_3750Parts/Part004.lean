import Levine.ChartWalshData.SignedPivot4_3750Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3750 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3750 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3750 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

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

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x770091], 7, ![
    ⟨extendPacket1 0x110022, extendPacket1 0x55416602⟩,
    ⟨extendPacket1 0x2200f4, extendPacket1 0x66027708⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0x800011, extendPacket1 0xa045541⟩,
    ⟨extendPacket1 0x500040, extendPacket1 0x5100504⟩,
    ⟨extendPacket1 0x600060, extendPacket1 0x5600560⟩,
    ⟨extendPacket1 0xf40090, extendPacket1 0x77080a10⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110008, extendPacket1 0x10004, extendPacket1 0x14410780⟩,
      ⟨extendPacket1 0x80013, extendPacket1 0x40039, extendPacket1 0x66000303⟩,
      ⟨extendPacket1 0xf1001b, extendPacket1 0x29003d, extendPacket1 0x12210483⟩,
      ⟨extendPacket1 0x120008, extendPacket1 0x320004, extendPacket1 0x60600000⟩], [
      ⟨0, 1, extendPacket1 0x43bc0000⟩,
      ⟨0, 2, extendPacket1 0x4430029a⟩,
      ⟨0, 3, extendPacket1 0x145301cc⟩,
      ⟨0, 5, extendPacket1 0x50630654⟩,
      ⟨1, 2, extendPacket1 0x2b390000⟩,
      ⟨1, 3, extendPacket1 0xeb10502⟩,
      ⟨1, 4, extendPacket1 0x60010502⟩,
      ⟨1, 5, extendPacket1 0x22650000⟩,
      ⟨2, 3, extendPacket1 0x2fb⟩,
      ⟨2, 4, extendPacket1 0x29a⟩,
      ⟨2, 5, extendPacket1 0x1cc⟩,
      ⟨3, 5, extendPacket1 0x610000⟩,
      ⟨4, 5, extendPacket1 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x190002, extendPacket1 0x50031, extendPacket1 0x2a800066⟩,
      ⟨extendPacket1 0x2a00f6, extendPacket1 0x60033, extendPacket1 0x19800066⟩,
      ⟨extendPacket1 0xf90002, extendPacket1 0x2d0031, extendPacket1 0x21210000⟩,
      ⟨extendPacket1 0x30002, extendPacket1 0x330031, extendPacket1 0x12210000⟩], [
      ⟨0, 1, extendPacket1 0x1b90502⟩,
      ⟨0, 2, extendPacket1 0x1cd70000⟩,
      ⟨0, 3, extendPacket1 0x5630000⟩,
      ⟨0, 4, extendPacket1 0x50630798⟩,
      ⟨0, 5, extendPacket1 0x55000000⟩,
      ⟨1, 2, extendPacket1 0xeb10000⟩,
      ⟨1, 3, extendPacket1 0x24310000⟩,
      ⟨1, 4, extendPacket1 0x42050635⟩,
      ⟨1, 5, extendPacket1 0x66340061⟩,
      ⟨2, 5, extendPacket1 0x610000⟩,
      ⟨3, 5, extendPacket1 0x610000⟩,
      ⟨4, 5, extendPacket1 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x22000a, extendPacket1 0x20035, extendPacket1 0x66000066⟩,
      ⟨extendPacket1 0xf200fe, extendPacket1 0x1a0037, extendPacket1 0x60060066⟩,
      ⟨extendPacket1 0xfa000a, extendPacket1 0x1e0035, extendPacket1 0x6060000⟩], [
      ⟨0, 1, extendPacket1 0x502⟩,
      ⟨0, 3, extendPacket1 0x41320000⟩,
      ⟨0, 4, extendPacket1 0x798⟩,
      ⟨1, 2, extendPacket1 0x5020000⟩,
      ⟨1, 3, extendPacket1 0x24310000⟩,
      ⟨1, 4, extendPacket1 0x678d0635⟩,
      ⟨1, 5, extendPacket1 0x61⟩,
      ⟨2, 3, extendPacket1 0x3370000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750
