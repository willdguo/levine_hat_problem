import Levine.ChartWalshData.SignedPivot4_1174Batched.Batch005

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x73], 7, ![
    ⟨extendPacket5 0x71, extendPacket5 0x5301⟩,
    ⟨extendPacket5 0xe4, extendPacket5 0x7708⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x92, extendPacket5 0x6f42⟩,
    ⟨extendPacket5 0x50, extendPacket5 0x604⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x650⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x920⟩], [
    ⟨16, [
      ⟨extendPacket5 0x95, extendPacket5 0x3, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0xe3, extendPacket5 0x9, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x7, extendPacket5 0xb, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x1a, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x1723⟩,
      ⟨0, 2, extendPacket5 0xc3c⟩,
      ⟨0, 3, extendPacket5 0x535⟩,
      ⟨0, 4, extendPacket5 0x1122⟩,
      ⟨1, 3, extendPacket5 0x25bf⟩,
      ⟨1, 4, extendPacket5 0x601⟩,
      ⟨2, 4, extendPacket5 0x909⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x9a, extendPacket5 0xc, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0xeb, extendPacket5 0xd, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x1e, extendPacket5 0x6180⟩], [
      ⟨0, 1, extendPacket5 0x7123⟩,
      ⟨0, 3, extendPacket5 0x52⟩,
      ⟨0, 4, extendPacket5 0x4120⟩,
      ⟨1, 2, extendPacket5 0x8a2⟩,
      ⟨1, 3, extendPacket5 0x8a2⟩,
      ⟨1, 4, extendPacket5 0x2121⟩,
      ⟨2, 4, extendPacket5 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xe4, extendPacket5 0x2, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x11, extendPacket5 0x5500⟩], [
      ⟨0, 1, extendPacket5 0x5336⟩,
      ⟨0, 4, extendPacket5 0x57a8⟩,
      ⟨1, 4, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x15, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x2414⟩,
      ⟨0, 2, extendPacket5 0x8a2⟩,
      ⟨0, 4, extendPacket5 0x7aa⟩,
      ⟨1, 4, extendPacket5 0x2121⟩,
      ⟨2, 4, extendPacket5 0x8a2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 1174 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1174 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 1174 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174

namespace Levine.ChartWalshPrice.SignedPivot4_1174

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 8 1 [0x3c0054], 3, ![
    ⟨extendPacket6 0x10001, extendPacket6 0x55555555⟩,
    ⟨extendPacket6 0x20008, extendPacket6 0x66667f80⟩,
    ⟨extendPacket6 0xc0014, extendPacket6 0x7f8787c⟩], [
    ⟨16, [
      ⟨extendPacket6 0xd0008, extendPacket6 0x50002, extendPacket6 0x50055500⟩,
      ⟨extendPacket6 0xe0014, extendPacket6 0x60004, extendPacket6 0x60067800⟩,
      ⟨extendPacket6 0xf0015, extendPacket6 0x70005, extendPacket6 0x30032d00⟩], [
      ⟨0, 1, extendPacket6 0x71e76526⟩,
      ⟨0, 2, extendPacket6 0x8664982⟩,
      ⟨1, 2, extendPacket6 0x19441405⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2001c, extendPacket6 0x20006, extendPacket6 0x66002a8⟩,
      ⟨extendPacket6 0xc001d, extendPacket6 0x40007, extendPacket6 0x66002a8⟩], [
      ⟨0, 1, extendPacket6 0x8f01aa6⟩,
      ⟨0, 2, extendPacket6 0x8661e2a⟩,
      ⟨1, 2, extendPacket6 0xe351405⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x10001, extendPacket6 0x10001, extendPacket6 0x11110055⟩,
      ⟨extendPacket6 0x30009, extendPacket6 0x30003, extendPacket6 0x11110055⟩], [
      ⟨0, 1, extendPacket6 0x18793051⟩,
      ⟨0, 2, extendPacket6 0x8663602⟩,
      ⟨1, 2, extendPacket6 0x19441405⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1174
