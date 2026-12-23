import Levine.ChartWalshData.SignedPivot4_513Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_513

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 513 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x9c009c00110017], 7, ![
    ⟨extendPacket0 0xb100b1004200b1, extendPacket0 0x4821482165264821⟩,
    ⟨extendPacket0 0x92009200a40052, extendPacket0 0x7b227b2265086522⟩,
    ⟨extendPacket0 0xa400a400c800c8, extendPacket0 0x6508650861806180⟩,
    ⟨extendPacket0 0xd000d000b100b4, extendPacket0 0x1e041e044821650c⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x30003000300030⟩,
    ⟨extendPacket0 0x40004000800080, extendPacket0 0x34003401d401d40⟩,
    ⟨extendPacket0 0xc800c800c000c0, extendPacket0 0x618061801e001e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x36003600c8002e, extendPacket0 0x600060004000e, extendPacket0 0x1e001e0061806006⟩,
      ⟨extendPacket0 0x350035003b000b, extendPacket0 0x150015000d0017, extendPacket0 0x2409240948034803⟩,
      ⟨extendPacket0 0x16001600c60063, extendPacket0 0x16001600130023, extendPacket0 0x12121212001e3003⟩,
      ⟨extendPacket0 0xc600c6000e00fc, extendPacket0 0x1e001e0017002c, extendPacket0 0x1e001e210c08c4⟩,
      ⟨extendPacket0 0xf100f100fd003a, extendPacket0 0x210021001e0036, extendPacket0 0xa410a41089110c2⟩,
      ⟨extendPacket0 0x2000200c8002e, extendPacket0 0x2a002a0004000e, extendPacket0 0x2244224400000000⟩], [
      ⟨0, 1, extendPacket0 0x6a406a4060326a40⟩,
      ⟨0, 2, extendPacket0 0x4d794d7941474141⟩,
      ⟨0, 3, extendPacket0 0x4b334b00⟩,
      ⟨0, 4, extendPacket0 0x807080760320a41⟩,
      ⟨0, 5, extendPacket0 0x9cd09cd00001801⟩,
      ⟨1, 2, extendPacket0 0x6678667801ca61c7⟩,
      ⟨1, 3, extendPacket0 0x217321734b332086⟩,
      ⟨1, 4, extendPacket0 0x3941394100004141⟩,
      ⟨1, 5, extendPacket0 0x22cc22cc00002140⟩,
      ⟨2, 3, extendPacket0 0x38c038c40b80780⟩,
      ⟨2, 4, extendPacket0 0x5c605c601f901c6⟩,
      ⟨2, 5, extendPacket0 0x1406⟩,
      ⟨3, 4, extendPacket0 0x27502754af90000⟩,
      ⟨3, 5, extendPacket0 0x2460246000001c6⟩,
      ⟨4, 5, extendPacket0 0x1240⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x230023004c00c8, extendPacket0 0x3000300160004, extendPacket0 0x3300330004b06180⟩,
      ⟨extendPacket0 0x150015001b0005, extendPacket0 0x50005001d0009, extendPacket0 0x2d002d0000330909⟩,
      ⟨extendPacket0 0xf300f3000a00f9, extendPacket0 0xb000b00250025, extendPacket0 0x505050510c220c1⟩,
      ⟨extendPacket0 0x3000300f90034, extendPacket0 0x130013002c0028, extendPacket0 0x1111111114414848⟩,
      ⟨extendPacket0 0xf000f0004c00c8, extendPacket0 0x18001800160004, extendPacket0 0xa140a1400000000⟩], [
      ⟨0, 1, extendPacket0 0x4334433407802140⟩,
      ⟨0, 2, extendPacket0 0x4946494640b84087⟩,
      ⟨0, 3, extendPacket0 0x8070807470b408b⟩,
      ⟨0, 4, extendPacket0 0x33003307b30000⟩,
      ⟨0, 5, extendPacket0 0x15f34af5⟩,
      ⟨1, 2, extendPacket0 0x6781678107800000⟩,
      ⟨1, 3, extendPacket0 0x275027500000000⟩,
      ⟨1, 4, extendPacket0 0x19f819f800330000⟩,
      ⟨1, 5, extendPacket0 0x20b5⟩,
      ⟨2, 3, extendPacket0 0x780078041720000⟩,
      ⟨2, 4, extendPacket0 0x1ca0000⟩,
      ⟨2, 5, extendPacket0 0x78001c6⟩,
      ⟨3, 4, extendPacket0 0x275027500330000⟩,
      ⟨3, 5, extendPacket0 0x127301ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x630063002e002b, extendPacket0 0x23002300070007, extendPacket0 0x30033003210c0483⟩,
      ⟨extendPacket0 0x34003400f30031, extendPacket0 0x2c002c00090021, extendPacket0 0x3048304828051441⟩,
      ⟨extendPacket0 0x1700170015001a, extendPacket0 0x2f002f000a0026, extendPacket0 0x4b004b090910c2⟩], [
      ⟨0, 1, extendPacket0 0x308c308c208c4087⟩,
      ⟨0, 2, extendPacket0 0x1f901f9270c4087⟩,
      ⟨0, 3, extendPacket0 0x3300332acd0000⟩,
      ⟨0, 5, extendPacket0 0x1ca01ca00001273⟩,
      ⟨1, 2, extendPacket0 0x373f373f064a4141⟩,
      ⟨1, 3, extendPacket0 0x34b334b30b8b0000⟩,
      ⟨1, 5, extendPacket0 0x21402140000015f3⟩,
      ⟨2, 5, extendPacket0 0x23062306000015c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2100210035001f, extendPacket0 0x290029001a002f, extendPacket0 0x4444444409093048⟩,
      ⟨extendPacket0 0x22002200240014, extendPacket0 0x3a003a00220038, extendPacket0 0x4444444448483048⟩,
      ⟨extendPacket0 0x2100210031001f, extendPacket0 0x2900290028002f, extendPacket0 0x41410000⟩], [
      ⟨0, 1, extendPacket0 0x38c038c00002140⟩,
      ⟨0, 2, extendPacket0 0x44b444b400004172⟩,
      ⟨0, 3, extendPacket0 0x2460246000040b8⟩,
      ⟨0, 4, extendPacket0 0x488c488c00000000⟩,
      ⟨0, 5, extendPacket0 0x1ca01ca00001240⟩,
      ⟨1, 2, extendPacket0 0x4334433400006674⟩,
      ⟨1, 3, extendPacket0 0x40c040c408b40b8⟩,
      ⟨1, 4, extendPacket0 0xa410a4101ca2140⟩,
      ⟨1, 5, extendPacket0 0x2140214001ca1240⟩,
      ⟨2, 3, extendPacket0 0x64a⟩,
      ⟨2, 4, extendPacket0 0x5c605c600000000⟩,
      ⟨2, 5, extendPacket0 0x2306230600001240⟩,
      ⟨3, 4, extendPacket0 0x24602460a4101ca⟩,
      ⟨3, 5, extendPacket0 0xa410000⟩,
      ⟨4, 5, extendPacket0 0x1ca01ca00001240⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_513
