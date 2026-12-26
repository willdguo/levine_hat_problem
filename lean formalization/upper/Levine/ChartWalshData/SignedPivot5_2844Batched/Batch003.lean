import Levine.ChartWalshData.SignedPivot5_2844Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2844 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2844 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2844

namespace Levine.ChartWalshPrice.SignedPivot5_2844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2844 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2844

namespace Levine.ChartWalshPrice.SignedPivot5_2844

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

end Levine.ChartWalshPrice.SignedPivot5_2844

namespace Levine.ChartWalshPrice.SignedPivot5_2844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x85], 8, ![
    ⟨extendPacket1 0x122, extendPacket1 0x3202⟩,
    ⟨extendPacket1 0x1d1, extendPacket1 0x201⟩,
    ⟨extendPacket1 0x148, extendPacket1 0x2a80⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x24⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x30⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x5440⟩,
    ⟨extendPacket1 0xb4, extendPacket1 0x7a08⟩,
    ⟨extendPacket1 0x140, extendPacket1 0x5500⟩], [
    ⟨8, [
      ⟨extendPacket1 0x148, extendPacket1 0x4, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0xd, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0xc3, extendPacket1 0x13, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x29, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x15a, extendPacket1 0x35, extendPacket1 0x4092⟩,
      ⟨extendPacket1 0x8b, extendPacket1 0x37, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x56, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0x3d, extendPacket1 0x5e, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x132, extendPacket1 0x19, extendPacket1 0x1212⟩], [
      ⟨0, 1, extendPacket1 0x31c0⟩,
      ⟨0, 2, extendPacket1 0x3bc3⟩,
      ⟨0, 3, extendPacket1 0x20be⟩,
      ⟨0, 4, extendPacket1 0x13c1⟩,
      ⟨0, 5, extendPacket1 0x7203⟩,
      ⟨0, 6, extendPacket1 0x13c1⟩,
      ⟨1, 2, extendPacket1 0x2201⟩,
      ⟨1, 3, extendPacket1 0x2bf⟩,
      ⟨1, 5, extendPacket1 0x5289⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x28b⟩,
      ⟨2, 5, extendPacket1 0x28b⟩,
      ⟨3, 4, extendPacket1 0x34⟩,
      ⟨3, 6, extendPacket1 0x34⟩,
      ⟨5, 6, extendPacket1 0x5002⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x112, extendPacket1 0x11, extendPacket1 0x3030⟩,
      ⟨extendPacket1 0x89, extendPacket1 0x1e, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x21, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x48, extendPacket1 0x24, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x31, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x32, extendPacket1 0x39, extendPacket1 0x606⟩,
      ⟨extendPacket1 0xa9, extendPacket1 0x16, extendPacket1 0x891⟩], [
      ⟨0, 2, extendPacket1 0x2201⟩,
      ⟨0, 3, extendPacket1 0x337f⟩,
      ⟨0, 4, extendPacket1 0x2235⟩,
      ⟨0, 5, extendPacket1 0x5289⟩,
      ⟨1, 2, extendPacket1 0x208a⟩,
      ⟨1, 3, extendPacket1 0x2bf⟩,
      ⟨1, 4, extendPacket1 0x34⟩,
      ⟨2, 3, extendPacket1 0xa37⟩,
      ⟨2, 4, extendPacket1 0x2bf⟩,
      ⟨2, 5, extendPacket1 0x5289⟩,
      ⟨3, 5, extendPacket1 0x143e⟩,
      ⟨4, 5, extendPacket1 0x140a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2844

namespace Levine.ChartWalshPrice.SignedPivot5_2844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2844 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2844 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2844

namespace Levine.ChartWalshPrice.SignedPivot5_2844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2844 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2844
