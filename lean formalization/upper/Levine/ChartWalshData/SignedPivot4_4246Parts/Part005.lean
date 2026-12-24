import Levine.ChartWalshData.SignedPivot4_4246Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4246 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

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

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0xb1, extendPacket2 0x1001⟩,
    ⟨extendPacket2 0xd2, extendPacket2 0x2012⟩,
    ⟨extendPacket2 0x44, extendPacket2 0x7a18⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x3b80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x140⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x320⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x13, extendPacket2 0x53, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0xbc, extendPacket2 0x5c, extendPacket2 0x4224⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x5d, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0xb5, extendPacket2 0x65, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x6a, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0x8c, extendPacket2 0x6c, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x86, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x88, extendPacket2 0x6600⟩], [
      ⟨0, 1, extendPacket2 0x301d⟩,
      ⟨0, 2, extendPacket2 0x1097⟩,
      ⟨0, 3, extendPacket2 0x1169⟩,
      ⟨0, 4, extendPacket2 0x1e⟩,
      ⟨0, 5, extendPacket2 0x1e0⟩,
      ⟨0, 6, extendPacket2 0x1e0⟩,
      ⟨1, 2, extendPacket2 0x740b⟩,
      ⟨1, 3, extendPacket2 0x1e⟩,
      ⟨1, 5, extendPacket2 0x1e⟩,
      ⟨1, 6, extendPacket2 0x208a⟩,
      ⟨1, 7, extendPacket2 0x6482⟩,
      ⟨2, 3, extendPacket2 0x6562⟩,
      ⟨2, 4, extendPacket2 0x662a⟩,
      ⟨2, 5, extendPacket2 0x1097⟩,
      ⟨2, 6, extendPacket2 0x57c9⟩,
      ⟨2, 7, extendPacket2 0x5629⟩,
      ⟨3, 5, extendPacket2 0x348⟩,
      ⟨3, 7, extendPacket2 0x4408⟩,
      ⟨4, 6, extendPacket2 0x1e0⟩,
      ⟨5, 6, extendPacket2 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xbf, extendPacket2 0x1f, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0xb6, extendPacket2 0x26, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x27, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x8f, extendPacket2 0x2f, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0xb2, extendPacket2 0x42, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x44, extendPacket2 0x1818⟩], [
      ⟨0, 1, extendPacket2 0x208a⟩,
      ⟨0, 2, extendPacket2 0x46a0⟩,
      ⟨0, 3, extendPacket2 0x1221⟩,
      ⟨0, 5, extendPacket2 0x1e0⟩,
      ⟨1, 2, extendPacket2 0x181f⟩,
      ⟨1, 4, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0x2094⟩,
      ⟨1, 6, extendPacket2 0x208a⟩,
      ⟨2, 3, extendPacket2 0x662a⟩,
      ⟨2, 4, extendPacket2 0x662a⟩,
      ⟨2, 5, extendPacket2 0x5c17⟩,
      ⟨2, 6, extendPacket2 0x1b49⟩,
      ⟨3, 4, extendPacket2 0x348⟩,
      ⟨3, 6, extendPacket2 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xcc, extendPacket2 0xc, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x86, extendPacket2 0x16, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x19, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0xdc, extendPacket2 0x1c, extendPacket2 0x408c⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x1e, extendPacket2 0x6180⟩], [
      ⟨0, 1, extendPacket2 0x2094⟩,
      ⟨0, 2, extendPacket2 0x896⟩,
      ⟨0, 3, extendPacket2 0x2a8⟩,
      ⟨1, 2, extendPacket2 0x4c80⟩,
      ⟨1, 3, extendPacket2 0x23dc⟩,
      ⟨1, 4, extendPacket2 0x2094⟩,
      ⟨2, 3, extendPacket2 0x2ab4⟩,
      ⟨2, 4, extendPacket2 0x208a⟩,
      ⟨3, 4, extendPacket2 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x19, extendPacket2 0x29, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x81, extendPacket2 0x31, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x37, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0xb8, extendPacket2 0x38, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x4d, extendPacket2 0x4209⟩], [
      ⟨0, 1, extendPacket2 0x2094⟩,
      ⟨0, 2, extendPacket2 0x1097⟩,
      ⟨0, 3, extendPacket2 0x1089⟩,
      ⟨0, 4, extendPacket2 0x1097⟩,
      ⟨0, 5, extendPacket2 0x1089⟩,
      ⟨0, 6, extendPacket2 0x1089⟩,
      ⟨1, 2, extendPacket2 0x4e28⟩,
      ⟨1, 3, extendPacket2 0x348⟩,
      ⟨1, 5, extendPacket2 0x1e0⟩,
      ⟨2, 3, extendPacket2 0x5c09⟩,
      ⟨2, 4, extendPacket2 0x7e2b⟩,
      ⟨2, 5, extendPacket2 0x57c9⟩,
      ⟨2, 6, extendPacket2 0x57c9⟩,
      ⟨3, 4, extendPacket2 0x2b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x23, extendPacket2 0x63, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0x82, extendPacket2 0x72, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x7a, extendPacket2 0x1e0⟩,
      ⟨extendPacket2 0xb9, extendPacket2 0x89, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x91, extendPacket2 0x1414⟩], [
      ⟨0, 1, extendPacket2 0x1e⟩,
      ⟨0, 3, extendPacket2 0x1e0⟩,
      ⟨0, 4, extendPacket2 0x1e⟩,
      ⟨1, 2, extendPacket2 0x1221⟩,
      ⟨1, 3, extendPacket2 0x1e0⟩,
      ⟨1, 4, extendPacket2 0x1e⟩,
      ⟨2, 3, extendPacket2 0x4740⟩,
      ⟨2, 4, extendPacket2 0x5481⟩,
      ⟨2, 5, extendPacket2 0x1221⟩,
      ⟨2, 6, extendPacket2 0x13c1⟩,
      ⟨2, 7, extendPacket2 0x1221⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 5, extendPacket2 0x1e0⟩,
      ⟨3, 6, extendPacket2 0x1e0⟩,
      ⟨3, 7, extendPacket2 0x45e8⟩,
      ⟨4, 5, extendPacket2 0x1e⟩,
      ⟨4, 6, extendPacket2 0x1e⟩,
      ⟨4, 7, extendPacket2 0x4416⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x63, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x7, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0x88, extendPacket2 0x8, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x410a⟩], [
      ⟨0, 1, extendPacket2 0x208a⟩,
      ⟨0, 2, extendPacket2 0x5629⟩,
      ⟨1, 2, extendPacket2 0x3003⟩,
      ⟨1, 3, extendPacket2 0x356⟩,
      ⟨2, 3, extendPacket2 0x775d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9, extendPacket2 0x39, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0xd1, extendPacket2 0x41, extendPacket2 0x1221⟩,
      ⟨extendPacket2 0x8b, extendPacket2 0x4b, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x5a, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x1097⟩,
      ⟨0, 2, extendPacket2 0xa20⟩,
      ⟨0, 3, extendPacket2 0x1221⟩,
      ⟨0, 4, extendPacket2 0x1e⟩,
      ⟨1, 2, extendPacket2 0xa20⟩,
      ⟨1, 3, extendPacket2 0x348⟩,
      ⟨1, 4, extendPacket2 0x1e⟩,
      ⟨1, 6, extendPacket2 0x1e0⟩,
      ⟨2, 4, extendPacket2 0x1221⟩,
      ⟨2, 5, extendPacket2 0xa20⟩,
      ⟨3, 6, extendPacket2 0xa20⟩,
      ⟨4, 5, extendPacket2 0x1e⟩,
      ⟨4, 6, extendPacket2 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2e, extendPacket2 0x3e, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x43, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x85, extendPacket2 0x55, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x64, extendPacket2 0x1818⟩], [
      ⟨0, 1, extendPacket2 0x1097⟩,
      ⟨0, 2, extendPacket2 0x1801⟩,
      ⟨0, 4, extendPacket2 0x1097⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 3, extendPacket2 0x1e⟩,
      ⟨1, 4, extendPacket2 0x1e⟩,
      ⟨1, 5, extendPacket2 0x1e⟩,
      ⟨1, 6, extendPacket2 0x1e⟩,
      ⟨2, 3, extendPacket2 0x1e⟩,
      ⟨2, 4, extendPacket2 0x388b⟩,
      ⟨2, 5, extendPacket2 0x1801⟩,
      ⟨2, 6, extendPacket2 0x1e⟩,
      ⟨3, 4, extendPacket2 0x1e⟩,
      ⟨4, 5, extendPacket2 0x1e⟩,
      ⟨4, 6, extendPacket2 0x1e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4246 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246
