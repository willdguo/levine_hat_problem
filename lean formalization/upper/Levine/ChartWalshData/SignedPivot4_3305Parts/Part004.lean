import Levine.ChartWalshData.SignedPivot4_3305Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3305 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3305 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3305 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x8c0081005c006c], 7, ![
    ⟨extendPacket1 0x11006200190091, extendPacket1 0x554160022ac17441⟩,
    ⟨extendPacket1 0x62007400ea0062, extendPacket1 0x60027e083e826002⟩,
    ⟨extendPacket1 0xf4000800fc00fc, extendPacket1 0x5f087f8020882088⟩,
    ⟨extendPacket1 0x40004000c800c8, extendPacket1 0x604060458845884⟩,
    ⟨extendPacket1 0x200020002000a8, extendPacket1 0x60006000605ee0⟩,
    ⟨extendPacket1 0x500050005000d8, extendPacket1 0x610061006105890⟩,
    ⟨extendPacket1 0x88009100800080, extendPacket1 0x5e80744121002100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11000800190056, extendPacket1 0x100040001000e, extendPacket1 0x41412a800a411806⟩,
      ⟨extendPacket1 0xe5001e00160002, extendPacket1 0x500070006001a, extendPacket1 0xa41208a0a0a6006⟩,
      ⟨extendPacket1 0x87000a000f0024, extendPacket1 0x7001d00070024, extendPacket1 0x480308a2004b7800⟩,
      ⟨extendPacket1 0x13001c00190056, extendPacket1 0x1b001e0001000e, extendPacket1 0x30302a800000000⟩], [
      ⟨0, 1, extendPacket1 0x2c9e1a73613c⟩,
      ⟨0, 2, extendPacket1 0x660000002fd21d6⟩,
      ⟨0, 3, extendPacket1 0x4783208b31827168⟩,
      ⟨0, 4, extendPacket1 0x408b20ea00006180⟩,
      ⟨0, 5, extendPacket1 0x5002⟩,
      ⟨0, 6, extendPacket1 0x4fc00000000⟩,
      ⟨1, 2, extendPacket1 0x4b96000000004037⟩,
      ⟨1, 3, extendPacket1 0x408b3e8b00001801⟩,
      ⟨1, 4, extendPacket1 0x408b2afe0000210b⟩,
      ⟨1, 6, extendPacket1 0x66000000000⟩,
      ⟨2, 3, extendPacket1 0x601000029830834⟩,
      ⟨2, 4, extendPacket1 0x3950000000021d6⟩,
      ⟨2, 5, extendPacket1 0x2983⟩,
      ⟨3, 4, extendPacket1 0xdd⟩,
      ⟨3, 5, extendPacket1 0x888⟩,
      ⟨3, 6, extendPacket1 0x168800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2200160022000f, extendPacket1 0xa0003000a0007, extendPacket1 0x60060a0a06060483⟩,
      ⟨extendPacket1 0x230002002d002b, extendPacket1 0x230019000d0023, extendPacket1 0x1111222202850483⟩,
      ⟨extendPacket1 0x10014001b000f, extendPacket1 0x29001a001b0007, extendPacket1 0x1111282804830000⟩,
      ⟨extendPacket1 0x7200160022000f, extendPacket1 0x2a0003000a0007, extendPacket1 0x6006000000000000⟩], [
      ⟨0, 1, extendPacket1 0x10892c9e16070000⟩,
      ⟨0, 2, extendPacket1 0x2135423⟩,
      ⟨0, 3, extendPacket1 0x1781208b331e0000⟩,
      ⟨0, 4, extendPacket1 0x20ea008f0000⟩,
      ⟨0, 5, extendPacket1 0x468a000000000421⟩,
      ⟨0, 6, extendPacket1 0x4fc00000000⟩,
      ⟨1, 2, extendPacket1 0x395000000004037⟩,
      ⟨1, 3, extendPacket1 0x3e8b029c0000⟩,
      ⟨1, 4, extendPacket1 0x2afe04120000⟩,
      ⟨1, 5, extendPacket1 0x229e00000000210b⟩,
      ⟨1, 6, extendPacket1 0x66000000000⟩,
      ⟨2, 3, extendPacket1 0x601000021841801⟩,
      ⟨2, 5, extendPacket1 0x601000000002983⟩,
      ⟨3, 5, extendPacket1 0x29c000000000000⟩,
      ⟨3, 6, extendPacket1 0x168800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305
