import Levine.ChartWalshData.SignedPivot4_3652Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3652 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3652 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3652 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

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

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xe2], 7, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5541⟩,
    ⟨extendPacket2 0xb4, extendPacket2 0x7d28⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x7980⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x544⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x6002⟩,
    ⟨extendPacket2 0xb0, extendPacket2 0x550⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x600⟩], [
    ⟨8, [
      ⟨extendPacket2 0xb1, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x5, extendPacket2 0xb, extendPacket2 0x210c⟩,
      ⟨extendPacket2 0xcd, extendPacket2 0xf, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x29, extendPacket2 0x505⟩,
      ⟨extendPacket2 0xf2, extendPacket2 0x38, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x3b, extendPacket2 0x15, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x3003⟩,
      ⟨0, 2, extendPacket2 0x175c⟩,
      ⟨0, 3, extendPacket2 0x61d⟩,
      ⟨0, 4, extendPacket2 0x46c3⟩,
      ⟨0, 5, extendPacket2 0x470b⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 3, extendPacket2 0x2117⟩,
      ⟨2, 3, extendPacket2 0x1c8⟩,
      ⟨2, 4, extendPacket2 0x208a⟩,
      ⟨3, 4, extendPacket2 0x20df⟩,
      ⟨4, 5, extendPacket2 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb0, extendPacket2 0x20, extendPacket2 0x550⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x23, extendPacket2 0x528⟩,
      ⟨extendPacket2 0xcc, extendPacket2 0x26, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x44, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x18, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0xf6, extendPacket2 0x1a, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x26ea⟩,
      ⟨0, 2, extendPacket2 0x4116⟩,
      ⟨0, 3, extendPacket2 0x51ca⟩,
      ⟨0, 4, extendPacket2 0x6054⟩,
      ⟨0, 5, extendPacket2 0x1c8⟩,
      ⟨0, 6, extendPacket2 0x4116⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 3, extendPacket2 0x31b6⟩,
      ⟨1, 4, extendPacket2 0x20a2⟩,
      ⟨1, 5, extendPacket2 0x1b5⟩,
      ⟨1, 6, extendPacket2 0x2117⟩,
      ⟨2, 5, extendPacket2 0x19d⟩,
      ⟨2, 6, extendPacket2 0x19d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xc9, extendPacket2 0x2d, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x45, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xbc, extendPacket2 0x46, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0xc5, extendPacket2 0x4b, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0x53, extendPacket2 0x19, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x8a, extendPacket2 0x1c, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x26bf⟩,
      ⟨0, 2, extendPacket2 0x1fd4⟩,
      ⟨0, 3, extendPacket2 0x55⟩,
      ⟨0, 4, extendPacket2 0x20df⟩,
      ⟨0, 5, extendPacket2 0x1141⟩,
      ⟨0, 6, extendPacket2 0x780⟩,
      ⟨1, 2, extendPacket2 0x7a8⟩,
      ⟨1, 3, extendPacket2 0x93d⟩,
      ⟨1, 4, extendPacket2 0x915⟩,
      ⟨1, 5, extendPacket2 0x3003⟩,
      ⟨1, 6, extendPacket2 0xe95⟩,
      ⟨2, 3, extendPacket2 0x19d⟩,
      ⟨2, 4, extendPacket2 0x2117⟩,
      ⟨2, 5, extendPacket2 0x1c8⟩,
      ⟨2, 6, extendPacket2 0x19d⟩,
      ⟨3, 4, extendPacket2 0x55⟩,
      ⟨3, 6, extendPacket2 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x11, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xc8, extendPacket2 0x4, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x68, extendPacket2 0xc, extendPacket2 0x4c80⟩], [
      ⟨0, 2, extendPacket2 0x564a⟩,
      ⟨0, 3, extendPacket2 0x5782⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨2, 3, extendPacket2 0x1c8⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x31, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x47, extendPacket2 0x13, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x1801⟩,
      ⟨0, 3, extendPacket2 0x5002⟩,
      ⟨0, 4, extendPacket2 0x7088⟩,
      ⟨0, 5, extendPacket2 0x1089⟩,
      ⟨1, 3, extendPacket2 0x2802⟩,
      ⟨1, 4, extendPacket2 0x2802⟩,
      ⟨4, 5, extendPacket2 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4, extendPacket2 0x22, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0xf3, extendPacket2 0x11, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x8f, extendPacket2 0x17, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x58df⟩,
      ⟨0, 2, extendPacket2 0xf5d⟩,
      ⟨0, 4, extendPacket2 0x7140⟩,
      ⟨0, 5, extendPacket2 0x1c8⟩,
      ⟨1, 2, extendPacket2 0x270a⟩,
      ⟨1, 4, extendPacket2 0x408b⟩,
      ⟨1, 5, extendPacket2 0x31cb⟩,
      ⟨2, 4, extendPacket2 0x2117⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652
