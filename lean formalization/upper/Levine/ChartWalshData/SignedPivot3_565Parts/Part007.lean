import Levine.ChartWalshData.SignedPivot3_565Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x2b0026], 6, ![
    ⟨extendPacket4 0x190011, extendPacket4 0x2ac15541⟩,
    ⟨extendPacket4 0x7c0062, extendPacket4 0x22884302⟩,
    ⟨extendPacket4 0x620008, extendPacket4 0x43027f80⟩,
    ⟨extendPacket4 0x280010, extendPacket4 0x7ec40014⟩,
    ⟨extendPacket4 0x380074, extendPacket4 0x7ed05d08⟩,
    ⟨extendPacket4 0x400040, extendPacket4 0x24202420⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3c0001, extendPacket4 0x220009, extendPacket4 0x2a84114⟩,
      ⟨extendPacket4 0xa0018, extendPacket4 0x2c000c, extendPacket4 0x11226180⟩,
      ⟨extendPacket4 0x13001e, extendPacket4 0x2d0016, extendPacket4 0x303208a⟩,
      ⟨extendPacket4 0x1d0006, extendPacket4 0x33001a, extendPacket4 0x1089001e⟩], [
      ⟨0, 1, extendPacket4 0x9d0000⟩,
      ⟨0, 2, extendPacket4 0x19f4100⟩,
      ⟨0, 3, extendPacket4 0x32630014⟩,
      ⟨0, 4, extendPacket4 0x4610000⟩,
      ⟨0, 5, extendPacket4 0x245c0000⟩,
      ⟨1, 2, extendPacket4 0x42942582⟩,
      ⟨1, 3, extendPacket4 0x5463019f⟩,
      ⟨1, 4, extendPacket4 0xc807a0⟩,
      ⟨1, 5, extendPacket4 0x4340000⟩,
      ⟨2, 3, extendPacket4 0x142020a0⟩,
      ⟨2, 4, extendPacket4 0x23a9⟩,
      ⟨2, 5, extendPacket4 0x4340000⟩,
      ⟨3, 4, extendPacket4 0x1041019f⟩,
      ⟨3, 5, extendPacket4 0x20680000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x190011, extendPacket4 0x10001, extendPacket4 0x20c14141⟩,
      ⟨extendPacket4 0x1e0019, extendPacket4 0x60005, extendPacket4 0x208a0a41⟩,
      ⟨extendPacket4 0x70007, extendPacket4 0x70013, extendPacket4 0x4b4b00⟩], [
      ⟨0, 1, extendPacket4 0x22bf4100⟩,
      ⟨0, 2, extendPacket4 0x22770041⟩,
      ⟨0, 4, extendPacket4 0x4100⟩,
      ⟨1, 2, extendPacket4 0x42940f28⟩,
      ⟨1, 3, extendPacket4 0x40430000⟩,
      ⟨1, 4, extendPacket4 0x7a0⟩,
      ⟨2, 4, extendPacket4 0x903⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x90008, extendPacket4 0x190004, extendPacket4 0x551e00⟩,
      ⟨extendPacket4 0xe0016, extendPacket4 0x1e0012, extendPacket4 0x1e1e00⟩,
      ⟨extendPacket4 0x170008, extendPacket4 0x1f0004, extendPacket4 0x4b0000⟩], [
      ⟨0, 1, extendPacket4 0x21f1420⟩,
      ⟨0, 2, extendPacket4 0x2d71420⟩,
      ⟨0, 3, extendPacket4 0x4340000⟩,
      ⟨0, 4, extendPacket4 0x4341420⟩,
      ⟨1, 2, extendPacket4 0x42940f28⟩,
      ⟨1, 3, extendPacket4 0x40160000⟩,
      ⟨1, 4, extendPacket4 0x5507a0⟩,
      ⟨2, 3, extendPacket4 0x550000⟩,
      ⟨2, 4, extendPacket4 0x550903⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31000f, extendPacket4 0x90017, extendPacket4 0x5005004b⟩,
      ⟨extendPacket4 0x140017, extendPacket4 0x2a001b, extendPacket4 0x5028004b⟩,
      ⟨extendPacket4 0xd000f, extendPacket4 0x2b0017, extendPacket4 0x2d0000⟩], [
      ⟨0, 1, extendPacket4 0x21f0000⟩,
      ⟨0, 2, extendPacket4 0x42940041⟩,
      ⟨0, 3, extendPacket4 0x14200041⟩,
      ⟨0, 5, extendPacket4 0x62b0000⟩,
      ⟨1, 2, extendPacket4 0x42940522⟩,
      ⟨1, 3, extendPacket4 0x1014018b⟩,
      ⟨1, 4, extendPacket4 0x7a0⟩,
      ⟨2, 4, extendPacket4 0x309⟩,
      ⟨2, 5, extendPacket4 0x42090000⟩,
      ⟨3, 4, extendPacket4 0x18b⟩,
      ⟨3, 5, extendPacket4 0x10140000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 565 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565
