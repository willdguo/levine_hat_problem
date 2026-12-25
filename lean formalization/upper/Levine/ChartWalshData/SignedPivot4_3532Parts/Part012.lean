import Levine.ChartWalshData.SignedPivot4_3532Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 3532 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0x77], 7, ![
    ⟨extendPacket7 0x71, extendPacket7 0x5401⟩,
    ⟨extendPacket7 0x22, extendPacket7 0x6602⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x604⟩,
    ⟨extendPacket7 0x50, extendPacket7 0x130⟩,
    ⟨extendPacket7 0x60, extendPacket7 0x140⟩,
    ⟨extendPacket7 0xf4, extendPacket7 0x7f28⟩], [
    ⟨16, [
      ⟨extendPacket7 0x22, extendPacket7 0x2, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0x6, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0xa2, extendPacket7 0xa, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x25, extendPacket7 0xa41⟩,
      ⟨extendPacket7 0x86, extendPacket7 0x52, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x5a, extendPacket7 0xa14⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x6c, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x7b, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x1207⟩,
      ⟨0, 2, extendPacket7 0x1801⟩,
      ⟨0, 3, extendPacket7 0x1089⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨0, 6, extendPacket7 0x1089⟩,
      ⟨1, 2, extendPacket7 0x1fd8⟩,
      ⟨1, 3, extendPacket7 0x6600⟩,
      ⟨1, 4, extendPacket7 0x36e⟩,
      ⟨1, 5, extendPacket7 0x557⟩,
      ⟨1, 6, extendPacket7 0x4b7⟩,
      ⟨2, 3, extendPacket7 0x19d9⟩,
      ⟨2, 4, extendPacket7 0x36e⟩,
      ⟨2, 5, extendPacket7 0xbde⟩,
      ⟨2, 6, extendPacket7 0x2b6⟩,
      ⟨3, 4, extendPacket7 0x356⟩,
      ⟨3, 5, extendPacket7 0x1d8⟩,
      ⟨3, 6, extendPacket7 0x28e⟩,
      ⟨4, 5, extendPacket7 0x1e0⟩,
      ⟨5, 6, extendPacket7 0x36e⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x53, extendPacket7 0x3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x4, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x4141⟩,
      ⟨extendPacket7 0x12, extendPacket7 0x32, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x36, extendPacket7 0x8a2⟩], [
      ⟨0, 1, extendPacket7 0x7407⟩,
      ⟨0, 2, extendPacket7 0x1406⟩,
      ⟨0, 4, extendPacket7 0x4404⟩,
      ⟨0, 5, extendPacket7 0x557⟩,
      ⟨1, 2, extendPacket7 0xddf⟩,
      ⟨1, 4, extendPacket7 0x268b⟩,
      ⟨1, 5, extendPacket7 0x2753⟩,
      ⟨2, 4, extendPacket7 0xbe6⟩,
      ⟨2, 5, extendPacket7 0x888⟩,
      ⟨4, 5, extendPacket7 0x1e0⟩,
      ⟨5, 6, extendPacket7 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf1, extendPacket7 0x9, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x68, extendPacket7 0x24, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x49, extendPacket7 0x2805⟩], [
      ⟨0, 1, extendPacket7 0x2204⟩,
      ⟨0, 2, extendPacket7 0x5952⟩,
      ⟨0, 3, extendPacket7 0x1688⟩,
      ⟨0, 4, extendPacket7 0x1e0⟩,
      ⟨0, 5, extendPacket7 0x5002⟩,
      ⟨0, 6, extendPacket7 0x4b7⟩,
      ⟨1, 2, extendPacket7 0x2204⟩,
      ⟨1, 3, extendPacket7 0x6600⟩,
      ⟨1, 5, extendPacket7 0x2204⟩,
      ⟨1, 6, extendPacket7 0x2405⟩,
      ⟨2, 3, extendPacket7 0x950⟩,
      ⟨2, 5, extendPacket7 0xa06⟩,
      ⟨2, 6, extendPacket7 0xa06⟩,
      ⟨3, 4, extendPacket7 0x1e0⟩,
      ⟨3, 6, extendPacket7 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3, extendPacket7 0x13, extendPacket7 0x33⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x17, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x1688⟩,
      ⟨0, 2, extendPacket7 0x601⟩,
      ⟨1, 2, extendPacket7 0x1406⟩,
      ⟨2, 4, extendPacket7 0x38⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x63, extendPacket7 0x33, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x6b, extendPacket7 0x37, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x1688⟩,
      ⟨0, 2, extendPacket7 0x601⟩,
      ⟨1, 2, extendPacket7 0x1406⟩,
      ⟨2, 4, extendPacket7 0x38⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xd, extendPacket7 0x4d, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x65, extendPacket7 0x69, extendPacket7 0x2d⟩], [
      ⟨0, 2, extendPacket7 0x601⟩,
      ⟨0, 3, extendPacket7 0x1688⟩,
      ⟨0, 5, extendPacket7 0x48f⟩,
      ⟨1, 2, extendPacket7 0x601⟩,
      ⟨1, 3, extendPacket7 0x601⟩,
      ⟨1, 5, extendPacket7 0x601⟩,
      ⟨2, 3, extendPacket7 0x1207⟩,
      ⟨2, 6, extendPacket7 0x38⟩,
      ⟨3, 5, extendPacket7 0x28e⟩,
      ⟨5, 6, extendPacket7 0x38⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x4a, extendPacket7 0x26, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0xac, extendPacket7 0x54, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x6e, extendPacket7 0x7e, extendPacket7 0x2094⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x7f, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x88, extendPacket7 0xc, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0xf9, extendPacket7 0xd, extendPacket7 0x2805⟩], [
      ⟨0, 1, extendPacket7 0x268b⟩,
      ⟨0, 2, extendPacket7 0x950⟩,
      ⟨0, 3, extendPacket7 0x28e⟩,
      ⟨0, 4, extendPacket7 0x48f⟩,
      ⟨0, 5, extendPacket7 0x1151⟩,
      ⟨0, 6, extendPacket7 0x48f⟩,
      ⟨1, 2, extendPacket7 0x1151⟩,
      ⟨1, 3, extendPacket7 0x28e⟩,
      ⟨1, 4, extendPacket7 0x2753⟩,
      ⟨1, 5, extendPacket7 0x2204⟩,
      ⟨1, 6, extendPacket7 0x268b⟩,
      ⟨2, 3, extendPacket7 0x1151⟩,
      ⟨3, 4, extendPacket7 0x356⟩,
      ⟨3, 5, extendPacket7 0x356⟩,
      ⟨3, 6, extendPacket7 0x28e⟩,
      ⟨4, 5, extendPacket7 0x1d8⟩,
      ⟨5, 6, extendPacket7 0x1d8⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xe, extendPacket7 0x5e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x68, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x6d, extendPacket7 0x6d, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x66, extendPacket7 0x7a, extendPacket7 0xc0c⟩,
      ⟨extendPacket7 0x5b, extendPacket7 0x7, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x48f⟩,
      ⟨0, 2, extendPacket7 0x1d8⟩,
      ⟨0, 3, extendPacket7 0x48f⟩,
      ⟨0, 4, extendPacket7 0x1e0⟩,
      ⟨0, 5, extendPacket7 0x48f⟩,
      ⟨0, 6, extendPacket7 0x48f⟩,
      ⟨1, 2, extendPacket7 0x2d55⟩,
      ⟨1, 3, extendPacket7 0x28e⟩,
      ⟨1, 4, extendPacket7 0x276b⟩,
      ⟨1, 5, extendPacket7 0x2204⟩,
      ⟨1, 6, extendPacket7 0x2b6⟩,
      ⟨2, 3, extendPacket7 0x28e⟩,
      ⟨2, 4, extendPacket7 0x888⟩,
      ⟨2, 6, extendPacket7 0x2b6⟩,
      ⟨3, 4, extendPacket7 0x28e⟩,
      ⟨5, 6, extendPacket7 0x28e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
