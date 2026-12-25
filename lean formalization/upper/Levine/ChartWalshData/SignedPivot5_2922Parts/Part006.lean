import Levine.ChartWalshData.SignedPivot5_2922Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2922 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922


namespace Levine.ChartWalshPrice.SignedPivot5_2922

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

end Levine.ChartWalshPrice.SignedPivot5_2922


namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0xba01ea], 8, ![
    ⟨extendPacket2 0x710071, extendPacket2 0x54015401⟩,
    ⟨extendPacket2 0x1340134, extendPacket2 0x68086808⟩,
    ⟨extendPacket2 0x122012a, extendPacket2 0x76020982⟩,
    ⟨extendPacket2 0x4001c8, extendPacket2 0x1046c84⟩,
    ⟨extendPacket2 0x1d001d8, extendPacket2 0x13106c90⟩,
    ⟨extendPacket2 0x1e00060, extendPacket2 0x13400140⟩,
    ⟨extendPacket2 0x1000088, extendPacket2 0x10207da0⟩,
    ⟨extendPacket2 0x1880180, extendPacket2 0x6d801200⟩], [
    ⟨16, [
      ⟨extendPacket2 0x16001e, extendPacket2 0x60006, extendPacket2 0x1e006180⟩,
      ⟨extendPacket2 0x67006f, extendPacket2 0x70007, extendPacket2 0x48033003⟩,
      ⟨extendPacket2 0x310061, extendPacket2 0x90019, extendPacket2 0x55005005⟩,
      ⟨extendPacket2 0x27000e, extendPacket2 0xf001e, extendPacket2 0x3030186⟩], [
      ⟨0, 1, extendPacket2 0x58707615⟩,
      ⟨0, 2, extendPacket2 0x4408569f⟩,
      ⟨0, 3, extendPacket2 0x547b1297⟩,
      ⟨0, 4, extendPacket2 0x16a21221⟩,
      ⟨1, 2, extendPacket2 0x6d10000⟩,
      ⟨1, 3, extendPacket2 0x4c36⟩,
      ⟨1, 4, extendPacket2 0x3864803⟩,
      ⟨2, 3, extendPacket2 0x2520ddf⟩,
      ⟨2, 4, extendPacket2 0x152409ea⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x105008d, extendPacket2 0xb000b, extendPacket2 0x28055005⟩,
      ⟨extendPacket2 0x560083, extendPacket2 0xe0015, extendPacket2 0x18063003⟩,
      ⟨extendPacket2 0x830082, extendPacket2 0x15002c, extendPacket2 0x30036006⟩], [
      ⟨0, 1, extendPacket2 0x38717615⟩,
      ⟨0, 2, extendPacket2 0x32ab569f⟩,
      ⟨0, 3, extendPacket2 0x55af1297⟩,
      ⟨0, 4, extendPacket2 0x430d1221⟩,
      ⟨1, 2, extendPacket2 0x28020000⟩,
      ⟨1, 3, extendPacket2 0x60012c37⟩,
      ⟨1, 4, extendPacket2 0x60012802⟩,
      ⟨1, 5, extendPacket2 0x6001⟩,
      ⟨2, 3, extendPacket2 0x557083e⟩,
      ⟨2, 4, extendPacket2 0x11a70c0b⟩,
      ⟨2, 5, extendPacket2 0xb6⟩,
      ⟨3, 5, extendPacket2 0xb6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1860011, extendPacket2 0x1e0021, extendPacket2 0xc0c1441⟩,
      ⟨extendPacket2 0x187000f, extendPacket2 0x270027, extendPacket2 0x48481089⟩,
      ⟨extendPacket2 0x82008c, extendPacket2 0x2c0032, extendPacket2 0x444404c8⟩], [
      ⟨0, 1, extendPacket2 0x6c0a5629⟩,
      ⟨0, 2, extendPacket2 0x22d857fd⟩,
      ⟨0, 3, extendPacket2 0x44080000⟩,
      ⟨0, 4, extendPacket2 0x3864408⟩,
      ⟨0, 5, extendPacket2 0x1d40162⟩,
      ⟨1, 2, extendPacket2 0x41e9⟩,
      ⟨1, 3, extendPacket2 0x95c0000⟩,
      ⟨1, 4, extendPacket2 0x888408b⟩,
      ⟨1, 5, extendPacket2 0x95c0162⟩,
      ⟨2, 3, extendPacket2 0x6d10000⟩,
      ⟨2, 4, extendPacket2 0x70505e1⟩,
      ⟨2, 5, extendPacket2 0x7050000⟩,
      ⟨3, 4, extendPacket2 0x3860000⟩,
      ⟨3, 5, extendPacket2 0x1d40000⟩,
      ⟨4, 5, extendPacket2 0x3860162⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x410001, extendPacket2 0x310039, extendPacket2 0x50504411⟩,
      ⟨extendPacket2 0x104006e, extendPacket2 0x32003e, extendPacket2 0x48484092⟩,
      ⟨extendPacket2 0x26001f, extendPacket2 0x36003f, extendPacket2 0x18180483⟩], [
      ⟨0, 1, extendPacket2 0x70724803⟩,
      ⟨0, 2, extendPacket2 0x22d84803⟩,
      ⟨0, 4, extendPacket2 0x177600b6⟩,
      ⟨0, 5, extendPacket2 0x1d40000⟩,
      ⟨1, 2, extendPacket2 0x8880000⟩,
      ⟨1, 3, extendPacket2 0x483⟩,
      ⟨1, 4, extendPacket2 0x1d400b6⟩,
      ⟨1, 5, extendPacket2 0x1d40000⟩,
      ⟨2, 4, extendPacket2 0x14f00435⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x570088, extendPacket2 0x370040, extendPacket2 0x4b2d00⟩,
      ⟨extendPacket2 0x10005, extendPacket2 0x39004b, extendPacket2 0x552d00⟩,
      ⟨extendPacket2 0x660088, extendPacket2 0x3e0040, extendPacket2 0x1e0000⟩], [
      ⟨0, 1, extendPacket2 0x24096434⟩,
      ⟨0, 2, extendPacket2 0x32ab4d54⟩,
      ⟨0, 3, extendPacket2 0x415f4408⟩,
      ⟨0, 4, extendPacket2 0x17760000⟩,
      ⟨1, 2, extendPacket2 0x6d14961⟩,
      ⟨1, 3, extendPacket2 0x415f6001⟩,
      ⟨1, 4, extendPacket2 0x2520000⟩,
      ⟨1, 5, extendPacket2 0x1d40000⟩,
      ⟨2, 3, extendPacket2 0x3860d69⟩,
      ⟨2, 4, extendPacket2 0x14f00000⟩,
      ⟨2, 5, extendPacket2 0x1d40000⟩,
      ⟨3, 5, extendPacket2 0x2520000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922


namespace Levine.ChartWalshPrice.SignedPivot5_2922

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 2922 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2922 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2922
