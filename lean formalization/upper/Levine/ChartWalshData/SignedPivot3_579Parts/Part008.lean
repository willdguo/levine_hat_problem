import Levine.ChartWalshData.SignedPivot3_579Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0xe0003], 6, ![
    ⟨extendPacket4 0x710033, extendPacket4 0x7e413263⟩,
    ⟨extendPacket4 0x2a0054, extendPacket4 0x18a25228⟩,
    ⟨extendPacket4 0x3c0068, extendPacket4 0x6a85480⟩,
    ⟨extendPacket4 0x400040, extendPacket4 0x2a442a44⟩,
    ⟨extendPacket4 0x500050, extendPacket4 0x2a502a50⟩,
    ⟨extendPacket4 0x600060, extendPacket4 0x2b002b00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3c001b, extendPacket4 0x4000d, extendPacket4 0x2a84803⟩,
      ⟨extendPacket4 0x400050, extendPacket4 0x80010, extendPacket4 0x22442850⟩,
      ⟨extendPacket4 0x500004, extendPacket4 0x100012, extendPacket4 0x28506060⟩,
      ⟨extendPacket4 0x21000b, extendPacket4 0x110015, extendPacket4 0x44110033⟩,
      ⟨extendPacket4 0xb001b, extendPacket4 0x13000d, extendPacket4 0x4cb30000⟩,
      ⟨extendPacket4 0x6001b, extendPacket4 0x1e000d, extendPacket4 0x1e0000⟩], [
      ⟨0, 1, extendPacket4 0x479f31e0⟩,
      ⟨0, 2, extendPacket4 0xa205028⟩,
      ⟨0, 3, extendPacket4 0x2208096b⟩,
      ⟨0, 4, extendPacket4 0x2802007f⟩,
      ⟨1, 2, extendPacket4 0xaaa5001⟩,
      ⟨1, 3, extendPacket4 0x7f40a1⟩,
      ⟨1, 4, extendPacket4 0x9c840a1⟩,
      ⟨2, 3, extendPacket4 0x7f0941⟩,
      ⟨2, 4, extendPacket4 0x7f0055⟩,
      ⟨3, 4, extendPacket4 0x550941⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a003c, extendPacket4 0x20006, extendPacket4 0x8a202a8⟩,
      ⟨extendPacket4 0x160013, extendPacket4 0x60029, extendPacket4 0x140a2121⟩,
      ⟨extendPacket4 0x310017, extendPacket4 0x9003b, extendPacket4 0x50050909⟩,
      ⟨extendPacket4 0x1b0018, extendPacket4 0xb003c, extendPacket4 0x4c802a80⟩,
      ⟨extendPacket4 0xd003c, extendPacket4 0xd0006, extendPacket4 0x2d0000⟩], [
      ⟨0, 1, extendPacket4 0x59e0507d⟩,
      ⟨0, 2, extendPacket4 0x145f7168⟩,
      ⟨0, 3, extendPacket4 0x140a1a80⟩,
      ⟨0, 4, extendPacket4 0x38a1⟩,
      ⟨0, 5, extendPacket4 0x1afc⟩,
      ⟨1, 2, extendPacket4 0x2a1089⟩,
      ⟨1, 3, extendPacket4 0x9c80968⟩,
      ⟨1, 4, extendPacket4 0x29⟩,
      ⟨1, 5, extendPacket4 0x31d⟩,
      ⟨2, 3, extendPacket4 0x7f19c8⟩,
      ⟨2, 4, extendPacket4 0x1089⟩,
      ⟨2, 5, extendPacket4 0x1089⟩,
      ⟨4, 5, extendPacket4 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x70054, extendPacket4 0x270002, extendPacket4 0x4b005028⟩,
      ⟨extendPacket4 0xa000f, extendPacket4 0x2a0007, extendPacket4 0x18603048⟩,
      ⟨extendPacket4 0xc0014, extendPacket4 0x34000a, extendPacket4 0x6606060⟩,
      ⟨extendPacket4 0x10054, extendPacket4 0x390002, extendPacket4 0x55000000⟩], [
      ⟨0, 1, extendPacket4 0x59404088⟩,
      ⟨0, 2, extendPacket4 0x47407168⟩,
      ⟨0, 3, extendPacket4 0x47402140⟩,
      ⟨0, 4, extendPacket4 0x59400000⟩,
      ⟨0, 5, extendPacket4 0xa0a0000⟩,
      ⟨1, 2, extendPacket4 0xa200029⟩,
      ⟨1, 3, extendPacket4 0x96840a1⟩,
      ⟨1, 4, extendPacket4 0x9680000⟩,
      ⟨1, 5, extendPacket4 0x93d0000⟩,
      ⟨2, 5, extendPacket4 0x3370000⟩,
      ⟨3, 5, extendPacket4 0x3480000⟩,
      ⟨4, 5, extendPacket4 0x3480000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d001f, extendPacket4 0x15001f, extendPacket4 0x5028208a⟩,
      ⟨extendPacket4 0x110007, extendPacket4 0x210023, extendPacket4 0x55000a0a⟩,
      ⟨extendPacket4 0x1c0008, extendPacket4 0x2c0024, extendPacket4 0x5282a80⟩], [
      ⟨0, 1, extendPacket4 0x34832d4⟩,
      ⟨0, 2, extendPacket4 0x573c13c2⟩,
      ⟨0, 3, extendPacket4 0x1e0038a2⟩,
      ⟨0, 4, extendPacket4 0x500238a2⟩,
      ⟨0, 5, extendPacket4 0x594038a2⟩,
      ⟨1, 2, extendPacket4 0x1089⟩,
      ⟨1, 3, extendPacket4 0x19410968⟩,
      ⟨1, 4, extendPacket4 0x29⟩,
      ⟨1, 5, extendPacket4 0xa200029⟩,
      ⟨2, 3, extendPacket4 0x2a19c8⟩,
      ⟨2, 4, extendPacket4 0x2a1089⟩,
      ⟨2, 5, extendPacket4 0x31d1089⟩,
      ⟨3, 5, extendPacket4 0x3480000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1a0040, extendPacket4 0x320008, extendPacket4 0x11222244⟩,
      ⟨extendPacket4 0x170003, extendPacket4 0x3f0031, extendPacket4 0x4b001122⟩,
      ⟨extendPacket4 0x71000c, extendPacket4 0x10036, extendPacket4 0x780001e0⟩,
      ⟨extendPacket4 0x5b0073, extendPacket4 0x30009, extendPacket4 0x22221806⟩,
      ⟨extendPacket4 0x1a0028, extendPacket4 0x32000c, extendPacket4 0x2a80⟩], [
      ⟨0, 1, extendPacket4 0x7b625360⟩,
      ⟨0, 2, extendPacket4 0x49167114⟩,
      ⟨0, 3, extendPacket4 0x50020056⟩,
      ⟨0, 4, extendPacket4 0x5a080942⟩,
      ⟨0, 5, extendPacket4 0x534a0362⟩,
      ⟨1, 2, extendPacket4 0x10a0⟩,
      ⟨1, 3, extendPacket4 0x19410000⟩,
      ⟨1, 4, extendPacket4 0x2a0000⟩,
      ⟨1, 5, extendPacket4 0xa0a0334⟩,
      ⟨2, 3, extendPacket4 0x19c8⟩,
      ⟨2, 4, extendPacket4 0x1089⟩,
      ⟨2, 5, extendPacket4 0x3371394⟩,
      ⟨3, 5, extendPacket4 0x3480000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4d0063, extendPacket4 0x50011, extendPacket4 0x28280033⟩,
      ⟨extendPacket4 0x6a0037, extendPacket4 0xa0013, extendPacket4 0x664803⟩,
      ⟨extendPacket4 0x7c0038, extendPacket4 0xc0014, extendPacket4 0xc0c7800⟩,
      ⟨extendPacket4 0x56005f, extendPacket4 0xe0017, extendPacket4 0x24421212⟩,
      ⟨extendPacket4 0x4d0023, extendPacket4 0x50019, extendPacket4 0x2222⟩], [
      ⟨0, 1, extendPacket4 0x26540055⟩,
      ⟨0, 2, extendPacket4 0x2a720a⟩,
      ⟨0, 3, extendPacket4 0x28022802⟩,
      ⟨1, 2, extendPacket4 0x3375001⟩,
      ⟨1, 3, extendPacket4 0x550a20⟩,
      ⟨1, 4, extendPacket4 0x55⟩,
      ⟨2, 3, extendPacket4 0x7f0941⟩,
      ⟨2, 4, extendPacket4 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7a004f, extendPacket4 0x12000f, extendPacket4 0x3030120c⟩,
      ⟨extendPacket4 0x6c006c, extendPacket4 0x140016, extendPacket4 0x780078⟩,
      ⟨extendPacket4 0x460044, extendPacket4 0x16001a, extendPacket4 0x3048120c⟩,
      ⟨extendPacket4 0x7a0077, extendPacket4 0x12001b, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x7a004b, extendPacket4 0x12001d, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x40a2⟩,
      ⟨0, 2, extendPacket4 0x3854534a⟩,
      ⟨0, 3, extendPacket4 0x914⟩,
      ⟨0, 4, extendPacket4 0x1afc⟩,
      ⟨1, 2, extendPacket4 0x93d0000⟩,
      ⟨1, 3, extendPacket4 0x7c⟩,
      ⟨1, 4, extendPacket4 0x550029⟩,
      ⟨2, 4, extendPacket4 0x550055⟩,
      ⟨3, 4, extendPacket4 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x670053, extendPacket4 0x70021, extendPacket4 0x4b1122⟩,
      ⟨extendPacket4 0x270034, extendPacket4 0xf0022, extendPacket4 0x42095028⟩,
      ⟨extendPacket4 0x4b003b, extendPacket4 0x1b0025, extendPacket4 0x42424422⟩,
      ⟨extendPacket4 0x67005c, extendPacket4 0x70026, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x9681394⟩,
      ⟨0, 2, extendPacket4 0x4a744716⟩,
      ⟨0, 3, extendPacket4 0x19410000⟩,
      ⟨0, 4, extendPacket4 0x534a0000⟩,
      ⟨0, 5, extendPacket4 0x334⟩,
      ⟨1, 2, extendPacket4 0x9174408⟩,
      ⟨1, 3, extendPacket4 0x196b0000⟩,
      ⟨1, 4, extendPacket4 0x10030000⟩,
      ⟨1, 5, extendPacket4 0x334⟩,
      ⟨2, 3, extendPacket4 0x2a0000⟩,
      ⟨2, 5, extendPacket4 0x31d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x3a0074, extendPacket4 0x1a002a, extendPacket4 0x1806120c⟩,
      ⟨extendPacket4 0x5d0047, extendPacket4 0x1d002b, extendPacket4 0x1818410a⟩,
      ⟨extendPacket4 0x770048, extendPacket4 0x1f002c, extendPacket4 0x1e5500⟩,
      ⟨extendPacket4 0x3a007b, extendPacket4 0x1a002d, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x131e031e⟩,
      ⟨0, 2, extendPacket4 0x1056445e⟩,
      ⟨0, 3, extendPacket4 0x19140334⟩,
      ⟨0, 5, extendPacket4 0x334⟩,
      ⟨1, 2, extendPacket4 0xa0a5001⟩,
      ⟨1, 3, extendPacket4 0x19410334⟩,
      ⟨1, 4, extendPacket4 0x550000⟩,
      ⟨1, 5, extendPacket4 0x334⟩,
      ⟨2, 3, extendPacket4 0x550055⟩,
      ⟨2, 5, extendPacket4 0x31d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x370067, extendPacket4 0x170003, extendPacket4 0xa0a004b⟩,
      ⟨extendPacket4 0x4a002f, extendPacket4 0x22002f, extendPacket4 0x22222409⟩,
      ⟨extendPacket4 0x5c0057, extendPacket4 0x240033, extendPacket4 0x28282112⟩,
      ⟨extendPacket4 0x370058, extendPacket4 0x170034, extendPacket4 0x550⟩], [
      ⟨0, 1, extendPacket4 0x28021394⟩,
      ⟨0, 2, extendPacket4 0x22083601⟩,
      ⟨0, 3, extendPacket4 0x38a1⟩,
      ⟨0, 4, extendPacket4 0xa0a38de⟩,
      ⟨0, 5, extendPacket4 0xa0a034b⟩,
      ⟨1, 2, extendPacket4 0x2a1409⟩,
      ⟨1, 3, extendPacket4 0x29⟩,
      ⟨1, 4, extendPacket4 0x2a0055⟩,
      ⟨1, 5, extendPacket4 0x2a031d⟩,
      ⟨2, 3, extendPacket4 0x1409⟩,
      ⟨2, 4, extendPacket4 0x2a145c⟩,
      ⟨2, 5, extendPacket4 0x2a031d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x3b0033, extendPacket4 0x230001, extendPacket4 0x4832222⟩,
      ⟨extendPacket4 0x2d0027, extendPacket4 0x25000b, extendPacket4 0x10890a0a⟩,
      ⟨extendPacket4 0x76007c, extendPacket4 0x26000e, extendPacket4 0x140a2828⟩], [
      ⟨0, 1, extendPacket4 0x1003216a⟩,
      ⟨0, 2, extendPacket4 0x4092140⟩,
      ⟨0, 3, extendPacket4 0x2802⟩,
      ⟨1, 2, extendPacket4 0x8a0029⟩,
      ⟨1, 3, extendPacket4 0x361⟩,
      ⟨2, 3, extendPacket4 0x941⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7b001c, extendPacket4 0x2b002e, extendPacket4 0x6060660⟩,
      ⟨extendPacket4 0x36005b, extendPacket4 0x2e0005, extendPacket4 0x6060660⟩], [
      ⟨0, 1, extendPacket4 0x94210a0⟩,
      ⟨0, 2, extendPacket4 0xe561420⟩,
      ⟨0, 3, extendPacket4 0x191419c8⟩,
      ⟨0, 5, extendPacket4 0x1afc⟩,
      ⟨1, 2, extendPacket4 0x9171420⟩,
      ⟨1, 3, extendPacket4 0x19410361⟩,
      ⟨2, 3, extendPacket4 0x551409⟩,
      ⟨2, 5, extendPacket4 0x1409⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 579 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 579 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 579 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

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

end Levine.ChartWalshPrice.SignedPivot3_579
