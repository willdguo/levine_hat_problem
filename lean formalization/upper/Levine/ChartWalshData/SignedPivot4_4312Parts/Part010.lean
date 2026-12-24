import Levine.ChartWalshData.SignedPivot4_4312Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 4312 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x44], 7, ![
    ⟨extendPacket8 0x31, extendPacket8 0x5401⟩,
    ⟨extendPacket8 0x92, extendPacket8 0x4412⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x14⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x140⟩,
    ⟨extendPacket8 0xf4, extendPacket8 0x5f08⟩,
    ⟨extendPacket8 0xa0, extendPacket8 0x2320⟩], [
    ⟨16, [
      ⟨extendPacket8 0x18, extendPacket8 0xc, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x11, extendPacket8 0x11, extendPacket8 0x4141⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x19, extendPacket8 0x550⟩,
      ⟨extendPacket8 0x9, extendPacket8 0x1d, extendPacket8 0x285⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x47, extendPacket8 0xc12⟩,
      ⟨extendPacket8 0x2a, extendPacket8 0x4e, extendPacket8 0x1806⟩], [
      ⟨0, 1, extendPacket8 0x16⟩,
      ⟨0, 2, extendPacket8 0x4aab⟩,
      ⟨0, 3, extendPacket8 0x409d⟩,
      ⟨0, 4, extendPacket8 0x4400⟩,
      ⟨0, 6, extendPacket8 0x1402⟩,
      ⟨1, 2, extendPacket8 0x1414⟩,
      ⟨1, 3, extendPacket8 0x16⟩,
      ⟨2, 3, extendPacket8 0xc03⟩,
      ⟨2, 4, extendPacket8 0x2a8⟩,
      ⟨3, 4, extendPacket8 0x1fe⟩,
      ⟨3, 6, extendPacket8 0x16⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x8, extendPacket8 0x4, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x21, extendPacket8 0x9, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x29, extendPacket8 0xd, extendPacket8 0x285⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x43, extendPacket8 0x1212⟩,
      ⟨extendPacket8 0x22, extendPacket8 0x4a, extendPacket8 0x606⟩], [
      ⟨0, 1, extendPacket8 0x16⟩,
      ⟨0, 2, extendPacket8 0x5489⟩,
      ⟨0, 3, extendPacket8 0x4416⟩,
      ⟨0, 6, extendPacket8 0x1402⟩,
      ⟨1, 2, extendPacket8 0x1414⟩,
      ⟨1, 3, extendPacket8 0x16⟩,
      ⟨2, 3, extendPacket8 0x49d⟩,
      ⟨3, 6, extendPacket8 0x16⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x28, extendPacket8 0x14, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x4b, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x4f, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x52, extendPacket8 0x2222⟩], [
      ⟨0, 1, extendPacket8 0x5002⟩,
      ⟨0, 2, extendPacket8 0x31c1⟩,
      ⟨0, 3, extendPacket8 0x5002⟩,
      ⟨0, 4, extendPacket8 0x5002⟩,
      ⟨0, 6, extendPacket8 0x51ea⟩,
      ⟨1, 2, extendPacket8 0x2a8⟩,
      ⟨1, 3, extendPacket8 0x48b⟩,
      ⟨1, 4, extendPacket8 0x48b⟩,
      ⟨2, 3, extendPacket8 0x25c3⟩,
      ⟨2, 4, extendPacket8 0x2683⟩,
      ⟨2, 6, extendPacket8 0x2a8⟩,
      ⟨3, 6, extendPacket8 0x1e8⟩,
      ⟨4, 6, extendPacket8 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x19, extendPacket8 0x15, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x23, extendPacket8 0x53, extendPacket8 0x2211⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0x56, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0x2b, extendPacket8 0x57, extendPacket8 0x33⟩], [
      ⟨0, 1, extendPacket8 0x1402⟩,
      ⟨0, 2, extendPacket8 0xdeb⟩,
      ⟨0, 6, extendPacket8 0x1e8⟩,
      ⟨1, 2, extendPacket8 0x3e94⟩,
      ⟨2, 6, extendPacket8 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xc5, extendPacket8 0x21, extendPacket8 0x909⟩,
      ⟨extendPacket8 0xe5, extendPacket8 0x31, extendPacket8 0xa41⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x5e, extendPacket8 0x1e0⟩,
      ⟨extendPacket8 0x5c, extendPacket8 0x64, extendPacket8 0x2a8⟩], [
      ⟨0, 2, extendPacket8 0x340⟩,
      ⟨0, 4, extendPacket8 0x563⟩,
      ⟨0, 5, extendPacket8 0x1e8⟩,
      ⟨1, 2, extendPacket8 0x1e8⟩,
      ⟨1, 4, extendPacket8 0x1e8⟩,
      ⟨1, 6, extendPacket8 0x1e8⟩,
      ⟨2, 3, extendPacket8 0x1e8⟩,
      ⟨2, 4, extendPacket8 0xdeb⟩,
      ⟨2, 5, extendPacket8 0x1e8⟩,
      ⟨2, 6, extendPacket8 0x340⟩,
      ⟨3, 4, extendPacket8 0x1e8⟩,
      ⟨3, 6, extendPacket8 0x1e8⟩,
      ⟨4, 5, extendPacket8 0x340⟩,
      ⟨4, 6, extendPacket8 0x1e8⟩,
      ⟨5, 6, extendPacket8 0x1e8⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xec, extendPacket8 0x2c, extendPacket8 0x2094⟩,
      ⟨extendPacket8 0x9a, extendPacket8 0x6, extendPacket8 0x3300⟩,
      ⟨extendPacket8 0xab, extendPacket8 0x7, extendPacket8 0x4c80⟩,
      ⟨extendPacket8 0x83, extendPacket8 0x13, extendPacket8 0x1111⟩,
      ⟨extendPacket8 0xba, extendPacket8 0x16, extendPacket8 0x2d0⟩,
      ⟨extendPacket8 0x8b, extendPacket8 0x17, extendPacket8 0x891⟩,
      ⟨extendPacket8 0xa2, extendPacket8 0x1a, extendPacket8 0x4444⟩], [
      ⟨0, 2, extendPacket8 0x5561⟩,
      ⟨0, 3, extendPacket8 0x4400⟩,
      ⟨0, 4, extendPacket8 0x5002⟩,
      ⟨1, 2, extendPacket8 0x20a0⟩,
      ⟨1, 3, extendPacket8 0x49d⟩,
      ⟨2, 3, extendPacket8 0x25d5⟩,
      ⟨2, 4, extendPacket8 0xf43⟩,
      ⟨2, 5, extendPacket8 0x20a0⟩,
      ⟨3, 4, extendPacket8 0x1fe⟩,
      ⟨3, 5, extendPacket8 0x16⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x2, extendPacket8 0x5a, extendPacket8 0x4242⟩,
      ⟨extendPacket8 0xb2, extendPacket8 0x12, extendPacket8 0x550⟩,
      ⟨extendPacket8 0xf4, extendPacket8 0x20, extendPacket8 0x5500⟩,
      ⟨extendPacket8 0x66, extendPacket8 0x22, extendPacket8 0x1212⟩], [
      ⟨0, 1, extendPacket8 0x4400⟩,
      ⟨0, 3, extendPacket8 0x4400⟩,
      ⟨0, 4, extendPacket8 0x4400⟩,
      ⟨0, 5, extendPacket8 0x4400⟩,
      ⟨0, 6, extendPacket8 0x4400⟩,
      ⟨1, 2, extendPacket8 0x1161⟩,
      ⟨1, 3, extendPacket8 0x48b⟩,
      ⟨1, 4, extendPacket8 0x16⟩,
      ⟨1, 5, extendPacket8 0x16⟩,
      ⟨1, 6, extendPacket8 0x48b⟩,
      ⟨2, 3, extendPacket8 0x340⟩,
      ⟨2, 5, extendPacket8 0x340⟩,
      ⟨2, 6, extendPacket8 0x340⟩,
      ⟨3, 4, extendPacket8 0x1e8⟩,
      ⟨4, 6, extendPacket8 0x340⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x65, extendPacket8 0x61, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x7c, extendPacket8 0x74, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x39, extendPacket8 0x5, extendPacket8 0x2a80⟩], [
      ⟨0, 2, extendPacket8 0x2a8⟩,
      ⟨0, 5, extendPacket8 0x1e8⟩,
      ⟨0, 6, extendPacket8 0x1e8⟩,
      ⟨2, 4, extendPacket8 0x2a8⟩,
      ⟨2, 5, extendPacket8 0xbc8⟩,
      ⟨2, 6, extendPacket8 0x2fe3⟩,
      ⟨4, 5, extendPacket8 0x2a8⟩,
      ⟨4, 6, extendPacket8 0x2a8⟩,
      ⟨5, 6, extendPacket8 0x25c3⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x8a, extendPacket8 0xe, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x93, extendPacket8 0x1b, extendPacket8 0x1144⟩,
      ⟨extendPacket8 0xaa, extendPacket8 0x1e, extendPacket8 0x8c4⟩], [
      ⟨0, 1, extendPacket8 0x1414⟩,
      ⟨0, 2, extendPacket8 0x1402⟩,
      ⟨0, 3, extendPacket8 0x16⟩,
      ⟨0, 4, extendPacket8 0x15ea⟩,
      ⟨1, 2, extendPacket8 0x1414⟩,
      ⟨2, 3, extendPacket8 0x16⟩,
      ⟨2, 4, extendPacket8 0xdeb⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 4312 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0x84], 7, ![
    ⟨extendPacket9 0x31, extendPacket9 0x5401⟩,
    ⟨extendPacket9 0x42, extendPacket9 0x6222⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0x60, extendPacket9 0x504⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x140⟩,
    ⟨extendPacket9 0x70, extendPacket9 0x510⟩,
    ⟨extendPacket9 0xf4, extendPacket9 0x5f08⟩], [
    ⟨16, [
      ⟨extendPacket9 0x42, extendPacket9 0x2, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x28, extendPacket9 0x14, extendPacket9 0x6600⟩,
      ⟨extendPacket9 0x71, extendPacket9 0x19, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x2, extendPacket9 0x1a, extendPacket9 0x606⟩,
      ⟨extendPacket9 0x41, extendPacket9 0x21, extendPacket9 0x1111⟩,
      ⟨extendPacket9 0x3, extendPacket9 0x23, extendPacket9 0x330⟩], [
      ⟨0, 1, extendPacket9 0x2a8⟩,
      ⟨0, 2, extendPacket9 0x4416⟩,
      ⟨0, 3, extendPacket9 0x549f⟩,
      ⟨0, 4, extendPacket9 0x1089⟩,
      ⟨0, 5, extendPacket9 0x1089⟩,
      ⟨1, 2, extendPacket9 0x2749⟩,
      ⟨1, 3, extendPacket9 0x356⟩,
      ⟨1, 4, extendPacket9 0x2082⟩,
      ⟨1, 5, extendPacket9 0x374⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x6600⟩,
      ⟨extendPacket9 0x51, extendPacket9 0x9, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x22, extendPacket9 0xa, extendPacket9 0x606⟩,
      ⟨extendPacket9 0x13, extendPacket9 0xb, extendPacket9 0x3003⟩], [
      ⟨0, 1, extendPacket9 0x300b⟩,
      ⟨0, 2, extendPacket9 0x4416⟩,
      ⟨0, 3, extendPacket9 0x4416⟩,
      ⟨1, 2, extendPacket9 0x2749⟩,
      ⟨1, 3, extendPacket9 0x23d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2a, extendPacket9 0xe, extendPacket9 0x10a4⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0xf, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x11, extendPacket9 0x11, extendPacket9 0x1441⟩,
      ⟨extendPacket9 0xa, extendPacket9 0x1e, extendPacket9 0x66⟩], [
      ⟨0, 1, extendPacket9 0x1203⟩,
      ⟨0, 2, extendPacket9 0x13df⟩,
      ⟨0, 3, extendPacket9 0x1089⟩,
      ⟨0, 4, extendPacket9 0x5543⟩,
      ⟨1, 2, extendPacket9 0x541⟩,
      ⟨1, 4, extendPacket9 0x43ff⟩,
      ⟨2, 3, extendPacket9 0x541⟩,
      ⟨2, 4, extendPacket9 0x356⟩,
      ⟨3, 4, extendPacket9 0x1dc⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb, extendPacket9 0x27, extendPacket9 0x4c80⟩,
      ⟨extendPacket9 0x21, extendPacket9 0x29, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x18, extendPacket9 0x2c, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0x29, extendPacket9 0x2d, extendPacket9 0x285⟩], [
      ⟨0, 1, extendPacket9 0x469c⟩,
      ⟨0, 2, extendPacket9 0x5c17⟩,
      ⟨1, 2, extendPacket9 0x888⟩,
      ⟨1, 3, extendPacket9 0x4201⟩,
      ⟨2, 3, extendPacket9 0xe9f⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x61, extendPacket9 0x31, extendPacket9 0x5050⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x32, extendPacket9 0x6060⟩,
      ⟨extendPacket9 0x23, extendPacket9 0x33, extendPacket9 0x3030⟩], [
      ⟨0, 1, extendPacket9 0x7228⟩,
      ⟨0, 2, extendPacket9 0x356⟩,
      ⟨0, 4, extendPacket9 0x1dc⟩,
      ⟨1, 4, extendPacket9 0x1dc⟩,
      ⟨1, 5, extendPacket9 0x1dc⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1a, extendPacket9 0x36, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0x37, extendPacket9 0x4c80⟩,
      ⟨extendPacket9 0x1, extendPacket9 0x39, extendPacket9 0x5500⟩], [
      ⟨0, 1, extendPacket9 0x5288⟩,
      ⟨0, 2, extendPacket9 0x5bdc⟩,
      ⟨0, 3, extendPacket9 0x5002⟩,
      ⟨1, 2, extendPacket9 0x541⟩,
      ⟨2, 3, extendPacket9 0x541⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 4 4312 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4312 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 4 4312 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312
