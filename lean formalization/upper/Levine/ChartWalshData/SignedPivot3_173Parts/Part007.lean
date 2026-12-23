import Levine.ChartWalshData.SignedPivot3_173Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x2b002b00030021], 6, ![
    ⟨extendPacket3 0x31003100630052, extendPacket3 0x5401540122037602⟩,
    ⟨extendPacket3 0x6c006c00640044, extendPacket3 0x16c816c869486818⟩,
    ⟨extendPacket3 0x5a005a00080008, extendPacket3 0x98209827f807f80⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x4000400040004⟩,
    ⟨extendPacket3 0x28002800200031, extendPacket3 0x7ed07ed001505401⟩,
    ⟨extendPacket3 0x40004000400040, extendPacket3 0x1060106010601060⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1e001e001f0044, extendPacket3 0x160016000f0002, extendPacket3 0x4092409230036018⟩,
      ⟨extendPacket3 0x2c002c0044001e, extendPacket3 0x22002200120007, extendPacket3 0x2a802a860186180⟩,
      ⟨extendPacket3 0x1d001d00040006, extendPacket3 0x2300230032000b, extendPacket3 0x5280528018181818⟩,
      ⟨extendPacket3 0x1a001a000b0018, extendPacket3 0x2400240035000c, extendPacket3 0x8a208a248031980⟩,
      ⟨extendPacket3 0x40004001f0044, extendPacket3 0x320032000f0002, extendPacket3 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket3 0x52d252d26b9338b9⟩,
      ⟨0, 2, extendPacket3 0x44084408113851a8⟩,
      ⟨0, 3, extendPacket3 0x30000⟩,
      ⟨0, 4, extendPacket3 0x50285028220b0000⟩,
      ⟨0, 5, extendPacket3 0x5050505000030000⟩,
      ⟨1, 2, extendPacket3 0xc730c736a702982⟩,
      ⟨1, 3, extendPacket3 0x21110018⟩,
      ⟨1, 4, extendPacket3 0x408b408b00000000⟩,
      ⟨1, 5, extendPacket3 0x10a310a340880000⟩,
      ⟨2, 3, extendPacket3 0x11380180⟩,
      ⟨2, 4, extendPacket3 0x812081212210000⟩,
      ⟨2, 5, extendPacket3 0xe200e211400000⟩,
      ⟨4, 5, extendPacket3 0x9a009a01980000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x170017002c000e, extendPacket3 0xf000f0026000f, extendPacket3 0x4848484802a8208a⟩,
      ⟨extendPacket3 0x44004400030004, extendPacket3 0x12001200310022, extendPacket3 0x6018601800332828⟩,
      ⟨extendPacket3 0x90009000c001a, extendPacket3 0x19001900360025, extendPacket3 0x28502850061808a2⟩,
      ⟨extendPacket3 0x170017001b000e, extendPacket3 0xf000f003d000f, extendPacket3 0x4830000⟩], [
      ⟨0, 1, extendPacket3 0x440844080000182b⟩,
      ⟨0, 2, extendPacket3 0x4408440804833029⟩,
      ⟨0, 3, extendPacket3 0x4408440800030282⟩,
      ⟨0, 4, extendPacket3 0x6418641800780000⟩,
      ⟨0, 5, extendPacket3 0x7810a3⟩,
      ⟨1, 2, extendPacket3 0xce90ce904800888⟩,
      ⟨1, 3, extendPacket3 0x41904190000208a⟩,
      ⟨1, 4, extendPacket3 0x64fa64fa00780000⟩,
      ⟨1, 5, extendPacket3 0x1e03029⟩,
      ⟨2, 3, extendPacket3 0x4800282⟩,
      ⟨2, 4, extendPacket3 0x888088802f90000⟩,
      ⟨2, 5, extendPacket3 0x7810a3⟩,
      ⟨3, 4, extendPacket3 0x2010201000000000⟩,
      ⟨4, 5, extendPacket3 0x1e00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe000e000f000c, extendPacket3 0x1e001e00070026, extendPacket3 0x198019804830078⟩,
      ⟨extendPacket3 0xa000a00170014, extendPacket3 0x2c002c000b002a, extendPacket3 0x1980198003031818⟩,
      ⟨extendPacket3 0x1400140018000a, extendPacket3 0x3a003a000c002d, extendPacket3 0x1818181807801860⟩], [
      ⟨0, 1, extendPacket3 0x14201420239038a1⟩,
      ⟨0, 2, extendPacket3 0x14201420268b3029⟩,
      ⟨0, 3, extendPacket3 0x30000⟩,
      ⟨0, 4, extendPacket3 0x1420142000000000⟩,
      ⟨0, 5, extendPacket3 0x60⟩,
      ⟨1, 2, extendPacket3 0xd090d092591281a⟩,
      ⟨1, 3, extendPacket3 0x18⟩,
      ⟨1, 4, extendPacket3 0x483048300000000⟩,
      ⟨1, 5, extendPacket3 0x9a009a00000060⟩,
      ⟨2, 3, extendPacket3 0x4800000⟩,
      ⟨2, 4, extendPacket3 0x910091000000000⟩,
      ⟨2, 5, extendPacket3 0x198019800000000⟩,
      ⟨3, 5, extendPacket3 0x60⟩,
      ⟨4, 5, extendPacket3 0x9a009a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7000700070016, extendPacket3 0x7000700030003, extendPacket3 0xa410a414b001e00⟩,
      ⟨extendPacket3 0x19001900080008, extendPacket3 0x11001100040004, extendPacket3 0xa410a414b001e00⟩], [
      ⟨0, 1, extendPacket3 0x46104616b903ea0⟩,
      ⟨0, 2, extendPacket3 0x419041922083628⟩,
      ⟨0, 4, extendPacket3 0x461046100000000⟩,
      ⟨1, 2, extendPacket3 0xef10ef169112802⟩,
      ⟨1, 4, extendPacket3 0x6e306e300000000⟩,
      ⟨2, 4, extendPacket3 0x888088800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 173 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
