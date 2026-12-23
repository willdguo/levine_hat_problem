import Levine.ChartWalshData.SignedPivot4_5777Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5777 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5777 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5777 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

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

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xa700a300a900a8], 7, ![
    ⟨extendPacket2 0x610061005200c9, extendPacket2 0x50415041620236c1⟩,
    ⟨extendPacket2 0x820044003c0052, extendPacket2 0x7e227c2806886202⟩,
    ⟨extendPacket2 0xa800a80061003c, extendPacket2 0x6680668050410688⟩,
    ⟨extendPacket2 0x50005000280028, extendPacket2 0x46404647ec47ec4⟩,
    ⟨extendPacket2 0x94008200400040, extendPacket2 0x60087e2204500450⟩,
    ⟨extendPacket2 0x40004000780078, extendPacket2 0x45004507aa07aa0⟩,
    ⟨extendPacket2 0xa000a000a000a0, extendPacket2 0x1900190019001900⟩], [
    ⟨16, [
      ⟨extendPacket2 0xa8001400140012, extendPacket2 0x4000a000a0012, extendPacket2 0x6600484830484242⟩,
      ⟨extendPacket2 0xf5002a0012007c, extendPacket2 0x11001400110014, extendPacket2 0x304808a2660002d0⟩,
      ⟨extendPacket2 0xb0021007c002a, extendPacket2 0x27002100120022, extendPacket2 0x4c80441102d008a2⟩,
      ⟨extendPacket2 0x7c0004002100f1, extendPacket2 0x34002200140031, extendPacket2 0x2d0007844114830⟩,
      ⟨extendPacket2 0x6000b001d0012, extendPacket2 0x3a003500160012, extendPacket2 0x1818048310890000⟩], [
      ⟨0, 1, extendPacket2 0x5eb8553064b10000⟩,
      ⟨0, 2, extendPacket2 0x28204cb425c24c2⟩,
      ⟨0, 3, extendPacket2 0x117040f022f14902⟩,
      ⟨0, 4, extendPacket2 0x208a110b22080632⟩,
      ⟨0, 5, extendPacket2 0x518840de000000f8⟩,
      ⟨1, 2, extendPacket2 0x2988092446b922a5⟩,
      ⟨1, 3, extendPacket2 0x2988090a027b0971⟩,
      ⟨1, 4, extendPacket2 0x29881cb1027b022f⟩,
      ⟨1, 5, extendPacket2 0x26b8049e00004026⟩,
      ⟨2, 3, extendPacket2 0x11700000⟩,
      ⟨2, 4, extendPacket2 0x2820000117004b0⟩,
      ⟨2, 5, extendPacket2 0x5504cb00000000⟩,
      ⟨3, 4, extendPacket2 0x208a000000000989⟩,
      ⟨3, 5, extendPacket2 0x73000000000000⟩,
      ⟨4, 5, extendPacket2 0x208a002e000000f8⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2100a800750014, extendPacket2 0x210004000e000c, extendPacket2 0x4411660028054848⟩,
      ⟨extendPacket2 0x13001f002a0004, extendPacket2 0x4b003f00210034, extendPacket2 0x300320c108a21818⟩,
      ⟨extendPacket2 0x1e00c100190041, extendPacket2 0x56004100240049, extendPacket2 0x410a414120c15005⟩,
      ⟨extendPacket2 0x3000800020001, extendPacket2 0x63004400290059, extendPacket2 0x1111078000660055⟩,
      ⟨extendPacket2 0x1500a800750014, extendPacket2 0x710004000e000c, extendPacket2 0x2409000000000000⟩], [
      ⟨0, 1, extendPacket2 0x69562d6560010000⟩,
      ⟨0, 2, extendPacket2 0x408b425c35b2⟩,
      ⟨0, 3, extendPacket2 0x1103007b29ae5872⟩,
      ⟨0, 4, extendPacket2 0x3189005500001595⟩,
      ⟨0, 5, extendPacket2 0x408b04cb600115c0⟩,
      ⟨0, 6, extendPacket2 0x957095f00001a2e⟩,
      ⟨1, 2, extendPacket2 0x69030d9442a56001⟩,
      ⟨1, 3, extendPacket2 0x208a244109240000⟩,
      ⟨1, 4, extendPacket2 0x5e9e241400000000⟩,
      ⟨1, 5, extendPacket2 0x1854244100000000⟩,
      ⟨1, 6, extendPacket2 0x441d441500004209⟩,
      ⟨2, 3, extendPacket2 0x4b009dd00f8⟩,
      ⟨2, 4, extendPacket2 0x220804b00000041d⟩,
      ⟨2, 5, extendPacket2 0x4cb408b041d⟩,
      ⟨2, 6, extendPacket2 0x9020b8800000000⟩,
      ⟨3, 4, extendPacket2 0x9dc⟩,
      ⟨3, 5, extendPacket2 0x9240989⟩,
      ⟨4, 5, extendPacket2 0x208a000000000055⟩,
      ⟨4, 6, extendPacket2 0x902000000000055⟩,
      ⟨5, 6, extendPacket2 0x957000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a001c000f0006, extendPacket2 0x6004e0007001e, extendPacket2 0x8a2034804830606⟩,
      ⟨extendPacket2 0x1b0007001b0002, extendPacket2 0xf0053000d002a, extendPacket2 0x4c80004b04830606⟩,
      ⟨extendPacket2 0x160013000f0006, extendPacket2 0x1200590007001e, extendPacket2 0x140a030300000000⟩,
      ⟨extendPacket2 0xd001c000f0006, extendPacket2 0x1d004e0007001e, extendPacket2 0x5028000000000000⟩], [
      ⟨0, 1, extendPacket2 0x5eb80def40270000⟩,
      ⟨0, 2, extendPacket2 0x2821742425c0000⟩,
      ⟨0, 3, extendPacket2 0x7b40720000⟩,
      ⟨0, 4, extendPacket2 0x5188000000000000⟩,
      ⟨0, 5, extendPacket2 0x448⟩,
      ⟨0, 6, extendPacket2 0x90a00000000⟩,
      ⟨1, 2, extendPacket2 0x351f1e1d42a50282⟩,
      ⟨1, 3, extendPacket2 0x3eb9007b04b00000⟩,
      ⟨1, 4, extendPacket2 0x37bb0dba0000022f⟩,
      ⟨1, 5, extendPacket2 0x282⟩,
      ⟨1, 6, extendPacket2 0x92400000000⟩,
      ⟨2, 3, extendPacket2 0x2820000408b0055⟩,
      ⟨2, 4, extendPacket2 0x2208061c000004e5⟩,
      ⟨2, 6, extendPacket2 0x90a00000000⟩,
      ⟨3, 4, extendPacket2 0x208a007b000000ad⟩,
      ⟨3, 5, extendPacket2 0x55⟩,
      ⟨4, 6, extendPacket2 0x92400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1d000f00060016, extendPacket2 0x350017001b0026, extendPacket2 0x528004830a140a0a⟩,
      ⟨extendPacket2 0x8001b00090007, extendPacket2 0x44001d001c0047, extendPacket2 0x7f8004830a140a0a⟩,
      ⟨extendPacket2 0x5000f00060016, extendPacket2 0x590017001b0026, extendPacket2 0x2d00000000000000⟩], [
      ⟨0, 1, extendPacket2 0x6dc0556542a54026⟩,
      ⟨0, 2, extendPacket2 0x282551e00002208⟩,
      ⟨0, 3, extendPacket2 0x110b09dd588a⟩,
      ⟨0, 4, extendPacket2 0x117000550000⟩,
      ⟨0, 5, extendPacket2 0x5188000000000d94⟩,
      ⟨0, 6, extendPacket2 0x51880000000018ac⟩,
      ⟨1, 2, extendPacket2 0x241c57b2464022a5⟩,
      ⟨1, 3, extendPacket2 0x2449117009240000⟩,
      ⟨1, 4, extendPacket2 0x759413a700550000⟩,
      ⟨1, 5, extendPacket2 0x282⟩,
      ⟨1, 6, extendPacket2 0x22f⟩,
      ⟨2, 3, extendPacket2 0x4b009240000⟩,
      ⟨2, 4, extendPacket2 0x2820000041c0000⟩,
      ⟨2, 5, extendPacket2 0x28200000000041d⟩,
      ⟨2, 6, extendPacket2 0xb800000000000ad⟩,
      ⟨3, 4, extendPacket2 0x7b00000000⟩,
      ⟨3, 5, extendPacket2 0x989⟩,
      ⟨3, 6, extendPacket2 0x902000000001801⟩,
      ⟨4, 6, extendPacket2 0x902000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777
