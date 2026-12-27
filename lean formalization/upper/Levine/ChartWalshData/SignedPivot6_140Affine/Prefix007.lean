import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix006

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 140 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 10 1 [0x710071, 0xb60162], 3, ![
    ⟨extendPacket0 0x60004, extendPacket0 0x1e1e7878⟩,
    ⟨extendPacket0 0x1ee0008, extendPacket0 0x66ee7f80⟩,
    ⟨extendPacket0 0x1710011, extendPacket0 0x53015551⟩], [
    ⟨16, [
      ⟨extendPacket0 0x60008, extendPacket0 0x10002, extendPacket0 0x14146600⟩,
      ⟨extendPacket0 0x1ee0015, extendPacket0 0x20005, extendPacket0 0x44442409⟩,
      ⟨extendPacket0 0x1e8001d, extendPacket0 0x30007, extendPacket0 0x50504209⟩], [
      ⟨0, 1, extendPacket0 0x655220c⟩,
      ⟨0, 2, extendPacket0 0x46e06486⟩,
      ⟨1, 2, extendPacket0 0x1e000601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 6 140 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 140 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 6 140 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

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

end Levine.ChartWalshPrice.SignedPivot6_140
