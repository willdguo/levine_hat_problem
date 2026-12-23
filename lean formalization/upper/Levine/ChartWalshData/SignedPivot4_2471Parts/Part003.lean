import Levine.ChartWalshData.SignedPivot4_2471Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2471 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2471 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2471 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2471 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf300f300d400f300e6002200f30032, 0x1d001d00b900ac003a00d400d500d4], 6, ![
    ⟨extendPacket0 0x11001100e2001100d90091001100b1, extendPacket0 0x554155414822554104c1786155417825⟩,
    ⟨extendPacket0 0x3400340051003400e200c800c800c8, extendPacket0 0x78287828566178284822518051805180⟩,
    ⟨extendPacket0 0xe200e200e000e20068009000e200e2, extendPacket0 0x482248222e4448227ce42d3448224822⟩,
    ⟨extendPacket0 0xf800f8003400f0003400e200340034, extendPacket0 0x51d051d078282e507828482278287828⟩,
    ⟨extendPacket0 0xa000a0007000a000b00084009000b0, extendPacket0 0x2d642d6403702d642d7055582d342d70⟩,
    ⟨extendPacket0 0xc000c000c800c800c000c000c000c0, extendPacket0 0x2e002e00518051802e002e002e002e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11001100340011003400900011002a, extendPacket0 0x10001000800010008000400010006, extendPacket0 0x550055005028414150282424550008a2⟩,
      ⟨extendPacket0 0x3400340070003400010001002a0034, extendPacket0 0x20002001000020015000500060008, extendPacket0 0x50285028033028284114050511222828⟩,
      ⟨extendPacket0 0x25002500920025003a0073003b001e, extendPacket0 0x3000300110003001600090007000e, extendPacket0 0x90909094b000909112230034422208a⟩,
      ⟨extendPacket0 0x1a001a00210012000e002a0011002a, extendPacket0 0xc000c0012000c001e000a00010006, extendPacket0 0x8a208a211116060001e112200000000⟩,
      ⟨extendPacket0 0xb000b00150011003400900011002a, extendPacket0 0xd000d001a00010008000400010006, extendPacket0 0x4830483090900000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4b7b4b7b0a20415b40301122110c7800⟩,
      ⟨0, 2, extendPacket0 0x62b062b000010dc003e34a716a27800⟩,
      ⟨0, 3, extendPacket0 0x10891089488548c0000032ab00001a92⟩,
      ⟨0, 4, extendPacket0 0x412000000110000000000000⟩,
      ⟨1, 2, extendPacket0 0xa200a2000007030503c112241205039⟩,
      ⟨1, 3, extendPacket0 0x1a421a4210892067400e112200001089⟩,
      ⟨1, 4, extendPacket0 0x10b2000001100000062b0000⟩,
      ⟨2, 3, extendPacket0 0x100c00000000003b⟩,
      ⟨2, 4, extendPacket0 0x5002000000000000⟩,
      ⟨3, 4, extendPacket0 0x62b062b01ab0000003e000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2e002e00020003003b002b0025009b, extendPacket0 0xe000e0005000d0003000f00090007, extendPacket0 0x208a208a0606030304830c2124090186⟩,
      ⟨extendPacket0 0x3f003f00360037000f0015001e0001, extendPacket0 0xf000f000d000f000b0011000e0011, extendPacket0 0x208a208a0606030304830c21208a1144⟩,
      ⟨extendPacket0 0x2e002e00020003003b002b000f009a, extendPacket0 0xe000e0005000d0003000f000f0016, extendPacket0 0x48310c2⟩], [
      ⟨0, 1, extendPacket0 0x326e326e18bc417500000a07408b108c⟩,
      ⟨0, 2, extendPacket0 0x2e002e0000502c00000a69470b003e⟩,
      ⟨0, 3, extendPacket0 0x168c168c10b2000006c51aa9220c0000⟩,
      ⟨0, 4, extendPacket0 0xa070000006e⟩,
      ⟨1, 2, extendPacket0 0x50021059062b41201119⟩,
      ⟨1, 3, extendPacket0 0x106210620e70024510321105220c0000⟩,
      ⟨1, 4, extendPacket0 0x40650000062b01c0⟩,
      ⟨2, 3, extendPacket0 0x55000000000780220c0000⟩,
      ⟨2, 4, extendPacket0 0x500206620000006b⟩,
      ⟨3, 4, extendPacket0 0x62b062b000000001067000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471
