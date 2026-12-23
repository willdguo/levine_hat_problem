import Levine.ChartWalshData.SignedPivot3_340Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 340 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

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

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket4 0x51, extendPacket4 0x4241⟩,
    ⟨extendPacket4 0x32, extendPacket4 0x6612⟩,
    ⟨extendPacket4 0x24, extendPacket4 0x7818⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6880⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2, extendPacket4 0x32, extendPacket4 0x4224⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x34, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x39, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x3b, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x3d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x2389⟩,
      ⟨0, 2, extendPacket4 0x31d⟩,
      ⟨0, 3, extendPacket4 0x4b00⟩,
      ⟨0, 4, extendPacket4 0x1e⟩,
      ⟨1, 2, extendPacket4 0xb95⟩,
      ⟨1, 3, extendPacket4 0x888⟩,
      ⟨1, 4, extendPacket4 0x2094⟩,
      ⟨2, 3, extendPacket4 0x281c⟩,
      ⟨2, 4, extendPacket4 0x2094⟩,
      ⟨3, 4, extendPacket4 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2c, extendPacket4 0x4c, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x4e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x51, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x55, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x57, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x6001⟩,
      ⟨0, 2, extendPacket4 0x4b1e⟩,
      ⟨0, 3, extendPacket4 0x4b00⟩,
      ⟨0, 4, extendPacket4 0x4388⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x2389⟩,
      ⟨1, 4, extendPacket4 0x2389⟩,
      ⟨2, 3, extendPacket4 0x1e⟩,
      ⟨2, 4, extendPacket4 0x1e⟩,
      ⟨2, 6, extendPacket4 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x9, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x12, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x1d, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x20eb⟩,
      ⟨0, 2, extendPacket4 0x8f7⟩,
      ⟨0, 3, extendPacket4 0x4b00⟩,
      ⟨0, 4, extendPacket4 0x7f⟩,
      ⟨1, 2, extendPacket4 0x601f⟩,
      ⟨1, 3, extendPacket4 0x303⟩,
      ⟨1, 4, extendPacket4 0x2094⟩,
      ⟨2, 3, extendPacket4 0x2094⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨3, 4, extendPacket4 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x24, extendPacket4 0x4, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0xb, extendPacket4 0xc12⟩], [
      ⟨0, 1, extendPacket4 0x502⟩,
      ⟨0, 2, extendPacket4 0x896⟩,
      ⟨1, 2, extendPacket4 0x349e⟩,
      ⟨1, 3, extendPacket4 0x2d1e⟩,
      ⟨2, 3, extendPacket4 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x16, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x19, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x61f⟩,
      ⟨0, 2, extendPacket4 0x303⟩,
      ⟨0, 4, extendPacket4 0x31d⟩,
      ⟨1, 2, extendPacket4 0x2094⟩,
      ⟨1, 3, extendPacket4 0x268b⟩,
      ⟨1, 4, extendPacket4 0x61f⟩,
      ⟨2, 3, extendPacket4 0x2094⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨3, 4, extendPacket4 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x12, extendPacket4 0x22, extendPacket4 0x2442⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x24, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0xc12⟩], [
      ⟨0, 1, extendPacket4 0x45f6⟩,
      ⟨0, 2, extendPacket4 0x4862⟩,
      ⟨1, 2, extendPacket4 0x4095⟩,
      ⟨1, 3, extendPacket4 0x2d1e⟩,
      ⟨2, 3, extendPacket4 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x26, extendPacket4 0x36, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x43, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x47, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x4396⟩,
      ⟨0, 2, extendPacket4 0x481d⟩,
      ⟨1, 2, extendPacket4 0x5183⟩,
      ⟨1, 4, extendPacket4 0x303⟩,
      ⟨1, 5, extendPacket4 0x303⟩,
      ⟨1, 6, extendPacket4 0x120b⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0x888⟩,
      ⟨2, 6, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d, extendPacket4 0x2d, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x4095⟩,
      ⟨0, 2, extendPacket4 0x4396⟩,
      ⟨1, 2, extendPacket4 0x5a08⟩,
      ⟨1, 3, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x41, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x48, extendPacket4 0x5500⟩], [
      ⟨0, 2, extendPacket4 0x1980⟩,
      ⟨0, 3, extendPacket4 0x4b00⟩,
      ⟨0, 6, extendPacket4 0x502⟩,
      ⟨1, 3, extendPacket4 0x51c⟩,
      ⟨2, 3, extendPacket4 0x1116⟩,
      ⟨3, 6, extendPacket4 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0x58, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x5e, extendPacket4 0x6180⟩], [
      ⟨1, 2, extendPacket4 0x5280⟩,
      ⟨1, 3, extendPacket4 0x2094⟩,
      ⟨1, 6, extendPacket4 0x1108⟩,
      ⟨2, 3, extendPacket4 0x2094⟩,
      ⟨2, 6, extendPacket4 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x65, extendPacket4 0x2121⟩], [
      ⟨0, 1, extendPacket4 0x61⟩,
      ⟨0, 2, extendPacket4 0x61⟩,
      ⟨1, 2, extendPacket4 0x3281⟩,
      ⟨1, 5, extendPacket4 0x61⟩,
      ⟨1, 6, extendPacket4 0x1108⟩,
      ⟨2, 5, extendPacket4 0x61⟩,
      ⟨2, 6, extendPacket4 0x303⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 340 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 340 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340
