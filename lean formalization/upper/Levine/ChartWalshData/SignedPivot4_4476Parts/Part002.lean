import Levine.ChartWalshData.SignedPivot4_4476Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476


namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4476 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476


namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4476 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x110011, 0x2200ae], 6, ![
    ⟨extendPacket0 0x840082, extendPacket0 0x60187e06⟩,
    ⟨extendPacket0 0x80084, extendPacket0 0x7f806018⟩,
    ⟨extendPacket0 0xd100d9, extendPacket0 0x4b013481⟩,
    ⟨extendPacket0 0x620028, extendPacket0 0x61067ec0⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x6200620⟩,
    ⟨extendPacket0 0xc000e0, extendPacket0 0x1e401f00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd10084, extendPacket0 0x40002, extendPacket0 0x4b006018⟩,
      ⟨extendPacket0 0xd90028, extendPacket0 0x60008, extendPacket0 0x34802a80⟩,
      ⟨extendPacket0 0x22004c, extendPacket0 0x18002a, extendPacket0 0x6060198⟩,
      ⟨extendPacket0 0x2a0017, extendPacket0 0x1a002f, extendPacket0 0x18064b00⟩,
      ⟨extendPacket0 0x110084, extendPacket0 0x240002, extendPacket0 0x41410000⟩,
      ⟨extendPacket0 0x190084, extendPacket0 0x260002, extendPacket0 0x20c10000⟩], [
      ⟨0, 1, extendPacket0 0xa20⟩,
      ⟨0, 2, extendPacket0 0x2f08⟩,
      ⟨0, 3, extendPacket0 0x6001⟩,
      ⟨0, 5, extendPacket0 0x60014f09⟩,
      ⟨1, 2, extendPacket0 0x180160c0⟩,
      ⟨1, 3, extendPacket0 0x1e060018⟩,
      ⟨1, 4, extendPacket0 0x1e000000⟩,
      ⟨1, 5, extendPacket0 0x2e10018⟩,
      ⟨2, 5, extendPacket0 0x78205a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80006, extendPacket0 0x20003, extendPacket0 0x1980140a⟩,
      ⟨extendPacket0 0x15001b, extendPacket0 0x150015, extendPacket0 0x9090483⟩,
      ⟨extendPacket0 0x1d001d, extendPacket0 0x170016, extendPacket0 0x10891089⟩], [
      ⟨0, 1, extendPacket0 0x588a204b⟩,
      ⟨0, 2, extendPacket0 0x618232ab⟩,
      ⟨0, 4, extendPacket0 0x204b⟩,
      ⟨1, 2, extendPacket0 0x798325e9⟩,
      ⟨1, 4, extendPacket0 0x1982204b⟩,
      ⟨2, 4, extendPacket0 0x1742⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476


namespace Levine.ChartWalshPrice.SignedPivot4_4476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4476 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4476 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4476
