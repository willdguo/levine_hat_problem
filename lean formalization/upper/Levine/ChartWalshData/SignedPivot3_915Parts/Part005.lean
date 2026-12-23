import Levine.ChartWalshData.SignedPivot3_915Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x11001100110011001d0003001b0025], 6, ![
    ⟨extendPacket1 0x42004200420042003a006300310052, extendPacket1 0x22262226222622261ab2743356012232⟩,
    ⟨extendPacket1 0x440044004400440031004400440031, extendPacket1 0x3c383c383c383c3856013c383c385601⟩,
    ⟨extendPacket1 0x68006800680068002c006800520008, extendPacket1 0x388038803880388004b8388022327f80⟩,
    ⟨extendPacket1 0x310031003100310078001000780010, extendPacket1 0x56015601560156013894001438940014⟩,
    ⟨extendPacket1 0x400040004000400040004000400024, extendPacket1 0x44404440444044404440444044407b38⟩,
    ⟨extendPacket1 0x600060006000600060006000600040, extendPacket1 0x47004700470047004700470047004440⟩], [
    ⟨16, [
      ⟨extendPacket1 0x42004200420042002c002c00520008, extendPacket1 0x10001000100010004000600040004, extendPacket1 0x222222222222222204b004b022222d00⟩,
      ⟨extendPacket1 0x2c002c002c002c0018001b001b0015, extendPacket1 0x60006000600060028000d000d0012, extendPacket1 0x4b004b004b004b00780048308a22d00⟩,
      ⟨extendPacket1 0x20002000200020013000700040008, extendPacket1 0x11001100110011002b003300120004, extendPacket1 0x6600660066006600303004b28500000⟩,
      ⟨extendPacket1 0x4000400040004000c000c00090008, extendPacket1 0x120012001200120034003600190004, extendPacket1 0x780078007800780078007802d00000⟩,
      ⟨extendPacket1 0x190019001900190007002c00520008, extendPacket1 0x1c001c001c001c0037000600040004, extendPacket1 0x20c120c120c120c1004b000000000000⟩,
      ⟨extendPacket1 0x1f001f001f001f002c002c00520008, extendPacket1 0x1f001f001f001f0004000600040004, extendPacket1 0x4b004b004b004b0000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x208a208a208a208a130451cb1d622094⟩,
      ⟨0, 2, extendPacket1 0x2a002a002a002a008e15c3064a2201⟩,
      ⟨0, 3, extendPacket1 0x25c325c325c325c3138a056313100000⟩,
      ⟨0, 4, extendPacket1 0x23a323a323a323a305630563064a2201⟩,
      ⟨0, 5, extendPacket1 0x15f4003700000000⟩,
      ⟨1, 2, extendPacket1 0x25db25db25db25db415f10892d550f4a⟩,
      ⟨1, 3, extendPacket1 0x49c949c949c949c9165308a11d620000⟩,
      ⟨1, 4, extendPacket1 0x4cb24cb24cb24cb2054944152d550654⟩,
      ⟨1, 5, extendPacket1 0x154e000000000000⟩,
      ⟨2, 3, extendPacket1 0x88808880888088800000888009a0000⟩,
      ⟨2, 4, extendPacket1 0x8880888088808884416054900000900⟩,
      ⟨3, 4, extendPacket1 0x5d30000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008000800080027000300160018, extendPacket1 0x24002400240024000700210006000c, extendPacket1 0x2a802a802a802a80480312210a0a5280⟩,
      ⟨extendPacket1 0xe000e000e000e000200080027001d, extendPacket1 0x270027002700270019002400070016, extendPacket1 0x208a208a208a208a6060198048035280⟩,
      ⟨extendPacket1 0x1300130013001300140017000d0018, extendPacket1 0x29002900290029001c003b000b000c, extendPacket1 0x3030303030303032828090942090000⟩,
      ⟨extendPacket1 0x15001500150015001f001c00160018, extendPacket1 0x2a002a002a002a001f003e0006000c, extendPacket1 0x909090909090909004b02a800000000⟩], [
      ⟨0, 1, extendPacket1 0x2d4b2d4b2d4b2d4b1d480029080c26c0⟩,
      ⟨0, 2, extendPacket1 0xb8b0b8b0b8b0b8b057d1828470b0654⟩,
      ⟨0, 3, extendPacket1 0x3030303030303033b320029470b0000⟩,
      ⟨0, 4, extendPacket1 0x806002900000000⟩,
      ⟨0, 5, extendPacket1 0x5490549054905490000030000000000⟩,
      ⟨1, 2, extendPacket1 0x888088808880888001e08880549208a⟩,
      ⟨1, 3, extendPacket1 0xb8b0b8b0b8b0b8b525b000005495040⟩,
      ⟨1, 4, extendPacket1 0x4141000000005040⟩,
      ⟨1, 5, extendPacket1 0x3030303030303030000030000000000⟩,
      ⟨2, 3, extendPacket1 0x203008880000028b⟩,
      ⟨2, 4, extendPacket1 0x4141088800000295⟩,
      ⟨2, 5, extendPacket1 0x30000000000⟩,
      ⟨3, 5, extendPacket1 0x30000000000⟩,
      ⟨4, 5, extendPacket1 0x30000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa000a000a000a0042000b00120005, extendPacket1 0x35003500350035000900050014001a, extendPacket1 0x10c210c210c210c2222200332442002d⟩,
      ⟨extendPacket1 0xc000c000c000c00090004001f000d, extendPacket1 0x36003600360036001a0012001f001e, extendPacket1 0x4c804c804c804c822110078004b002d⟩,
      ⟨extendPacket1 0x11001100110011000e000f00150005, extendPacket1 0x38003800380038002d00170023001a, extendPacket1 0x1441144114411441001e004b24090000⟩,
      ⟨extendPacket1 0x170017001700170005000b00120005, extendPacket1 0x3b003b003b003b002e00050014001a, extendPacket1 0x4b004b004b004b002d000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1e4b1e4b1e4b1e4b0660443f625226c0⟩,
      ⟨0, 2, extendPacket1 0x8a208a208a208a2067e056005570660⟩,
      ⟨0, 3, extendPacket1 0x5630563056305632004000005490000⟩,
      ⟨0, 4, extendPacket1 0x56305490000⟩,
      ⟨0, 5, extendPacket1 0x10330000100d0000⟩,
      ⟨1, 2, extendPacket1 0x15ea15ea15ea15ea031d001d200e2201⟩,
      ⟨1, 3, extendPacket1 0x16e916e916e916e920040000002a0000⟩,
      ⟨1, 4, extendPacket1 0x3034415614f0000⟩,
      ⟨1, 5, extendPacket1 0x1007000036490000⟩,
      ⟨2, 3, extendPacket1 0x2a001e⟩,
      ⟨2, 4, extendPacket1 0x5490000001e⟩,
      ⟨3, 4, extendPacket1 0x201a000005490000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6000600060006000b002700030002, extendPacket1 0x30003000300030003000300250029, extendPacket1 0x140a140a140a140a0483480321120066⟩,
      ⟨extendPacket1 0x1b001b001b001b00160014000e000a, extendPacket1 0xd000d000d000d0005001a002e002d, extendPacket1 0x483048304830483140a484821120066⟩,
      ⟨extendPacket1 0x1d001d001d001d001d001f00030002, extendPacket1 0xe000e000e000e0006001f00250029, extendPacket1 0x10891089108910891089004b00000000⟩], [
      ⟨0, 1, extendPacket1 0x1e4b1e4b1e4b1e4b1007088826440654⟩,
      ⟨0, 2, extendPacket1 0x8a208a208a208a2008e0557001e067e⟩,
      ⟨0, 3, extendPacket1 0x5630563056305630000416b064a0000⟩,
      ⟨0, 4, extendPacket1 0x415f00000000⟩,
      ⟨0, 5, extendPacket1 0x15440295⟩,
      ⟨1, 2, extendPacket1 0x15ea15ea15ea15ea0549001d0303064a⟩,
      ⟨1, 3, extendPacket1 0x16e916e916e916e9000008a125730000⟩,
      ⟨1, 4, extendPacket1 0x89500004416⟩,
      ⟨1, 5, extendPacket1 0x15444408⟩,
      ⟨2, 3, extendPacket1 0x2a001e⟩,
      ⟨2, 4, extendPacket1 0x54900000000⟩,
      ⟨2, 5, extendPacket1 0x64a⟩,
      ⟨3, 5, extendPacket1 0x3030000⟩,
      ⟨4, 5, extendPacket1 0x4416⟩]⟩]⟩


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
theorem packet1_ok : packet1.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet1 = true)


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
def block1 : Section.Block 3 915 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915
