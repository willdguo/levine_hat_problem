import Levine.ChartWalshData.SignedPivot3_137Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 7 1 [0x6a0064], 6, ![
    ⟨extendPacket6 0x390071, extendPacket6 0x2aa14411⟩,
    ⟨extendPacket6 0x2c0072, extendPacket6 0x7887722⟩,
    ⟨extendPacket6 0x7a0008, extendPacket6 0x8a27f80⟩,
    ⟨extendPacket6 0x100010, extendPacket6 0x40004⟩,
    ⟨extendPacket6 0x480024, extendPacket6 0x6eb07808⟩,
    ⟨extendPacket6 0x600060, extendPacket6 0x11401140⟩], [
    ⟨8, [
      ⟨extendPacket6 0x6a0071, extendPacket6 0xc0001, extendPacket6 0x8a24411⟩,
      ⟨extendPacket6 0x1b006a, extendPacket6 0x1d000e, extendPacket6 0x48308a2⟩,
      ⟨extendPacket6 0x1a001b, extendPacket6 0x24000f, extendPacket6 0x1e00033⟩,
      ⟨extendPacket6 0xa0024, extendPacket6 0x2c0010, extendPacket6 0x667800⟩,
      ⟨extendPacket6 0x29001a, extendPacket6 0x90026, extendPacket6 0x28510c2⟩,
      ⟨extendPacket6 0x46003e, extendPacket6 0xe0036, extendPacket6 0xc0c208a⟩,
      ⟨extendPacket6 0x23004f, extendPacket6 0x250037, extendPacket6 0x30304c8⟩,
      ⟨extendPacket6 0x650071, extendPacket6 0x2b0001, extendPacket6 0x2d0000⟩], [
      ⟨0, 1, extendPacket6 0x95b0033⟩,
      ⟨0, 2, extendPacket6 0x1d3⟩,
      ⟨0, 3, extendPacket6 0x2190011⟩,
      ⟨0, 4, extendPacket6 0x42b4408⟩,
      ⟨0, 5, extendPacket6 0x22a01c2⟩,
      ⟨1, 2, extendPacket6 0xa82409⟩,
      ⟨1, 3, extendPacket6 0x1d30000⟩,
      ⟨1, 4, extendPacket6 0x4831842⟩,
      ⟨1, 5, extendPacket6 0x9b2409⟩,
      ⟨2, 3, extendPacket6 0x330888⟩,
      ⟨2, 4, extendPacket6 0x22a1842⟩,
      ⟨2, 5, extendPacket6 0x888⟩,
      ⟨3, 5, extendPacket6 0x1480000⟩,
      ⟨4, 5, extendPacket6 0x1842⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x110003, extendPacket6 0x310003, extendPacket6 0x41410033⟩,
      ⟨extendPacket6 0x10001, extendPacket6 0x390029, extendPacket6 0x550055⟩,
      ⟨extendPacket6 0x6f0002, extendPacket6 0x7002a, extendPacket6 0x4830066⟩,
      ⟨extendPacket6 0x4d0045, extendPacket6 0x1b0019, extendPacket6 0x408c0c0c⟩,
      ⟨extendPacket6 0x220046, extendPacket6 0x1c001a, extendPacket6 0x6060c0c⟩,
      ⟨extendPacket6 0x330003, extendPacket6 0x2d0003, extendPacket6 0x3030000⟩,
      ⟨extendPacket6 0x6e0003, extendPacket6 0x3e0003, extendPacket6 0x1e0000⟩], [
      ⟨0, 1, extendPacket6 0x9b443b⟩,
      ⟨0, 2, extendPacket6 0x94a⟩,
      ⟨0, 3, extendPacket6 0x11⟩,
      ⟨0, 4, extendPacket6 0x69a4408⟩,
      ⟨0, 5, extendPacket6 0x2b101d3⟩,
      ⟨1, 2, extendPacket6 0x3f90000⟩,
      ⟨1, 3, extendPacket6 0x4830022⟩,
      ⟨1, 4, extendPacket6 0x45735d88⟩,
      ⟨1, 5, extendPacket6 0x9b126a⟩,
      ⟨2, 3, extendPacket6 0x330000⟩,
      ⟨2, 4, extendPacket6 0x2190000⟩,
      ⟨2, 5, extendPacket6 0xa0a⟩,
      ⟨3, 4, extendPacket6 0x40230000⟩,
      ⟨3, 5, extendPacket6 0x1480000⟩,
      ⟨4, 5, extendPacket6 0x40231980⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x2c000b, extendPacket6 0x20007, extendPacket6 0x7800033⟩,
      ⟨extendPacket6 0x7a0009, extendPacket6 0x4002d, extendPacket6 0x8a20055⟩,
      ⟨extendPacket6 0x71000a, extendPacket6 0x11002e, extendPacket6 0x44110066⟩,
      ⟨extendPacket6 0xb004d, extendPacket6 0x15001d, extendPacket6 0x33408c⟩,
      ⟨extendPacket6 0x1e004e, extendPacket6 0x16001e, extendPacket6 0x410a408c⟩,
      ⟨extendPacket6 0x36000b, extendPacket6 0x260007, extendPacket6 0xa0a0000⟩], [
      ⟨0, 1, extendPacket6 0x8200033⟩,
      ⟨0, 2, extendPacket6 0x9b01c2⟩,
      ⟨0, 3, extendPacket6 0x11⟩,
      ⟨0, 4, extendPacket6 0x44a04408⟩,
      ⟨0, 5, extendPacket6 0xaa201d3⟩,
      ⟨1, 2, extendPacket6 0x3510888⟩,
      ⟨1, 3, extendPacket6 0x22⟩,
      ⟨1, 4, extendPacket6 0x45e85d88⟩,
      ⟨1, 5, extendPacket6 0x9b126a⟩,
      ⟨2, 4, extendPacket6 0x40100000⟩,
      ⟨2, 5, extendPacket6 0x330a0a⟩,
      ⟨4, 5, extendPacket6 0x1980⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xe007a, extendPacket6 0x1e0006, extendPacket6 0x208a08a2⟩,
      ⟨extendPacket6 0x390013, extendPacket6 0x1000b, extendPacket6 0x2a801122⟩,
      ⟨extendPacket6 0x260037, extendPacket6 0x2e001b, extendPacket6 0xa0a0909⟩,
      ⟨extendPacket6 0xe003f, extendPacket6 0x1e001f, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x2a80442a⟩,
      ⟨0, 2, extendPacket6 0x2a280483⟩,
      ⟨0, 3, extendPacket6 0x2a800000⟩,
      ⟨0, 4, extendPacket6 0x20224c80⟩,
      ⟨0, 5, extendPacket6 0xaa20000⟩,
      ⟨1, 2, extendPacket6 0x2b1146b⟩,
      ⟨1, 3, extendPacket6 0x22⟩,
      ⟨1, 4, extendPacket6 0xa85500⟩,
      ⟨1, 5, extendPacket6 0x9b0000⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x22a0888⟩,
      ⟨2, 5, extendPacket6 0x330000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x150018, extendPacket6 0x3000c, extendPacket6 0x9093480⟩,
      ⟨extendPacket6 0x270019, extendPacket6 0x170025, extendPacket6 0x90920c1⟩,
      ⟨extendPacket6 0x15004c, extendPacket6 0x30034, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x15003d, extendPacket6 0x30035, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x4b03040⟩,
      ⟨0, 2, extendPacket6 0xa91094a⟩,
      ⟨0, 4, extendPacket6 0xc0b0c0b⟩,
      ⟨0, 5, extendPacket6 0x1c2⟩,
      ⟨1, 2, extendPacket6 0x3f90000⟩,
      ⟨1, 3, extendPacket6 0x3501⟩,
      ⟨1, 4, extendPacket6 0x1480000⟩,
      ⟨1, 5, extendPacket6 0x2409⟩,
      ⟨2, 3, extendPacket6 0x1c2⟩,
      ⟨2, 5, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x1842⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x50008, extendPacket6 0xb0004, extendPacket6 0x9091980⟩,
      ⟨extendPacket6 0x370027, extendPacket6 0x1f0013, extendPacket6 0x9090909⟩,
      ⟨extendPacket6 0x5002f, extendPacket6 0xb0017, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x4b05500⟩,
      ⟨0, 2, extendPacket6 0xa910483⟩,
      ⟨0, 4, extendPacket6 0xc0b4c80⟩,
      ⟨1, 2, extendPacket6 0x3f90dc9⟩,
      ⟨1, 4, extendPacket6 0x1485500⟩,
      ⟨2, 4, extendPacket6 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xf0011, extendPacket6 0x270021, extendPacket6 0x10894141⟩,
      ⟨extendPacket6 0x3d0044, extendPacket6 0x330030, extendPacket6 0x10894848⟩,
      ⟨extendPacket6 0xf0035, extendPacket6 0x270031, extendPacket6 0x909⟩], [
      ⟨0, 1, extendPacket6 0x4b00000⟩,
      ⟨0, 2, extendPacket6 0x219094a⟩,
      ⟨0, 4, extendPacket6 0x483408b⟩,
      ⟨0, 5, extendPacket6 0x1c2⟩,
      ⟨1, 2, extendPacket6 0x3f90000⟩,
      ⟨1, 4, extendPacket6 0x1480000⟩,
      ⟨2, 5, extendPacket6 0x11080000⟩,
      ⟨4, 5, extendPacket6 0x110801c2⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1f0012, extendPacket6 0x2f0022, extendPacket6 0x10894242⟩,
      ⟨extendPacket6 0x2d0036, extendPacket6 0x3b0032, extendPacket6 0x10890a0a⟩,
      ⟨extendPacket6 0x1f0047, extendPacket6 0x2f0033, extendPacket6 0x4848⟩], [
      ⟨0, 1, extendPacket6 0x4b00000⟩,
      ⟨0, 2, extendPacket6 0x219094a⟩,
      ⟨0, 4, extendPacket6 0x4834408⟩,
      ⟨0, 5, extendPacket6 0x1c2⟩,
      ⟨1, 2, extendPacket6 0x3f90000⟩,
      ⟨1, 4, extendPacket6 0x14807c3⟩,
      ⟨2, 5, extendPacket6 0x11080000⟩,
      ⟨4, 5, extendPacket6 0x110801c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 137 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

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

end Levine.ChartWalshPrice.SignedPivot3_137
