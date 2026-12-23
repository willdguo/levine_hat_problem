import Levine.ChartWalshData.SignedPivot5_1541Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1541 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1541


namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1541 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1730065, 0x14400da], 7, ![
    ⟨extendPacket0 0x1510039, extendPacket0 0x44612a81⟩,
    ⟨extendPacket0 0x1c8017a, extendPacket0 0x6c800882⟩,
    ⟨extendPacket0 0x120018, extendPacket0 0x66627f84⟩,
    ⟨extendPacket0 0xb00124, extendPacket0 0x2646808⟩,
    ⟨extendPacket0 0x1240068, extendPacket0 0x68087ec0⟩,
    ⟨extendPacket0 0x800188, extendPacket0 0x2306d90⟩,
    ⟨extendPacket0 0x1c00100, extendPacket0 0x13001020⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1c80039, extendPacket0 0x20001, extendPacket0 0x4c802a80⟩,
      ⟨extendPacket0 0x12011d, extendPacket0 0x40009, extendPacket0 0x66004209⟩,
      ⟨extendPacket0 0x29005e, extendPacket0 0xb000a, extendPacket0 0x285208a⟩,
      ⟨extendPacket0 0xa20067, extendPacket0 0xc000b, extendPacket0 0x60064803⟩,
      ⟨extendPacket0 0x670039, extendPacket0 0x150001, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x8bf22cf⟩,
      ⟨0, 2, extendPacket0 0x408b0000⟩,
      ⟨0, 3, extendPacket0 0x439d2218⟩,
      ⟨0, 4, extendPacket0 0x370000⟩,
      ⟨1, 2, extendPacket0 0xf1d4219⟩,
      ⟨1, 3, extendPacket0 0x20bd0888⟩,
      ⟨1, 4, extendPacket0 0x48030000⟩,
      ⟨2, 3, extendPacket0 0x3160000⟩,
      ⟨2, 4, extendPacket0 0x370000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1af0105, extendPacket0 0x17000d, extendPacket0 0x4832805⟩,
      ⟨extendPacket0 0x10d0068, extendPacket0 0x1b0010, extendPacket0 0x408c2a80⟩,
      ⟨extendPacket0 0x1860049, extendPacket0 0x1c0015, extendPacket0 0xc0c0285⟩,
      ⟨extendPacket0 0xb0105, extendPacket0 0x27000d, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0xc3c0000⟩,
      ⟨0, 2, extendPacket0 0x40bc2fd0⟩,
      ⟨0, 3, extendPacket0 0x40bc28d5⟩,
      ⟨0, 4, extendPacket0 0x443f2c81⟩,
      ⟨0, 5, extendPacket0 0x444f0386⟩,
      ⟨1, 2, extendPacket0 0x8880000⟩,
      ⟨1, 3, extendPacket0 0x8bf0000⟩,
      ⟨1, 4, extendPacket0 0xc0b0000⟩,
      ⟨1, 5, extendPacket0 0xc0b0000⟩,
      ⟨2, 3, extendPacket0 0x4b400d7⟩,
      ⟨2, 4, extendPacket0 0x8bf0114⟩,
      ⟨2, 5, extendPacket0 0x470000⟩,
      ⟨4, 5, extendPacket0 0x386⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4e0021, extendPacket0 0x1e0005, extendPacket0 0x208a5005⟩,
      ⟨extendPacket0 0x19000f, extendPacket0 0x23001b, extendPacket0 0x8913003⟩,
      ⟨extendPacket0 0x1c3002e, extendPacket0 0x25001e, extendPacket0 0x336006⟩,
      ⟨extendPacket0 0x1a40021, extendPacket0 0x300005, extendPacket0 0x28280000⟩], [
      ⟨0, 1, extendPacket0 0x2c8100d7⟩,
      ⟨0, 2, extendPacket0 0x271f2d95⟩,
      ⟨0, 3, extendPacket0 0x4803⟩,
      ⟨0, 4, extendPacket0 0x483⟩,
      ⟨0, 5, extendPacket0 0x7a20386⟩,
      ⟨1, 2, extendPacket0 0x2cb650ef⟩,
      ⟨1, 3, extendPacket0 0x2c810000⟩,
      ⟨1, 4, extendPacket0 0x8880000⟩,
      ⟨1, 5, extendPacket0 0x2cb60000⟩,
      ⟨2, 3, extendPacket0 0x4835867⟩,
      ⟨2, 4, extendPacket0 0x8bf512c⟩,
      ⟨2, 5, extendPacket0 0x370000⟩,
      ⟨3, 4, extendPacket0 0x8880000⟩,
      ⟨4, 5, extendPacket0 0x8880386⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x220018, extendPacket0 0x2c0004, extendPacket0 0x24241e00⟩,
      ⟨extendPacket0 0x450046, extendPacket0 0x39000e, extendPacket0 0x24241e00⟩], [
      ⟨0, 1, extendPacket0 0x6c0a2218⟩,
      ⟨0, 3, extendPacket0 0x4b40292⟩,
      ⟨0, 4, extendPacket0 0x4c800000⟩,
      ⟨1, 2, extendPacket0 0x24091430⟩,
      ⟨1, 3, extendPacket0 0x28d5⟩,
      ⟨1, 4, extendPacket0 0x60010000⟩,
      ⟨2, 3, extendPacket0 0x4b41430⟩,
      ⟨3, 4, extendPacket0 0x370000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1541


namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1541 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1541 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1541


namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1541 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1541
