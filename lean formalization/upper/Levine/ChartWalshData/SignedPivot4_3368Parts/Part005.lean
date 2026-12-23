import Levine.ChartWalshData.SignedPivot4_3368Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3368 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3368 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3368 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x1f0012], 7, ![
    ⟨extendPacket2 0x510081, extendPacket2 0x52417451⟩,
    ⟨extendPacket2 0xaa0024, extendPacket2 0x38827818⟩,
    ⟨extendPacket2 0xf40048, extendPacket2 0x5e087880⟩,
    ⟨extendPacket2 0xc00032, extendPacket2 0x26046612⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x600060⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x7000700⟩,
    ⟨extendPacket2 0x9800c0, extendPacket2 0x5e902604⟩], [
    ⟨16, [
      ⟨extendPacket2 0xf0085, extendPacket2 0x70013, extendPacket2 0x10c20c21⟩,
      ⟨extendPacket2 0x71004c, extendPacket2 0x110016, extendPacket2 0x12210078⟩,
      ⟨extendPacket2 0x8500e5, extendPacket2 0x150023, extendPacket2 0xc210a41⟩,
      ⟨extendPacket2 0x1b0008, extendPacket2 0x1b0024, extendPacket2 0x48030780⟩,
      ⟨extendPacket2 0x11002c, extendPacket2 0x210026, extendPacket2 0x41410198⟩,
      ⟨extendPacket2 0xea0085, extendPacket2 0x220013, extendPacket2 0x7800000⟩], [
      ⟨0, 1, extendPacket2 0x4bed1d06⟩,
      ⟨0, 2, extendPacket2 0xb071d06⟩,
      ⟨0, 3, extendPacket2 0x40190000⟩,
      ⟨0, 4, extendPacket2 0x4019057d⟩,
      ⟨0, 5, extendPacket2 0x557f067b⟩,
      ⟨1, 2, extendPacket2 0x1e921092⟩,
      ⟨1, 3, extendPacket2 0x81a0000⟩,
      ⟨1, 4, extendPacket2 0x101b0888⟩,
      ⟨1, 5, extendPacket2 0x13940b8e⟩,
      ⟨2, 3, extendPacket2 0x31d⟩,
      ⟨2, 4, extendPacket2 0x6600061⟩,
      ⟨2, 5, extendPacket2 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f0072, extendPacket2 0x170028, extendPacket2 0x4832112⟩,
      ⟨extendPacket2 0xe0001e, extendPacket2 0x18002e, extendPacket2 0x2424208a⟩,
      ⟨extendPacket2 0x140060, extendPacket2 0x1c0030, extendPacket2 0x28280660⟩,
      ⟨extendPacket2 0xe50028, extendPacket2 0x250034, extendPacket2 0x9090780⟩,
      ⟨extendPacket2 0x2a000c, extendPacket2 0x2a0036, extendPacket2 0x1860078⟩], [
      ⟨0, 1, extendPacket2 0x18933006⟩,
      ⟨0, 2, extendPacket2 0x107a351a⟩,
      ⟨0, 3, extendPacket2 0x1688⟩,
      ⟨0, 4, extendPacket2 0x101b0000⟩,
      ⟨0, 5, extendPacket2 0x1507061a⟩,
      ⟨1, 2, extendPacket2 0x35931092⟩,
      ⟨1, 3, extendPacket2 0x38f181a⟩,
      ⟨1, 4, extendPacket2 0x189308e9⟩,
      ⟨1, 5, extendPacket2 0x1b8e0000⟩,
      ⟨2, 3, extendPacket2 0xe1b0893⟩,
      ⟨2, 4, extendPacket2 0x37c08e9⟩,
      ⟨2, 5, extendPacket2 0x31d0306⟩,
      ⟨3, 4, extendPacket2 0x31d031d⟩,
      ⟨3, 5, extendPacket2 0x31d051c⟩,
      ⟨4, 5, extendPacket2 0x306⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9e0024, extendPacket2 0xe0002, extendPacket2 0x408c1818⟩,
      ⟨extendPacket2 0x1e00ed, extendPacket2 0x260007, extendPacket2 0x410a1089⟩,
      ⟨extendPacket2 0xa00e9, extendPacket2 0x3a0015, extendPacket2 0x1860891⟩], [
      ⟨0, 1, extendPacket2 0x1b⟩,
      ⟨0, 2, extendPacket2 0x181a⟩,
      ⟨0, 3, extendPacket2 0x50020000⟩,
      ⟨0, 4, extendPacket2 0x1b⟩,
      ⟨0, 5, extendPacket2 0x50020000⟩,
      ⟨1, 2, extendPacket2 0x920888⟩,
      ⟨1, 3, extendPacket2 0x101b0000⟩,
      ⟨1, 4, extendPacket2 0x920000⟩,
      ⟨1, 5, extendPacket2 0x10890000⟩,
      ⟨2, 3, extendPacket2 0x31d0000⟩,
      ⟨2, 4, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x31d0000⟩,
      ⟨3, 4, extendPacket2 0x31d0000⟩,
      ⟨3, 5, extendPacket2 0x31d0000⟩,
      ⟨4, 5, extendPacket2 0x31d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xef0016, extendPacket2 0x1f000a, extendPacket2 0x2850a0a⟩,
      ⟨extendPacket2 0x90004, extendPacket2 0x490012, extendPacket2 0x2852828⟩,
      ⟨extendPacket2 0xef0012, extendPacket2 0x1f0018, extendPacket2 0x2222⟩], [
      ⟨0, 1, extendPacket2 0xb9525f2⟩,
      ⟨0, 2, extendPacket2 0x18010000⟩,
      ⟨0, 3, extendPacket2 0x307c⟩,
      ⟨0, 4, extendPacket2 0x101b0000⟩,
      ⟨0, 6, extendPacket2 0x10890000⟩,
      ⟨1, 2, extendPacket2 0x13940000⟩,
      ⟨1, 3, extendPacket2 0xb951e1b⟩,
      ⟨1, 4, extendPacket2 0x108908e9⟩,
      ⟨1, 6, extendPacket2 0x10890000⟩,
      ⟨2, 3, extendPacket2 0xb070000⟩,
      ⟨3, 4, extendPacket2 0x31d0367⟩,
      ⟨3, 6, extendPacket2 0x38f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368
