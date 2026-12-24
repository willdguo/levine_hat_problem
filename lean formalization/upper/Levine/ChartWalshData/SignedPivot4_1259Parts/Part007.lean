import Levine.ChartWalshData.SignedPivot4_1259Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1259 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1259 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1259 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259


namespace Levine.ChartWalshPrice.SignedPivot4_1259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x51], 7, ![
    ⟨extendPacket3 0x52, extendPacket3 0x6042⟩,
    ⟨extendPacket3 0x84, extendPacket3 0x6048⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x31, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x50⟩,
    ⟨extendPacket3 0xf0, extendPacket3 0x1e44⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x1860⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x18, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x1c, extendPacket3 0x891⟩], [
      ⟨0, 2, extendPacket3 0x4174⟩,
      ⟨0, 3, extendPacket3 0x6180⟩,
      ⟨2, 3, extendPacket3 0x7981⟩,
      ⟨2, 4, extendPacket3 0x19fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xde, extendPacket3 0x7, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x4a, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x4e, extendPacket3 0x1089⟩], [
      ⟨0, 2, extendPacket3 0x58f4⟩,
      ⟨0, 3, extendPacket3 0x6180⟩,
      ⟨1, 2, extendPacket3 0x7e⟩,
      ⟨2, 3, extendPacket3 0x7981⟩,
      ⟨2, 6, extendPacket3 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0x2b, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x2f, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x410a⟩,
      ⟨0, 3, extendPacket3 0x6180⟩,
      ⟨1, 2, extendPacket3 0x7e⟩,
      ⟨2, 3, extendPacket3 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x13, extendPacket3 0x79, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x7d, extendPacket3 0x33⟩], [
      ⟨0, 2, extendPacket3 0x410a⟩,
      ⟨0, 3, extendPacket3 0x6180⟩,
      ⟨2, 3, extendPacket3 0x6001⟩,
      ⟨2, 4, extendPacket3 0x7e⟩,
      ⟨2, 6, extendPacket3 0x7e⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xa4, extendPacket3 0x12, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x27, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x33, extendPacket3 0x606⟩,
      ⟨extendPacket3 0xd2, extendPacket3 0x51, extendPacket3 0x2850⟩,
      ⟨extendPacket3 0xb5, extendPacket3 0xa, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x6b, extendPacket3 0xd, extendPacket3 0xa41⟩], [
      ⟨0, 1, extendPacket3 0x20f4⟩,
      ⟨0, 2, extendPacket3 0x657b⟩,
      ⟨0, 3, extendPacket3 0x181⟩,
      ⟨0, 4, extendPacket3 0x607f⟩,
      ⟨0, 5, extendPacket3 0x6001⟩,
      ⟨1, 2, extendPacket3 0x305⟩,
      ⟨1, 3, extendPacket3 0x1ff⟩,
      ⟨1, 4, extendPacket3 0x7e⟩,
      ⟨2, 3, extendPacket3 0x2e2f⟩,
      ⟨2, 4, extendPacket3 0x240f⟩,
      ⟨2, 5, extendPacket3 0x67f⟩,
      ⟨2, 6, extendPacket3 0x2850⟩,
      ⟨4, 5, extendPacket3 0x284⟩,
      ⟨4, 6, extendPacket3 0x8da⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xe, extendPacket3 0x37, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x46, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0xda, extendPacket3 0x55, extendPacket3 0x4b0⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x61, extendPacket3 0x606⟩,
      ⟨extendPacket3 0xcf, extendPacket3 0x1f, extendPacket3 0x891⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x2a, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0x7e⟩,
      ⟨0, 2, extendPacket3 0x62fb⟩,
      ⟨0, 3, extendPacket3 0x6001⟩,
      ⟨0, 4, extendPacket3 0x208a⟩,
      ⟨0, 5, extendPacket3 0x20f4⟩,
      ⟨0, 6, extendPacket3 0x282e⟩,
      ⟨1, 2, extendPacket3 0x284⟩,
      ⟨1, 4, extendPacket3 0x7e⟩,
      ⟨1, 5, extendPacket3 0x7e⟩,
      ⟨1, 6, extendPacket3 0x7e⟩,
      ⟨2, 3, extendPacket3 0x408b⟩,
      ⟨2, 4, extendPacket3 0xda0⟩,
      ⟨2, 5, extendPacket3 0x2fd0⟩,
      ⟨2, 6, extendPacket3 0x220e⟩,
      ⟨3, 4, extendPacket3 0x1ff⟩,
      ⟨3, 5, extendPacket3 0x1ff⟩,
      ⟨4, 6, extendPacket3 0x7e⟩,
      ⟨5, 6, extendPacket3 0x284⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x28, extendPacket3 0x14, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x23, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0xa0, extendPacket3 0x40, extendPacket3 0x1860⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x42, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x63, extendPacket3 0x9, extendPacket3 0x2442⟩], [
      ⟨0, 1, extendPacket3 0x208a⟩,
      ⟨0, 2, extendPacket3 0x4d55⟩,
      ⟨0, 3, extendPacket3 0x61fe⟩,
      ⟨0, 5, extendPacket3 0x2fa⟩,
      ⟨1, 5, extendPacket3 0x2fa⟩,
      ⟨1, 6, extendPacket3 0x7e⟩,
      ⟨2, 3, extendPacket3 0x440e⟩,
      ⟨2, 4, extendPacket3 0x1e00⟩,
      ⟨2, 5, extendPacket3 0xa20⟩,
      ⟨2, 6, extendPacket3 0x3051⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x31, extendPacket3 0x8, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0xd0, extendPacket3 0x30, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x52, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0xbd, extendPacket3 0xe, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0xc7, extendPacket3 0x1b, extendPacket3 0x1111⟩], [
      ⟨0, 1, extendPacket3 0x40f5⟩,
      ⟨0, 2, extendPacket3 0x5050⟩,
      ⟨0, 3, extendPacket3 0x181⟩,
      ⟨0, 4, extendPacket3 0x20f4⟩,
      ⟨1, 2, extendPacket3 0x37b⟩,
      ⟨1, 3, extendPacket3 0x7e⟩,
      ⟨1, 4, extendPacket3 0x208a⟩,
      ⟨1, 6, extendPacket3 0x8da⟩,
      ⟨2, 3, extendPacket3 0x601⟩,
      ⟨2, 4, extendPacket3 0x1e00⟩,
      ⟨2, 5, extendPacket3 0x1e00⟩,
      ⟨2, 6, extendPacket3 0x1801⟩,
      ⟨3, 4, extendPacket3 0x1ff⟩,
      ⟨4, 6, extendPacket3 0x8da⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xaa, extendPacket3 0x25, extendPacket3 0x186⟩,
      ⟨extendPacket3 0xd8, extendPacket3 0x34, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x65, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x43, extendPacket3 0x19, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x4b, extendPacket3 0x1d, extendPacket3 0x4803⟩], [
      ⟨0, 2, extendPacket3 0x208a⟩,
      ⟨0, 3, extendPacket3 0x6180⟩,
      ⟨0, 5, extendPacket3 0x6001⟩,
      ⟨0, 6, extendPacket3 0x208a⟩,
      ⟨2, 3, extendPacket3 0x1801⟩,
      ⟨2, 4, extendPacket3 0x1980⟩,
      ⟨2, 5, extendPacket3 0x1801⟩,
      ⟨2, 6, extendPacket3 0x3a0f⟩,
      ⟨5, 6, extendPacket3 0x284⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x39, extendPacket3 0xc, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0xdc, extendPacket3 0x66, extendPacket3 0x10a4⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x71, extendPacket3 0x4224⟩,
      ⟨extendPacket3 0x4d, extendPacket3 0x2e, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0xb3, extendPacket3 0x39, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0x6001⟩,
      ⟨0, 2, extendPacket3 0x4271⟩,
      ⟨0, 3, extendPacket3 0x6001⟩,
      ⟨0, 4, extendPacket3 0x6001⟩,
      ⟨0, 6, extendPacket3 0x68a5⟩,
      ⟨1, 2, extendPacket3 0x29d1⟩,
      ⟨1, 3, extendPacket3 0x181⟩,
      ⟨1, 6, extendPacket3 0x8a4⟩,
      ⟨2, 3, extendPacket3 0x32ab⟩,
      ⟨2, 4, extendPacket3 0x305⟩,
      ⟨2, 5, extendPacket3 0x2aaa⟩,
      ⟨2, 6, extendPacket3 0x32ab⟩,
      ⟨3, 4, extendPacket3 0x181⟩,
      ⟨4, 6, extendPacket3 0x8a4⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xc, extendPacket3 0x56, extendPacket3 0x780⟩,
      ⟨extendPacket3 0xd4, extendPacket3 0x62, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0xc1, extendPacket3 0x28, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0xc9, extendPacket3 0x2c, extendPacket3 0x20c1⟩], [
      ⟨0, 1, extendPacket3 0x6001⟩,
      ⟨0, 2, extendPacket3 0x2175⟩,
      ⟨0, 3, extendPacket3 0x6180⟩,
      ⟨0, 6, extendPacket3 0x6001⟩,
      ⟨1, 2, extendPacket3 0x181⟩,
      ⟨2, 3, extendPacket3 0x181⟩,
      ⟨2, 4, extendPacket3 0x780⟩,
      ⟨2, 5, extendPacket3 0x780⟩,
      ⟨2, 6, extendPacket3 0x181⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1259
