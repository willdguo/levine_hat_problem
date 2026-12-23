import Levine.ChartWalshData.SignedPivot3_1166Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x7c007c003f0071], 6, ![
    ⟨extendPacket1 0x49004900490052, extendPacket1 0x281028102814e06⟩,
    ⟨extendPacket1 0x7a007a007a0034, extendPacket1 0x30c230c230c27908⟩,
    ⟨extendPacket1 0x3c003c003c0008, extendPacket1 0x688068806887f80⟩,
    ⟨extendPacket1 0x28002800280041, extendPacket1 0x7ec47ec47ec47d01⟩,
    ⟨extendPacket1 0x60006000680060, extendPacket1 0x2910291056902910⟩,
    ⟨extendPacket1 0x50005000580050, extendPacket1 0x2860286057e02860⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1b001b007a001b, extendPacket1 0xb000b0002000d, extendPacket1 0x483048310c24c80⟩,
      ⟨extendPacket1 0x140014000f0006, extendPacket1 0xc000c00070013, extendPacket1 0x7800780034800c0c⟩,
      ⟨extendPacket1 0x1a001a001b000e, extendPacket1 0x120012000b0017, extendPacket1 0x198019804803408c⟩,
      ⟨extendPacket1 0x100010021001b, extendPacket1 0x1900190011000d, extendPacket1 0x505050544110000⟩,
      ⟨extendPacket1 0xe000e0040001b, extendPacket1 0x1e001e0018000d, extendPacket1 0x6006600628500000⟩], [
      ⟨0, 1, extendPacket1 0x8f008f308f4591⟩,
      ⟨0, 2, extendPacket1 0x51c⟩,
      ⟨0, 3, extendPacket1 0x834083408bb4fa8⟩,
      ⟨0, 4, extendPacket1 0x9ab09ab00bf4fa8⟩,
      ⟨1, 2, extendPacket1 0x16071607363108bb⟩,
      ⟨1, 3, extendPacket1 0x5ab45ab46ad20000⟩,
      ⟨1, 4, extendPacket1 0x31af31af20600000⟩,
      ⟨2, 3, extendPacket1 0x834083400000282⟩,
      ⟨2, 4, extendPacket1 0x483048304830282⟩,
      ⟨3, 4, extendPacket1 0x4920492048300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x16001600140015, extendPacket1 0x260026000c001a, extendPacket1 0x140a140a30482409⟩,
      ⟨extendPacket1 0xd000d0012001d, extendPacket1 0x2d002d0012001e, extendPacket1 0x1089108942424209⟩,
      ⟨extendPacket1 0x30003001d0002, extendPacket1 0x33003300150021, extendPacket1 0x303030352806600⟩,
      ⟨extendPacket1 0x180018001e0015, extendPacket1 0x3800380026001a, extendPacket1 0x7800780208a0000⟩], [
      ⟨0, 1, extendPacket1 0x120b120b10504591⟩,
      ⟨0, 2, extendPacket1 0x8f008f02824209⟩,
      ⟨0, 3, extendPacket1 0xa390a3940524408⟩,
      ⟨0, 4, extendPacket1 0x9ab09ab00004fa8⟩,
      ⟨0, 5, extendPacket1 0x6e88⟩,
      ⟨1, 2, extendPacket1 0x46a046a00bf031b⟩,
      ⟨1, 3, extendPacket1 0x3030303072e02120⟩,
      ⟨1, 4, extendPacket1 0x21cf21cf10ef2802⟩,
      ⟨1, 5, extendPacket1 0x20062802⟩,
      ⟨2, 3, extendPacket1 0x46a046a408b031b⟩,
      ⟨2, 4, extendPacket1 0x483048300000000⟩,
      ⟨2, 5, extendPacket1 0xd90000⟩,
      ⟨3, 4, extendPacket1 0x2140214000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x7a007a00060021, extendPacket1 0x20002001e0018, extendPacket1 0x10c210c206064411⟩,
      ⟨extendPacket1 0xf000f000a0011, extendPacket1 0x70007002a0028, extendPacket1 0x34cb34cb01864141⟩,
      ⟨extendPacket1 0x1500150018000c, extendPacket1 0x15001500380036, extendPacket1 0x2409240907800550⟩], [
      ⟨0, 1, extendPacket1 0x10ef10ef00000da1⟩,
      ⟨0, 2, extendPacket1 0x2820c38⟩,
      ⟨0, 3, extendPacket1 0xc38⟩,
      ⟨0, 4, extendPacket1 0x8f008f00000ba0⟩,
      ⟨0, 5, extendPacket1 0x2824408⟩,
      ⟨1, 2, extendPacket1 0x16ee16ee06670000⟩,
      ⟨1, 3, extendPacket1 0xa390a3900000000⟩,
      ⟨1, 4, extendPacket1 0x288d288d02824112⟩,
      ⟨1, 5, extendPacket1 0x231b0942⟩,
      ⟨2, 3, extendPacket1 0x660000⟩,
      ⟨2, 4, extendPacket1 0x40c040c0000031b⟩,
      ⟨2, 5, extendPacket1 0x4830942⟩,
      ⟨3, 4, extendPacket1 0x660199⟩,
      ⟨3, 5, extendPacket1 0x200608db⟩,
      ⟨4, 5, extendPacket1 0x14608db⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19001900090008, extendPacket1 0x21002100190004, extendPacket1 0x2a802a8028053300⟩,
      ⟨extendPacket1 0x2a002a00050013, extendPacket1 0x220022002d0009, extendPacket1 0x8a208a228053300⟩,
      ⟨extendPacket1 0x2000200090008, extendPacket1 0x2a002a00190004, extendPacket1 0x2222222200000000⟩], [
      ⟨0, 1, extendPacket1 0x2050205002e43030⟩,
      ⟨0, 2, extendPacket1 0x4830a39⟩,
      ⟨0, 3, extendPacket1 0xad00ad000000ba0⟩,
      ⟨0, 4, extendPacket1 0x4830000⟩,
      ⟨0, 5, extendPacket1 0xd90000⟩,
      ⟨1, 2, extendPacket1 0x22843912⟩,
      ⟨1, 3, extendPacket1 0x22d222d200003912⟩,
      ⟨1, 4, extendPacket1 0x22840000⟩,
      ⟨1, 5, extendPacket1 0x8dd08dd22840000⟩,
      ⟨2, 3, extendPacket1 0x8040000⟩,
      ⟨3, 4, extendPacket1 0x8040000⟩,
      ⟨3, 5, extendPacket1 0xe900e908040000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc000c0003000a, extendPacket1 0x34003400330025, extendPacket1 0x348034803031860⟩,
      ⟨extendPacket1 0x17001700170004, extendPacket1 0x3f003f003f0032, extendPacket1 0x348034803031860⟩], [
      ⟨0, 1, extendPacket1 0x2e402e400001110⟩,
      ⟨0, 2, extendPacket1 0x40c040c06010000⟩,
      ⟨0, 3, extendPacket1 0xeba0eba06010000⟩,
      ⟨0, 4, extendPacket1 0x9240924000049a9⟩,
      ⟨0, 5, extendPacket1 0x60⟩,
      ⟨1, 2, extendPacket1 0xe900e900661832⟩,
      ⟨1, 3, extendPacket1 0x20502050025b0000⟩,
      ⟨1, 4, extendPacket1 0x2140214000005002⟩,
      ⟨1, 5, extendPacket1 0x225d0060⟩,
      ⟨2, 3, extendPacket1 0xe900e900000000⟩,
      ⟨2, 5, extendPacket1 0x1460060⟩,
      ⟨3, 4, extendPacket1 0x2140214000000000⟩,
      ⟨3, 5, extendPacket1 0x21400000⟩,
      ⟨4, 5, extendPacket1 0x60⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1166 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1166 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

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

end Levine.ChartWalshPrice.SignedPivot3_1166
