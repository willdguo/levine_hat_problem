import Levine.ChartWalshData.SignedPivot3_514Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x220021], 6, ![
    ⟨extendPacket2 0x110052, extendPacket2 0x55410c72⟩,
    ⟨extendPacket2 0x40004, extendPacket2 0x78787878⟩,
    ⟨extendPacket2 0x480048, extendPacket2 0x15801580⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x140014⟩,
    ⟨extendPacket2 0x720031, extendPacket2 0xd325401⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x6a006a00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x10004, extendPacket2 0x90002, extendPacket2 0x41415050⟩,
      ⟨extendPacket2 0x14000a, extendPacket2 0xa000d, extendPacket2 0x30480066⟩,
      ⟨extendPacket2 0x50021, extendPacket2 0xb0018, extendPacket2 0x2d1414⟩,
      ⟨extendPacket2 0x2a0012, extendPacket2 0x1c0021, extendPacket2 0x10a44422⟩,
      ⟨extendPacket2 0x80004, extendPacket2 0x240002, extendPacket2 0x61800000⟩], [
      ⟨0, 1, extendPacket2 0x43e97e55⟩,
      ⟨0, 2, extendPacket2 0x4240007e⟩,
      ⟨0, 3, extendPacket2 0x425e04d7⟩,
      ⟨0, 4, extendPacket2 0x11141414⟩,
      ⟨0, 5, extendPacket2 0x2cab⟩,
      ⟨1, 2, extendPacket2 0x33610000⟩,
      ⟨1, 3, extendPacket2 0x227510a3⟩,
      ⟨1, 4, extendPacket2 0x341414⟩,
      ⟨1, 5, extendPacket2 0x60014803⟩,
      ⟨2, 3, extendPacket2 0x19d001e⟩,
      ⟨2, 4, extendPacket2 0x19d0000⟩,
      ⟨2, 5, extendPacket2 0x1830000⟩,
      ⟨3, 4, extendPacket2 0x34001e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110014, extendPacket2 0x1000a, extendPacket2 0x14417800⟩,
      ⟨extendPacket2 0x4000e, extendPacket2 0x2000f, extendPacket2 0x18606180⟩,
      ⟨extendPacket2 0x2b0016, extendPacket2 0x150023, extendPacket2 0xc211e00⟩,
      ⟨extendPacket2 0x110008, extendPacket2 0x10024, extendPacket2 0x780⟩], [
      ⟨0, 1, extendPacket2 0xbf44c80⟩,
      ⟨0, 2, extendPacket2 0x14431f80⟩,
      ⟨0, 3, extendPacket2 0xa20⟩,
      ⟨0, 4, extendPacket2 0x49d0000⟩,
      ⟨0, 5, extendPacket2 0x2208⟩,
      ⟨1, 2, extendPacket2 0x1b636181⟩,
      ⟨1, 3, extendPacket2 0x10a3⟩,
      ⟨1, 4, extendPacket2 0xa200000⟩,
      ⟨1, 5, extendPacket2 0x1a83⟩,
      ⟨2, 3, extendPacket2 0x180⟩,
      ⟨2, 5, extendPacket2 0xb8a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x150025, extendPacket2 0x3001a, extendPacket2 0x24092424⟩,
      ⟨extendPacket2 0x2f000c, extendPacket2 0x170026, extendPacket2 0x24090660⟩,
      ⟨extendPacket2 0x150002, extendPacket2 0x30029, extendPacket2 0x2244⟩], [
      ⟨0, 1, extendPacket2 0x11140054⟩,
      ⟨0, 2, extendPacket2 0x14431e60⟩,
      ⟨0, 3, extendPacket2 0xedd⟩,
      ⟨0, 4, extendPacket2 0x49d1420⟩,
      ⟨0, 5, extendPacket2 0x26a1⟩,
      ⟨1, 2, extendPacket2 0x334b0000⟩,
      ⟨1, 3, extendPacket2 0x34⟩,
      ⟨1, 4, extendPacket2 0x22082216⟩,
      ⟨1, 5, extendPacket2 0x2216⟩,
      ⟨2, 5, extendPacket2 0xa0a⟩,
      ⟨3, 4, extendPacket2 0x1e⟩,
      ⟨3, 5, extendPacket2 0xa14⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc001a, extendPacket2 0x260005, extendPacket2 0x2a808a2⟩,
      ⟨extendPacket2 0x1d002b, extendPacket2 0x270015, extendPacket2 0x2a808a2⟩], [
      ⟨0, 1, extendPacket2 0x1b2a0000⟩,
      ⟨0, 2, extendPacket2 0x10c01414⟩,
      ⟨0, 4, extendPacket2 0x1e2a⟩,
      ⟨0, 5, extendPacket2 0xa0a0000⟩,
      ⟨1, 2, extendPacket2 0x11434217⟩,
      ⟨2, 4, extendPacket2 0x468a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x19001e, extendPacket2 0x250007, extendPacket2 0x2a80208a⟩,
      ⟨extendPacket2 0x18002f, extendPacket2 0x2c0017, extendPacket2 0x2a80208a⟩], [
      ⟨0, 1, extendPacket2 0x33020000⟩,
      ⟨0, 2, extendPacket2 0x10c01414⟩,
      ⟨0, 3, extendPacket2 0x1ca0000⟩,
      ⟨0, 4, extendPacket2 0x140a⟩,
      ⟨0, 5, extendPacket2 0xa0a0000⟩,
      ⟨1, 2, extendPacket2 0x11434217⟩,
      ⟨1, 3, extendPacket2 0x22410000⟩,
      ⟨1, 4, extendPacket2 0x2208⟩,
      ⟨2, 3, extendPacket2 0x1830000⟩,
      ⟨2, 4, extendPacket2 0x468a⟩,
      ⟨3, 5, extendPacket2 0xa0a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 514 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 514 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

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

end Levine.ChartWalshPrice.SignedPivot3_514
