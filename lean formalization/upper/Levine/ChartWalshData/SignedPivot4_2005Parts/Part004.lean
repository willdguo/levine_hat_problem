import Levine.ChartWalshData.SignedPivot4_2005Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2005 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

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

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x140094], 7, ![
    ⟨extendPacket1 0x8100b1, extendPacket1 0x77117721⟩,
    ⟨extendPacket1 0x620062, extendPacket1 0x67026702⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0xc00020, extendPacket1 0x23040024⟩,
    ⟨extendPacket1 0x740074, extendPacket1 0x79087908⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x1400140⟩,
    ⟨extendPacket1 0xe000d0, extendPacket1 0x23202310⟩], [
    ⟨16, [
      ⟨extendPacket1 0x89004a, extendPacket1 0x5000e, extendPacket1 0x8911806⟩,
      ⟨extendPacket1 0x490036, extendPacket1 0xd001a, extendPacket1 0x2850c0c⟩,
      ⟨extendPacket1 0x22002a, extendPacket1 0x220026, extendPacket1 0x424210c2⟩,
      ⟨extendPacket1 0x1003c, extendPacket1 0x290034, extendPacket1 0x5504c8⟩,
      ⟨extendPacket1 0x34004a, extendPacket1 0x30000e, extendPacket1 0x48480000⟩,
      ⟨extendPacket1 0x17004a, extendPacket1 0x3b000e, extendPacket1 0x4b0000⟩], [
      ⟨0, 1, extendPacket1 0x43c30558⟩,
      ⟨0, 2, extendPacket1 0xa3e0c2e⟩,
      ⟨0, 3, extendPacket1 0x359140a⟩,
      ⟨0, 4, extendPacket1 0x408b0976⟩,
      ⟨0, 5, extendPacket1 0x2b6140a⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 3, extendPacket1 0x48301db⟩,
      ⟨1, 4, extendPacket1 0x1ef0888⟩,
      ⟨1, 5, extendPacket1 0x1db⟩,
      ⟨2, 3, extendPacket1 0xde40025⟩,
      ⟨2, 4, extendPacket1 0x9670888⟩,
      ⟨2, 5, extendPacket1 0xa2f0000⟩,
      ⟨3, 4, extendPacket1 0x88801fe⟩,
      ⟨3, 5, extendPacket1 0x2a70000⟩,
      ⟨4, 5, extendPacket1 0x1db⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2b0022, extendPacket1 0xf0022, extendPacket1 0x4836600⟩,
      ⟨extendPacket1 0x3d0002, extendPacket1 0x1d002a, extendPacket1 0x10890660⟩,
      ⟨extendPacket1 0x2a0034, extendPacket1 0x260030, extendPacket1 0x10c24848⟩,
      ⟨extendPacket1 0x3c0014, extendPacket1 0x340038, extendPacket1 0x4c82828⟩], [
      ⟨0, 1, extendPacket1 0x48370bc⟩,
      ⟨0, 3, extendPacket1 0x140a2750⟩,
      ⟨0, 4, extendPacket1 0x16ad62a6⟩,
      ⟨0, 5, extendPacket1 0x140a0000⟩,
      ⟨1, 2, extendPacket1 0x18011801⟩,
      ⟨1, 3, extendPacket1 0x4830000⟩,
      ⟨1, 4, extendPacket1 0xbc00bc0⟩,
      ⟨1, 5, extendPacket1 0x1ef0348⟩,
      ⟨2, 3, extendPacket1 0xc0b0953⟩,
      ⟨2, 5, extendPacket1 0xa1b⟩,
      ⟨3, 4, extendPacket1 0x88801db⟩,
      ⟨3, 5, extendPacket1 0x1db⟩,
      ⟨4, 5, extendPacket1 0x1ef0953⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008, extendPacket1 0x40004, extendPacket1 0x2a802a80⟩,
      ⟨extendPacket1 0x160016, extendPacket1 0x120012, extendPacket1 0xa0a0a0a⟩,
      ⟨extendPacket1 0x1e001e, extendPacket1 0x160016, extendPacket1 0x208a208a⟩], [
      ⟨0, 1, extendPacket1 0x22082208⟩,
      ⟨0, 2, extendPacket1 0x3480348⟩,
      ⟨0, 4, extendPacket1 0x21402140⟩,
      ⟨1, 2, extendPacket1 0x1ef01db⟩,
      ⟨1, 4, extendPacket1 0xbc00bc0⟩,
      ⟨2, 4, extendPacket1 0x8880888⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x410042, extendPacket1 0x9000a, extendPacket1 0x14140606⟩,
      ⟨extendPacket1 0x230028, extendPacket1 0xb000c, extendPacket1 0x11110780⟩,
      ⟨extendPacket1 0x35003e, extendPacket1 0x19001e, extendPacket1 0x5050186⟩], [
      ⟨0, 1, extendPacket1 0x110610⟩,
      ⟨0, 2, extendPacket1 0xf66⟩,
      ⟨0, 4, extendPacket1 0x4830976⟩,
      ⟨1, 2, extendPacket1 0x180101db⟩,
      ⟨1, 4, extendPacket1 0xbc00293⟩,
      ⟨2, 3, extendPacket1 0x25⟩,
      ⟨2, 4, extendPacket1 0x293⟩,
      ⟨3, 4, extendPacket1 0x2a70025⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2005 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2005 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005
