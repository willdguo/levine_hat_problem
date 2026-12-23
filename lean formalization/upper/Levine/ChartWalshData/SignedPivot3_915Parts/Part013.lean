import Levine.ChartWalshData.SignedPivot3_915Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 7 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket9 0x31, extendPacket9 0x5601⟩,
    ⟨extendPacket9 0x52, extendPacket9 0x2232⟩,
    ⟨extendPacket9 0x44, extendPacket9 0x3c38⟩,
    ⟨extendPacket9 0x68, extendPacket9 0x3880⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x14⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x4440⟩,
    ⟨extendPacket9 0x60, extendPacket9 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket9 0x42, extendPacket9 0x12, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x41, extendPacket9 0x51, extendPacket9 0x1111⟩,
      ⟨extendPacket9 0x13, extendPacket9 0x53, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x5, extendPacket9 0x55, extendPacket9 0x528⟩,
      ⟨extendPacket9 0x18, extendPacket9 0x58, extendPacket9 0x780⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x5e, extendPacket9 0x198⟩], [
      ⟨0, 1, extendPacket9 0x3037⟩,
      ⟨0, 2, extendPacket9 0x1d48⟩,
      ⟨0, 3, extendPacket9 0x1d48⟩,
      ⟨1, 2, extendPacket9 0x8bc⟩,
      ⟨1, 3, extendPacket9 0xb95⟩,
      ⟨1, 6, extendPacket9 0x23a3⟩,
      ⟨2, 3, extendPacket9 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x52, extendPacket9 0x2, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x27, extendPacket9 0x7, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x22, extendPacket9 0x4242⟩,
      ⟨extendPacket9 0x4, extendPacket9 0x24, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0xf, extendPacket9 0x2f, extendPacket9 0x4b⟩], [
      ⟨0, 2, extendPacket9 0x888⟩,
      ⟨0, 3, extendPacket9 0x549⟩,
      ⟨0, 5, extendPacket9 0x4141⟩,
      ⟨1, 2, extendPacket9 0x2828⟩,
      ⟨1, 3, extendPacket9 0x1e⟩,
      ⟨1, 5, extendPacket9 0x23bd⟩,
      ⟨2, 3, extendPacket9 0x1e⟩,
      ⟨2, 5, extendPacket9 0x49d7⟩,
      ⟨3, 5, extendPacket9 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2c, extendPacket9 0xc, extendPacket9 0x4b0⟩,
      ⟨extendPacket9 0x6, extendPacket9 0x16, extendPacket9 0x1e⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x1b, extendPacket9 0x483⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x1d, extendPacket9 0x2d⟩], [
      ⟨0, 1, extendPacket9 0x563⟩,
      ⟨0, 2, extendPacket9 0x16dd⟩,
      ⟨0, 3, extendPacket9 0x138a⟩,
      ⟨0, 4, extendPacket9 0x654⟩,
      ⟨1, 2, extendPacket9 0xb8b⟩,
      ⟨1, 3, extendPacket9 0xb8b⟩,
      ⟨1, 4, extendPacket9 0x31d⟩,
      ⟨2, 3, extendPacket9 0x1089⟩,
      ⟨2, 4, extendPacket9 0x8a2⟩,
      ⟨3, 4, extendPacket9 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x19, extendPacket9 0x29, extendPacket9 0x20c1⟩,
      ⟨extendPacket9 0x50, extendPacket9 0x30, extendPacket9 0x4444⟩,
      ⟨extendPacket9 0x2, extendPacket9 0x32, extendPacket9 0x6600⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x39, extendPacket9 0x285⟩], [
      ⟨0, 1, extendPacket9 0x62c8⟩,
      ⟨0, 2, extendPacket9 0x4416⟩,
      ⟨0, 3, extendPacket9 0x64a⟩,
      ⟨0, 4, extendPacket9 0x557⟩,
      ⟨0, 5, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0xdc1⟩,
      ⟨1, 3, extendPacket9 0x281c⟩,
      ⟨1, 4, extendPacket9 0x20a0⟩,
      ⟨1, 5, extendPacket9 0x31d⟩,
      ⟨2, 4, extendPacket9 0x8a2⟩,
      ⟨2, 5, extendPacket9 0x4416⟩,
      ⟨3, 4, extendPacket9 0x896⟩,
      ⟨3, 5, extendPacket9 0x549⟩,
      ⟨4, 5, extendPacket9 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x3, extendPacket9 0x43, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x15, extendPacket9 0x45, extendPacket9 0x2409⟩,
      ⟨extendPacket9 0x8, extendPacket9 0x48, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x1e, extendPacket9 0x4e, extendPacket9 0x208a⟩], [
      ⟨0, 1, extendPacket9 0x25c3⟩,
      ⟨0, 2, extendPacket9 0x1e4b⟩,
      ⟨0, 3, extendPacket9 0x1d48⟩,
      ⟨0, 6, extendPacket9 0x138a⟩,
      ⟨1, 2, extendPacket9 0x64a⟩,
      ⟨1, 3, extendPacket9 0x208a⟩,
      ⟨1, 6, extendPacket9 0x31d⟩,
      ⟨2, 3, extendPacket9 0x1089⟩,
      ⟨2, 6, extendPacket9 0x1097⟩,
      ⟨3, 6, extendPacket9 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x11, extendPacket9 0x61, extendPacket9 0x4141⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x67, extendPacket9 0x4b4b⟩,
      ⟨extendPacket9 0x1a, extendPacket9 0x6a, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0xc, extendPacket9 0x6c, extendPacket9 0x2a8⟩], [
      ⟨0, 1, extendPacket9 0x470b⟩,
      ⟨0, 2, extendPacket9 0xb8b⟩,
      ⟨1, 2, extendPacket9 0xdeb⟩,
      ⟨1, 3, extendPacket9 0xb8b⟩,
      ⟨1, 5, extendPacket9 0x549⟩,
      ⟨1, 6, extendPacket9 0x549⟩,
      ⟨2, 3, extendPacket9 0x888⟩,
      ⟨2, 5, extendPacket9 0x4141⟩,
      ⟨2, 6, extendPacket9 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x16, extendPacket9 0x6, extendPacket9 0x140a⟩,
      ⟨extendPacket9 0xb, extendPacket9 0xb, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0xd, extendPacket9 0x1089⟩], [
      ⟨0, 1, extendPacket9 0x1097⟩,
      ⟨0, 2, extendPacket9 0x16dd⟩,
      ⟨0, 3, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0xb8b⟩,
      ⟨1, 3, extendPacket9 0xb8b⟩,
      ⟨2, 3, extendPacket9 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x17, extendPacket9 0x77, extendPacket9 0x348⟩,
      ⟨extendPacket9 0xa, extendPacket9 0x7a, extendPacket9 0x1e0⟩,
      ⟨extendPacket9 0x1c, extendPacket9 0x7c, extendPacket9 0x2a8⟩], [
      ⟨0, 2, extendPacket9 0x1d48⟩,
      ⟨0, 3, extendPacket9 0x1d48⟩,
      ⟨0, 5, extendPacket9 0x64a⟩,
      ⟨0, 6, extendPacket9 0x138a⟩,
      ⟨1, 2, extendPacket9 0xee8⟩,
      ⟨1, 3, extendPacket9 0x888⟩,
      ⟨1, 5, extendPacket9 0x31d⟩,
      ⟨1, 6, extendPacket9 0x654⟩,
      ⟨2, 3, extendPacket9 0x1089⟩,
      ⟨2, 5, extendPacket9 0x557⟩,
      ⟨2, 6, extendPacket9 0x1394⟩,
      ⟨3, 5, extendPacket9 0x549⟩,
      ⟨3, 6, extendPacket9 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x14, extendPacket9 0x34, extendPacket9 0x3048⟩,
      ⟨extendPacket9 0x1f, extendPacket9 0x3f, extendPacket9 0x3048⟩], [
      ⟨0, 1, extendPacket9 0x3554⟩,
      ⟨0, 2, extendPacket9 0x4c9e⟩,
      ⟨0, 3, extendPacket9 0x1d48⟩,
      ⟨0, 5, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0x888⟩,
      ⟨1, 3, extendPacket9 0x281c⟩,
      ⟨1, 5, extendPacket9 0x654⟩,
      ⟨2, 3, extendPacket9 0x1e⟩,
      ⟨2, 5, extendPacket9 0x4416⟩,
      ⟨3, 5, extendPacket9 0x549⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x21, extendPacket9 0x11, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x65, extendPacket9 0x15, extendPacket9 0x2d⟩,
      ⟨extendPacket9 0x78, extendPacket9 0x18, extendPacket9 0x2094⟩,
      ⟨extendPacket9 0x2a, extendPacket9 0x1a, extendPacket9 0x10a4⟩,
      ⟨extendPacket9 0x6e, extendPacket9 0x1e, extendPacket9 0x1e⟩,
      ⟨extendPacket9 0x5f, extendPacket9 0x1f, extendPacket9 0x6006⟩], [
      ⟨0, 1, extendPacket9 0x7176⟩,
      ⟨0, 2, extendPacket9 0x49c9⟩,
      ⟨0, 3, extendPacket9 0x5940⟩,
      ⟨0, 4, extendPacket9 0x1e⟩,
      ⟨1, 2, extendPacket9 0x2828⟩,
      ⟨1, 3, extendPacket9 0x8bc⟩,
      ⟨1, 4, extendPacket9 0x34⟩,
      ⟨2, 3, extendPacket9 0x1e⟩,
      ⟨2, 4, extendPacket9 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x1, extendPacket9 0x71, extendPacket9 0x1414⟩,
      ⟨extendPacket9 0x63, extendPacket9 0x3, extendPacket9 0x33⟩,
      ⟨extendPacket9 0x75, extendPacket9 0x5, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x4f, extendPacket9 0xf, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x54, extendPacket9 0x14, extendPacket9 0xc0c⟩], [
      ⟨0, 1, extendPacket9 0x1394⟩,
      ⟨0, 2, extendPacket9 0x52cb⟩,
      ⟨0, 3, extendPacket9 0x1801⟩,
      ⟨0, 4, extendPacket9 0x1394⟩,
      ⟨0, 5, extendPacket9 0x138a⟩,
      ⟨0, 6, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0xef6⟩,
      ⟨1, 3, extendPacket9 0x2802⟩,
      ⟨1, 4, extendPacket9 0x329⟩,
      ⟨1, 5, extendPacket9 0x31d⟩,
      ⟨1, 6, extendPacket9 0x654⟩,
      ⟨2, 4, extendPacket9 0x8bc⟩,
      ⟨2, 5, extendPacket9 0x4416⟩,
      ⟨2, 6, extendPacket9 0x1097⟩,
      ⟨4, 5, extendPacket9 0x1e⟩,
      ⟨4, 6, extendPacket9 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x44, extendPacket9 0x4, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x59, extendPacket9 0x9, extendPacket9 0x4c80⟩,
      ⟨extendPacket9 0x7e, extendPacket9 0xe, extendPacket9 0x208a⟩,
      ⟨extendPacket9 0x73, extendPacket9 0x13, extendPacket9 0x4422⟩], [
      ⟨0, 1, extendPacket9 0x4422⟩,
      ⟨0, 3, extendPacket9 0x4c80⟩,
      ⟨0, 4, extendPacket9 0x4408⟩,
      ⟨1, 2, extendPacket9 0x2a⟩,
      ⟨1, 3, extendPacket9 0x208a⟩,
      ⟨1, 4, extendPacket9 0x2a⟩,
      ⟨2, 3, extendPacket9 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x23, extendPacket9 0x23, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x56, extendPacket9 0x26, extendPacket9 0x4848⟩,
      ⟨extendPacket9 0x67, extendPacket9 0x27, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x28, extendPacket9 0x28, extendPacket9 0x7800⟩], [
      ⟨0, 1, extendPacket9 0x715c⟩,
      ⟨0, 2, extendPacket9 0x16dd⟩,
      ⟨0, 3, extendPacket9 0x4242⟩,
      ⟨0, 5, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0x303⟩,
      ⟨1, 3, extendPacket9 0x2b01⟩,
      ⟨1, 5, extendPacket9 0x31d⟩,
      ⟨2, 3, extendPacket9 0x1801⟩,
      ⟨2, 5, extendPacket9 0x4416⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 3 915 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915
