import Levine.ChartWalshData.SignedPivot4_4228Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4228 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 4228 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x38], 7, ![
    ⟨extendPacket4 0x31, extendPacket4 0x5401⟩,
    ⟨extendPacket4 0xc2, extendPacket4 0x1402⟩,
    ⟨extendPacket4 0xdc, extendPacket4 0x7588⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x7c84⟩,
    ⟨extendPacket4 0x28, extendPacket4 0x7ec0⟩,
    ⟨extendPacket4 0x70, extendPacket4 0x310⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x7020⟩], [
    ⟨16, [
      ⟨extendPacket4 0x68, extendPacket4 0x8, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x10, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x11, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0xf4, extendPacket4 0x14, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x17, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x6f, extendPacket4 0x1f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x406d⟩,
      ⟨0, 2, extendPacket4 0x6119⟩,
      ⟨0, 3, extendPacket4 0x40a1⟩,
      ⟨0, 4, extendPacket4 0x44ee⟩,
      ⟨1, 2, extendPacket4 0x118⟩,
      ⟨1, 3, extendPacket4 0x483⟩,
      ⟨2, 3, extendPacket4 0x483⟩,
      ⟨2, 4, extendPacket4 0x250⟩,
      ⟨3, 4, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc4, extendPacket4 0x2c, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0x52, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x5a, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x5c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x64, extendPacket4 0x618⟩], [
      ⟨0, 2, extendPacket4 0x1420⟩,
      ⟨0, 3, extendPacket4 0x1420⟩,
      ⟨1, 2, extendPacket4 0x20a0⟩,
      ⟨1, 3, extendPacket4 0xcc7⟩,
      ⟨1, 4, extendPacket4 0x29c⟩,
      ⟨1, 6, extendPacket4 0x206c⟩,
      ⟨2, 3, extendPacket4 0xddf⟩,
      ⟨2, 4, extendPacket4 0x61f⟩,
      ⟨2, 5, extendPacket4 0x44f⟩,
      ⟨2, 6, extendPacket4 0x1177⟩,
      ⟨3, 4, extendPacket4 0xa14⟩,
      ⟨3, 5, extendPacket4 0x95c⟩,
      ⟨3, 6, extendPacket4 0x18e7⟩,
      ⟨4, 6, extendPacket4 0x29c⟩,
      ⟨5, 6, extendPacket4 0x118⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6e, extendPacket4 0x26, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x2e, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x69, extendPacket4 0x31, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x39, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x1420⟩,
      ⟨0, 2, extendPacket4 0x1d4⟩,
      ⟨0, 3, extendPacket4 0x44f⟩,
      ⟨0, 5, extendPacket4 0x118⟩,
      ⟨0, 6, extendPacket4 0x344c⟩,
      ⟨1, 2, extendPacket4 0x1d4⟩,
      ⟨1, 3, extendPacket4 0x44f⟩,
      ⟨1, 5, extendPacket4 0x118⟩,
      ⟨1, 6, extendPacket4 0x344c⟩,
      ⟨2, 3, extendPacket4 0xcc⟩,
      ⟨2, 4, extendPacket4 0x2324⟩,
      ⟨2, 5, extendPacket4 0x250⟩,
      ⟨3, 4, extendPacket4 0xcc⟩,
      ⟨4, 5, extendPacket4 0x118⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0x28, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x3f, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x42, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x5c, extendPacket4 0x44, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x4422⟩,
      ⟨0, 2, extendPacket4 0x206c⟩,
      ⟨0, 3, extendPacket4 0x4422⟩,
      ⟨0, 4, extendPacket4 0x1420⟩,
      ⟨0, 5, extendPacket4 0x4422⟩,
      ⟨0, 6, extendPacket4 0x644e⟩,
      ⟨1, 2, extendPacket4 0x44f⟩,
      ⟨1, 3, extendPacket4 0x483⟩,
      ⟨1, 4, extendPacket4 0x483⟩,
      ⟨1, 5, extendPacket4 0x44f⟩,
      ⟨1, 6, extendPacket4 0x106f⟩,
      ⟨2, 3, extendPacket4 0x118⟩,
      ⟨2, 4, extendPacket4 0x61f⟩,
      ⟨2, 5, extendPacket4 0x348⟩,
      ⟨2, 6, extendPacket4 0x1538⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x59, extendPacket4 0x9, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x29, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x3e, extendPacket4 0x2094⟩], [
      ⟨0, 2, extendPacket4 0x2174⟩,
      ⟨0, 3, extendPacket4 0xcc⟩,
      ⟨0, 5, extendPacket4 0x557⟩,
      ⟨1, 2, extendPacket4 0x2174⟩,
      ⟨1, 3, extendPacket4 0xcc⟩,
      ⟨1, 5, extendPacket4 0x118⟩,
      ⟨2, 3, extendPacket4 0x1d4⟩,
      ⟨2, 4, extendPacket4 0x2324⟩,
      ⟨2, 5, extendPacket4 0x2673⟩,
      ⟨3, 4, extendPacket4 0x29c⟩,
      ⟨3, 5, extendPacket4 0xb0c⟩,
      ⟨4, 5, extendPacket4 0x118⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6d, extendPacket4 0x45, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x4a, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x4b, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x106f⟩,
      ⟨0, 2, extendPacket4 0x5481⟩,
      ⟨0, 3, extendPacket4 0x5c09⟩,
      ⟨0, 6, extendPacket4 0x1420⟩,
      ⟨1, 2, extendPacket4 0x40a1⟩,
      ⟨1, 6, extendPacket4 0x1420⟩,
      ⟨2, 3, extendPacket4 0x483⟩,
      ⟨2, 6, extendPacket4 0x10a3⟩,
      ⟨3, 6, extendPacket4 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0x6, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x7, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x5002⟩,
      ⟨0, 2, extendPacket4 0xcc⟩,
      ⟨0, 6, extendPacket4 0x344c⟩,
      ⟨1, 2, extendPacket4 0x6001⟩,
      ⟨1, 6, extendPacket4 0x344c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2d, extendPacket4 0x5d, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x65, extendPacket4 0x4209⟩], [
      ⟨0, 3, extendPacket4 0x40a1⟩,
      ⟨0, 4, extendPacket4 0x40a1⟩,
      ⟨0, 5, extendPacket4 0x406d⟩,
      ⟨2, 3, extendPacket4 0x118⟩,
      ⟨2, 4, extendPacket4 0x118⟩,
      ⟨2, 5, extendPacket4 0xcc⟩,
      ⟨3, 5, extendPacket4 0x348⟩,
      ⟨4, 5, extendPacket4 0x384⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 4228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4228 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 4228 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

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

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0xd], 7, ![
    ⟨extendPacket5 0xc2, extendPacket5 0x1402⟩,
    ⟨extendPacket5 0x39, extendPacket5 0x2b81⟩,
    ⟨extendPacket5 0xdc, extendPacket5 0x7588⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x304⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x140⟩,
    ⟨extendPacket5 0x70, extendPacket5 0x310⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x7020⟩], [
    ⟨16, [
      ⟨extendPacket5 0x27, extendPacket5 0x7, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x59, extendPacket5 0xa, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x49, extendPacket5 0x22, extendPacket5 0x891⟩,
      ⟨extendPacket5 0x6e, extendPacket5 0x25, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x2a, extendPacket5 0xa14⟩], [
      ⟨0, 1, extendPacket5 0x2ebe⟩,
      ⟨0, 5, extendPacket5 0x40a⟩,
      ⟨1, 2, extendPacket5 0x2ebe⟩,
      ⟨1, 3, extendPacket5 0x2361⟩,
      ⟨1, 5, extendPacket5 0x2361⟩,
      ⟨2, 5, extendPacket5 0x40a⟩,
      ⟨3, 5, extendPacket5 0x15d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x9, extendPacket5 0x3a, extendPacket5 0x2094⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x3d, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x65, extendPacket5 0x46, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x4b, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x10a3⟩,
      ⟨0, 2, extendPacket5 0x40a⟩,
      ⟨0, 3, extendPacket5 0x15d⟩,
      ⟨0, 4, extendPacket5 0x40a⟩,
      ⟨0, 5, extendPacket5 0x557⟩,
      ⟨0, 6, extendPacket5 0x40a⟩,
      ⟨1, 2, extendPacket5 0x2029⟩,
      ⟨1, 3, extendPacket5 0x21fd⟩,
      ⟨1, 4, extendPacket5 0x20a0⟩,
      ⟨1, 5, extendPacket5 0x2174⟩,
      ⟨1, 6, extendPacket5 0x308a⟩,
      ⟨2, 3, extendPacket5 0x5de⟩,
      ⟨2, 4, extendPacket5 0x40a⟩,
      ⟨2, 5, extendPacket5 0x5de⟩,
      ⟨2, 6, extendPacket5 0x40a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0x5, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x12, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x67, extendPacket5 0x1f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x25f7⟩,
      ⟨0, 3, extendPacket5 0x40a⟩,
      ⟨0, 4, extendPacket5 0x557⟩,
      ⟨1, 2, extendPacket5 0x26bf⟩,
      ⟨1, 3, extendPacket5 0x89⟩,
      ⟨1, 4, extendPacket5 0x223c⟩,
      ⟨2, 3, extendPacket5 0x7cb⟩,
      ⟨2, 4, extendPacket5 0x5de⟩,
      ⟨3, 4, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7, extendPacket5 0x17, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x2d, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x69, extendPacket5 0x32, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x25f7⟩,
      ⟨0, 3, extendPacket5 0x40a⟩,
      ⟨0, 4, extendPacket5 0x557⟩,
      ⟨0, 5, extendPacket5 0x40a⟩,
      ⟨1, 2, extendPacket5 0x26bf⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 4, extendPacket5 0x223c⟩,
      ⟨1, 5, extendPacket5 0x89⟩,
      ⟨2, 3, extendPacket5 0x40a⟩,
      ⟨2, 4, extendPacket5 0x5de⟩,
      ⟨2, 5, extendPacket5 0x7cb⟩,
      ⟨4, 5, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x17, extendPacket5 0x3f, extendPacket5 0x4242⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x49, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x62, extendPacket5 0x51, extendPacket5 0x2442⟩], [
      ⟨0, 1, extendPacket5 0x24aa⟩,
      ⟨0, 2, extendPacket5 0x10a3⟩,
      ⟨0, 3, extendPacket5 0x40a⟩,
      ⟨0, 5, extendPacket5 0x40a⟩,
      ⟨0, 6, extendPacket5 0x3003⟩,
      ⟨1, 2, extendPacket5 0x4422⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 4, extendPacket5 0x23e8⟩,
      ⟨1, 5, extendPacket5 0x348⟩,
      ⟨1, 6, extendPacket5 0x348⟩,
      ⟨2, 3, extendPacket5 0x3c1⟩,
      ⟨2, 4, extendPacket5 0x45f6⟩,
      ⟨2, 5, extendPacket5 0x4422⟩,
      ⟨2, 6, extendPacket5 0x5002⟩,
      ⟨3, 4, extendPacket5 0x348⟩,
      ⟨4, 5, extendPacket5 0x348⟩,
      ⟨4, 6, extendPacket5 0x15d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 4228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4228 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 4228 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4228
