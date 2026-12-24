import Levine.ChartWalshData.SignedPivot4_5280Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet17_ok : packet17.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet17 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block17 : Section.Block 4 5280 := ⟨ledger0, packet17, ⟨packet17_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid17 : Section.Scores.paid block17 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket18 := widen 8 0 0

def packet18 : Section.Packet :=
  ⟨0, masks 8 0 [0x4a], 7, ![
    ⟨extendPacket18 0xb1, extendPacket18 0x3401⟩,
    ⟨extendPacket18 0x34, extendPacket18 0x7928⟩,
    ⟨extendPacket18 0xc2, extendPacket18 0x1222⟩,
    ⟨extendPacket18 0x80, extendPacket18 0x6004⟩,
    ⟨extendPacket18 0x90, extendPacket18 0x6010⟩,
    ⟨extendPacket18 0xa0, extendPacket18 0x6140⟩,
    ⟨extendPacket18 0xe8, extendPacket18 0xa80⟩], [
    ⟨16, [
      ⟨extendPacket18 0x21, extendPacket18 0x11, extendPacket18 0x4411⟩,
      ⟨extendPacket18 0x1b, extendPacket18 0x4d, extendPacket18 0x4422⟩,
      ⟨extendPacket18 0x9e, extendPacket18 0x4e, extendPacket18 0x186⟩,
      ⟨extendPacket18 0xe, extendPacket18 0x5e, extendPacket18 0x1e⟩,
      ⟨extendPacket18 0x1a, extendPacket18 0x74, extendPacket18 0x1e0⟩,
      ⟨extendPacket18 0x1f, extendPacket18 0x7f, extendPacket18 0x4b⟩], [
      ⟨0, 1, extendPacket18 0x213f⟩,
      ⟨0, 2, extendPacket18 0x401⟩,
      ⟨0, 3, extendPacket18 0x401⟩,
      ⟨0, 4, extendPacket18 0x245c⟩,
      ⟨0, 5, extendPacket18 0x1143⟩,
      ⟨0, 6, extendPacket18 0x3457⟩,
      ⟨1, 2, extendPacket18 0x6283⟩,
      ⟨1, 3, extendPacket18 0x6001⟩,
      ⟨1, 4, extendPacket18 0x4114⟩,
      ⟨1, 5, extendPacket18 0x1169⟩,
      ⟨1, 6, extendPacket18 0x52d5⟩,
      ⟨2, 3, extendPacket18 0x2a8⟩,
      ⟨2, 4, extendPacket18 0x22f5⟩,
      ⟨2, 5, extendPacket18 0x282⟩,
      ⟨3, 4, extendPacket18 0x205d⟩,
      ⟨3, 5, extendPacket18 0x148⟩,
      ⟨3, 6, extendPacket18 0x282⟩,
      ⟨4, 6, extendPacket18 0x22df⟩,
      ⟨5, 6, extendPacket18 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x4, extendPacket18 0x32, extendPacket18 0x4830⟩,
      ⟨extendPacket18 0x2a, extendPacket18 0x44, extendPacket18 0x8a2⟩,
      ⟨extendPacket18 0x1e, extendPacket18 0x46, extendPacket18 0x410a⟩,
      ⟨extendPacket18 0x8e, extendPacket18 0x56, extendPacket18 0x198⟩], [
      ⟨0, 6, extendPacket18 0x3056⟩,
      ⟨1, 2, extendPacket18 0x68a3⟩,
      ⟨1, 4, extendPacket18 0x6889⟩,
      ⟨1, 5, extendPacket18 0x68a3⟩,
      ⟨1, 6, extendPacket18 0x58f5⟩,
      ⟨2, 4, extendPacket18 0x22f5⟩,
      ⟨4, 5, extendPacket18 0x2115⟩,
      ⟨4, 6, extendPacket18 0x22df⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x56, extendPacket18 0x26, extendPacket18 0xa0a⟩,
      ⟨extendPacket18 0x1, extendPacket18 0x39, extendPacket18 0x55⟩,
      ⟨extendPacket18 0xf8, extendPacket18 0x58, extendPacket18 0xa14⟩,
      ⟨extendPacket18 0xf, extendPacket18 0x67, extendPacket18 0x4b⟩], [
      ⟨0, 1, extendPacket18 0x213f⟩,
      ⟨0, 2, extendPacket18 0x2077⟩,
      ⟨0, 3, extendPacket18 0x205d⟩,
      ⟨0, 4, extendPacket18 0x205d⟩,
      ⟨0, 5, extendPacket18 0x311e⟩,
      ⟨0, 6, extendPacket18 0x100b⟩,
      ⟨1, 2, extendPacket18 0x2115⟩,
      ⟨1, 3, extendPacket18 0x8a2⟩,
      ⟨1, 4, extendPacket18 0x8a2⟩,
      ⟨1, 5, extendPacket18 0x38f4⟩,
      ⟨1, 6, extendPacket18 0x1b49⟩,
      ⟨2, 3, extendPacket18 0x2a8⟩,
      ⟨2, 4, extendPacket18 0x2a8⟩,
      ⟨2, 5, extendPacket18 0x3e0⟩,
      ⟨2, 6, extendPacket18 0xa0a⟩,
      ⟨3, 5, extendPacket18 0x205d⟩,
      ⟨3, 6, extendPacket18 0x205d⟩,
      ⟨4, 5, extendPacket18 0x205d⟩,
      ⟨4, 6, extendPacket18 0x205d⟩,
      ⟨5, 6, extendPacket18 0x148⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x31, extendPacket18 0x9, extendPacket18 0x5005⟩,
      ⟨extendPacket18 0x5, extendPacket18 0xb, extendPacket18 0x505⟩,
      ⟨extendPacket18 0x11, extendPacket18 0x21, extendPacket18 0x5500⟩], [
      ⟨0, 1, extendPacket18 0x401⟩,
      ⟨0, 3, extendPacket18 0x140a⟩,
      ⟨0, 5, extendPacket18 0x140a⟩,
      ⟨1, 3, extendPacket18 0x4114⟩,
      ⟨1, 5, extendPacket18 0x4114⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x15, extendPacket18 0x13, extendPacket18 0x2828⟩,
      ⟨extendPacket18 0x14, extendPacket18 0x2a, extendPacket18 0x2828⟩], [
      ⟨0, 1, extendPacket18 0x9ea⟩,
      ⟨0, 3, extendPacket18 0x700a⟩,
      ⟨0, 4, extendPacket18 0x700a⟩,
      ⟨0, 5, extendPacket18 0x311e⟩,
      ⟨1, 3, extendPacket18 0x18a9⟩,
      ⟨1, 4, extendPacket18 0x18a9⟩,
      ⟨1, 5, extendPacket18 0x18a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x94, extendPacket18 0x22, extendPacket18 0x1860⟩,
      ⟨extendPacket18 0xa, extendPacket18 0x6c, extendPacket18 0x1860⟩], [
      ⟨0, 1, extendPacket18 0x3134⟩,
      ⟨0, 2, extendPacket18 0x307c⟩,
      ⟨0, 5, extendPacket18 0x311e⟩,
      ⟨1, 2, extendPacket18 0x2b35⟩,
      ⟨1, 3, extendPacket18 0x19e1⟩,
      ⟨1, 5, extendPacket18 0x3056⟩,
      ⟨1, 6, extendPacket18 0x1b63⟩,
      ⟨2, 5, extendPacket18 0x148⟩,
      ⟨3, 5, extendPacket18 0x148⟩,
      ⟨5, 6, extendPacket18 0x148⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet18_ok : packet18.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet18 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block18 : Section.Block 4 5280 := ⟨ledger0, packet18, ⟨packet18_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid18 : Section.Scores.paid block18 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket19 := widen 8 0 0

def packet19 : Section.Packet :=
  ⟨0, masks 8 0 [0x7a], 7, ![
    ⟨extendPacket19 0xb1, extendPacket19 0x3401⟩,
    ⟨extendPacket19 0xd4, extendPacket19 0xc28⟩,
    ⟨extendPacket19 0xc2, extendPacket19 0x1222⟩,
    ⟨extendPacket19 0x80, extendPacket19 0x6004⟩,
    ⟨extendPacket19 0x78, extendPacket19 0x6a90⟩,
    ⟨extendPacket19 0xa8, extendPacket19 0x1ec0⟩,
    ⟨extendPacket19 0xe0, extendPacket19 0x7500⟩], [
    ⟨16, [
      ⟨extendPacket19 0x19, extendPacket19 0x21, extendPacket19 0xa41⟩,
      ⟨extendPacket19 0xf, extendPacket19 0x27, extendPacket19 0x3003⟩,
      ⟨extendPacket19 0x4, extendPacket19 0x32, extendPacket19 0x1860⟩,
      ⟨extendPacket19 0x12, extendPacket19 0x34, extendPacket19 0x2222⟩], [
      ⟨0, 1, extendPacket19 0x2967⟩,
      ⟨0, 2, extendPacket19 0x133b⟩,
      ⟨0, 4, extendPacket19 0x3086⟩,
      ⟨0, 5, extendPacket19 0xd0⟩,
      ⟨1, 2, extendPacket19 0x872⟩,
      ⟨1, 4, extendPacket19 0xdc1⟩,
      ⟨1, 5, extendPacket19 0xd0⟩,
      ⟨2, 4, extendPacket19 0xa0a⟩,
      ⟨4, 5, extendPacket19 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xf8, extendPacket19 0x18, extendPacket19 0xa14⟩,
      ⟨extendPacket19 0x50, extendPacket19 0x38, extendPacket19 0x1414⟩,
      ⟨extendPacket19 0x13, extendPacket19 0x4d, extendPacket19 0x3300⟩,
      ⟨extendPacket19 0x18, extendPacket19 0x58, extendPacket19 0x2d00⟩], [
      ⟨0, 1, extendPacket19 0x1420⟩,
      ⟨0, 2, extendPacket19 0x307c⟩,
      ⟨0, 4, extendPacket19 0x73c0⟩,
      ⟨0, 5, extendPacket19 0x3086⟩,
      ⟨0, 6, extendPacket19 0x551e⟩,
      ⟨1, 2, extendPacket19 0x1e00⟩,
      ⟨1, 4, extendPacket19 0x282⟩,
      ⟨1, 5, extendPacket19 0x5b3⟩,
      ⟨1, 6, extendPacket19 0x872⟩,
      ⟨2, 4, extendPacket19 0x888⟩,
      ⟨2, 5, extendPacket19 0x2a8⟩,
      ⟨2, 6, extendPacket19 0x731⟩,
      ⟨3, 5, extendPacket19 0x2115⟩,
      ⟨4, 5, extendPacket19 0x71b⟩,
      ⟨4, 6, extendPacket19 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x16, extendPacket19 0x6, extendPacket19 0xa0a⟩,
      ⟨extendPacket19 0x1d, extendPacket19 0x13, extendPacket19 0x2a8⟩,
      ⟨extendPacket19 0xb, extendPacket19 0x15, extendPacket19 0x8a2⟩], [
      ⟨0, 1, extendPacket19 0x858⟩,
      ⟨0, 2, extendPacket19 0x252⟩,
      ⟨1, 2, extendPacket19 0x2a⟩,
      ⟨1, 4, extendPacket19 0x888⟩,
      ⟨2, 4, extendPacket19 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x31, extendPacket19 0x9, extendPacket19 0x5005⟩,
      ⟨extendPacket19 0xe0, extendPacket19 0x40, extendPacket19 0x5500⟩,
      ⟨extendPacket19 0x5, extendPacket19 0x4b, extendPacket19 0x505⟩], [
      ⟨0, 1, extendPacket19 0x3535⟩,
      ⟨0, 2, extendPacket19 0x278⟩,
      ⟨0, 3, extendPacket19 0x140a⟩,
      ⟨0, 4, extendPacket19 0x4346⟩,
      ⟨0, 6, extendPacket19 0x1143⟩,
      ⟨1, 3, extendPacket19 0x2115⟩,
      ⟨1, 6, extendPacket19 0x1143⟩,
      ⟨3, 6, extendPacket19 0x4114⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x8e, extendPacket19 0x56, extendPacket19 0x198⟩,
      ⟨extendPacket19 0xe, extendPacket19 0x5e, extendPacket19 0x1e⟩,
      ⟨extendPacket19 0xa, extendPacket19 0x6c, extendPacket19 0x186⟩], [
      ⟨0, 1, extendPacket19 0x2476⟩,
      ⟨0, 2, extendPacket19 0x278⟩,
      ⟨0, 3, extendPacket19 0x6548⟩,
      ⟨0, 4, extendPacket19 0x67ca⟩,
      ⟨0, 5, extendPacket19 0x248c⟩,
      ⟨1, 2, extendPacket19 0x252⟩,
      ⟨1, 3, extendPacket19 0x213f⟩,
      ⟨1, 4, extendPacket19 0x282⟩,
      ⟨1, 6, extendPacket19 0x563⟩,
      ⟨2, 3, extendPacket19 0x278⟩,
      ⟨2, 4, extendPacket19 0x282⟩,
      ⟨2, 5, extendPacket19 0x282⟩,
      ⟨2, 6, extendPacket19 0x278⟩,
      ⟨3, 4, extendPacket19 0x2397⟩,
      ⟨3, 5, extendPacket19 0x2115⟩,
      ⟨3, 6, extendPacket19 0x549⟩,
      ⟨4, 5, extendPacket19 0x282⟩,
      ⟨4, 6, extendPacket19 0x7cb⟩,
      ⟨5, 6, extendPacket19 0x599⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xe1, extendPacket19 0x39, extendPacket19 0x55⟩,
      ⟨extendPacket19 0x1, extendPacket19 0x79, extendPacket19 0x55⟩], [
      ⟨0, 3, extendPacket19 0x6548⟩,
      ⟨0, 6, extendPacket19 0x6001⟩,
      ⟨3, 6, extendPacket19 0x245c⟩,
      ⟨4, 6, extendPacket19 0xd0⟩,
      ⟨5, 6, extendPacket19 0xd0⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x1c, extendPacket19 0x6a, extendPacket19 0x348⟩,
      ⟨extendPacket19 0x17, extendPacket19 0x7f, extendPacket19 0x348⟩], [
      ⟨0, 1, extendPacket19 0x2a⟩,
      ⟨0, 2, extendPacket19 0x278⟩,
      ⟨0, 4, extendPacket19 0x41c4⟩,
      ⟨0, 5, extendPacket19 0xd0⟩,
      ⟨0, 6, extendPacket19 0x4114⟩,
      ⟨1, 2, extendPacket19 0x549⟩,
      ⟨1, 4, extendPacket19 0x2a⟩,
      ⟨2, 4, extendPacket19 0x2a8⟩,
      ⟨2, 5, extendPacket19 0xd0⟩,
      ⟨2, 6, extendPacket19 0x549⟩,
      ⟨4, 5, extendPacket19 0x549⟩,
      ⟨4, 6, extendPacket19 0x549⟩]⟩,
    ⟨8, [
      ⟨extendPacket19 0x65, extendPacket19 0x3, extendPacket19 0x2828⟩,
      ⟨extendPacket19 0x73, extendPacket19 0x5, extendPacket19 0x2222⟩,
      ⟨extendPacket19 0xa7, extendPacket19 0x7, extendPacket19 0xa0a⟩], [
      ⟨0, 1, extendPacket19 0x3056⟩,
      ⟨0, 2, extendPacket19 0x245c⟩,
      ⟨1, 2, extendPacket19 0x1e2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket19 0x54, extendPacket19 0xa, extendPacket19 0x2424⟩,
      ⟨extendPacket19 0x42, extendPacket19 0xc, extendPacket19 0x2222⟩,
      ⟨extendPacket19 0x96, extendPacket19 0xe, extendPacket19 0x606⟩], [
      ⟨0, 1, extendPacket19 0x3056⟩,
      ⟨1, 2, extendPacket19 0x1672⟩,
      ⟨2, 3, extendPacket19 0x2115⟩]⟩,
    ⟨8, [
      ⟨extendPacket19 0xe5, extendPacket19 0xb, extendPacket19 0x2d⟩,
      ⟨extendPacket19 0xf3, extendPacket19 0xd, extendPacket19 0x4224⟩,
      ⟨extendPacket19 0x27, extendPacket19 0xf, extendPacket19 0x4209⟩], [
      ⟨0, 2, extendPacket19 0x2115⟩,
      ⟨1, 2, extendPacket19 0x278⟩,
      ⟨1, 3, extendPacket19 0x4114⟩,
      ⟨2, 3, extendPacket19 0x2115⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet19_ok : packet19.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet19 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block19 : Section.Block 4 5280 := ⟨ledger0, packet19, ⟨packet19_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280
