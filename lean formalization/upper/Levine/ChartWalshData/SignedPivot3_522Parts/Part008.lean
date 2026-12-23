import Levine.ChartWalshData.SignedPivot3_522Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x6b006b006e006a], 6, ![
    ⟨extendPacket4 0x19001900710071, extendPacket4 0x2ac12ac152415241⟩,
    ⟨extendPacket4 0x3c003c0042003c, extendPacket4 0x6a806a8602206a8⟩,
    ⟨extendPacket4 0x42004200540042, extendPacket4 0x602260227e286022⟩,
    ⟨extendPacket4 0x28002800280028, extendPacket4 0x7ec47ec47ec47ec4⟩,
    ⟨extendPacket4 0x38003800380038, extendPacket4 0x7ed07ed07ed07ed0⟩,
    ⟨extendPacket4 0x60006000600060, extendPacket4 0x700070007000700⟩], [
    ⟨16, [
      ⟨extendPacket4 0x19001900160004, extendPacket4 0x1000100060012, extendPacket4 0xa410a41140a1860⟩,
      ⟨extendPacket4 0x140014000b000b, extendPacket4 0xa000a00130015, extendPacket4 0x4848484800330c21⟩,
      ⟨extendPacket4 0x1e001e006c0011, extendPacket4 0x26002600140021, extendPacket4 0x410a410a00781441⟩,
      ⟨extendPacket4 0x7000700110004, extendPacket4 0x27002700210012, extendPacket4 0x303030314410000⟩], [
      ⟨0, 1, extendPacket4 0xb770b77137f5534⟩,
      ⟨0, 2, extendPacket4 0x3ff03ff13000055⟩,
      ⟨0, 3, extendPacket4 0x840084000000888⟩,
      ⟨0, 4, extendPacket4 0x5513c1⟩,
      ⟨0, 5, extendPacket4 0x31d031d16491641⟩,
      ⟨1, 2, extendPacket4 0x9d009d062b4521⟩,
      ⟨1, 3, extendPacket4 0x2a002a00000841⟩,
      ⟨1, 4, extendPacket4 0x7f0601⟩,
      ⟨1, 5, extendPacket4 0x2a002a00000601⟩,
      ⟨2, 3, extendPacket4 0x4069406900000841⟩,
      ⟨2, 4, extendPacket4 0x7f0000⟩,
      ⟨2, 5, extendPacket4 0x403c403c06010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3c003c001b001e, extendPacket4 0x20002000b0026, extendPacket4 0x2a802a808a2208a⟩,
      ⟨extendPacket4 0xd000d000d0005, extendPacket4 0xb000b000d002b, extendPacket4 0x1089108902a8210c⟩,
      ⟨extendPacket4 0x1300130007000a, extendPacket4 0x2d002d0027002c, extendPacket4 0x122112210a0a0186⟩], [
      ⟨0, 1, extendPacket4 0x26692669432843bc⟩,
      ⟨0, 2, extendPacket4 0x3d503d50536203c⟩,
      ⟨0, 3, extendPacket4 0x38003804302009c⟩,
      ⟨0, 5, extendPacket4 0x6c906c9461e430a⟩,
      ⟨1, 2, extendPacket4 0x20a020a0002a430a⟩,
      ⟨1, 3, extendPacket4 0x106b106b408b009c⟩,
      ⟨1, 5, extendPacket4 0xb700b7401f0337⟩,
      ⟨2, 3, extendPacket4 0x1041104108882016⟩,
      ⟨2, 5, extendPacket4 0x81c4320⟩,
      ⟨3, 5, extendPacket4 0x1041104100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d001d00060015, extendPacket4 0x130013001e0033, extendPacket4 0x12211221001e0c21⟩,
      ⟨extendPacket4 0x90009000a001a, extendPacket4 0x190019002a0034, extendPacket4 0xa410a4101861860⟩,
      ⟨extendPacket4 0x1a001a000c0001, extendPacket4 0x34003400340039, extendPacket4 0x1860186001981441⟩], [
      ⟨0, 1, extendPacket4 0x2375237543284375⟩,
      ⟨0, 2, extendPacket4 0x888088846341308⟩,
      ⟨0, 3, extendPacket4 0x1b491b4943021b49⟩,
      ⟨0, 4, extendPacket4 0x43020000⟩,
      ⟨0, 5, extendPacket4 0x8880888461e0000⟩,
      ⟨1, 2, extendPacket4 0x20a020a0401f4320⟩,
      ⟨1, 3, extendPacket4 0x1041104140a10e40⟩,
      ⟨1, 4, extendPacket4 0x401f0000⟩,
      ⟨1, 5, extendPacket4 0xb700b743020000⟩,
      ⟨2, 3, extendPacket4 0x1041104100be0841⟩,
      ⟨2, 5, extendPacket4 0x31d0000⟩,
      ⟨3, 4, extendPacket4 0x940000⟩,
      ⟨3, 5, extendPacket4 0x10411041031d0000⟩,
      ⟨4, 5, extendPacket4 0x31d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x310031001d000f, extendPacket4 0x9000900150007, extendPacket4 0x5005500502a83048⟩,
      ⟨extendPacket4 0x30003001c0014, extendPacket4 0x350035002c000a, extendPacket4 0x1111111102a83048⟩,
      ⟨extendPacket4 0xe000e001d000f, extendPacket4 0x3e003e00150007, extendPacket4 0x4114411400000000⟩], [
      ⟨0, 1, extendPacket4 0x26f426f40000002a⟩,
      ⟨0, 2, extendPacket4 0x40694069002a3334⟩,
      ⟨0, 3, extendPacket4 0x31d031d06c01040⟩,
      ⟨0, 4, extendPacket4 0x9d009d03480000⟩,
      ⟨0, 5, extendPacket4 0x549054906540000⟩,
      ⟨1, 2, extendPacket4 0x600160010000031d⟩,
      ⟨1, 3, extendPacket4 0x5500550000002a⟩,
      ⟨1, 4, extendPacket4 0xb700b700000000⟩,
      ⟨1, 5, extendPacket4 0x337033700000000⟩,
      ⟨2, 3, extendPacket4 0x10141014002a2069⟩,
      ⟨2, 4, extendPacket4 0x40694069002a0000⟩,
      ⟨2, 5, extendPacket4 0x403c403c002a0000⟩,
      ⟨3, 4, extendPacket4 0x1014101400c10000⟩,
      ⟨3, 5, extendPacket4 0x135c135c00c10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x40004001a001b, extendPacket4 0x1200120032000d, extendPacket4 0x1860186009420483⟩,
      ⟨extendPacket4 0xa000a0017001f, extendPacket4 0x2c002c003f001f, extendPacket4 0x1860186009420483⟩], [
      ⟨0, 1, extendPacket4 0x28022802430243c3⟩,
      ⟨0, 2, extendPacket4 0x88808884e020000⟩,
      ⟨0, 3, extendPacket4 0x888088803480000⟩,
      ⟨0, 4, extendPacket4 0x888088800000381⟩,
      ⟨0, 5, extendPacket4 0x888088845560000⟩,
      ⟨1, 2, extendPacket4 0x20a020a043024017⟩,
      ⟨1, 3, extendPacket4 0x10a310a3002a0000⟩,
      ⟨1, 4, extendPacket4 0xe200e2000006e2⟩,
      ⟨1, 5, extendPacket4 0xb700b740350000⟩,
      ⟨2, 3, extendPacket4 0x1041104108630000⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x3370000⟩,
      ⟨3, 4, extendPacket4 0x1041104100000000⟩,
      ⟨3, 5, extendPacket4 0x1041104103480000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 522 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 522 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 522 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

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

end Levine.ChartWalshPrice.SignedPivot3_522
