import Levine.ChartWalshData.SignedPivot4_3323Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x23002300170022], 7, ![
    ⟨extendPacket5 0xb100b100910091, extendPacket5 0x621062106410641⟩,
    ⟨extendPacket5 0x54005400320054, extendPacket5 0x7e687e6866127e68⟩,
    ⟨extendPacket5 0x88008800880088, extendPacket5 0x2c802c802c802c80⟩,
    ⟨extendPacket5 0x40004000400040, extendPacket5 0x604060406040604⟩,
    ⟨extendPacket5 0x62006200200062, extendPacket5 0x6002600200606002⟩,
    ⟨extendPacket5 0x50005000740050, extendPacket5 0x61006107e080610⟩,
    ⟨extendPacket5 0x80008000800080, extendPacket5 0x5300530053005300⟩], [
    ⟨16, [
      ⟨extendPacket5 0x72007200720019, extendPacket5 0x380038000a0005, extendPacket5 0x6006600660060a41⟩,
      ⟨extendPacket5 0xc000c000120014, extendPacket5 0x4800480012000a, extendPacket5 0x5500550044224848⟩,
      ⟨extendPacket5 0x250025000b00ea, extendPacket5 0x4b004b00170014, extendPacket5 0x210c210c04834c80⟩,
      ⟨extendPacket5 0x1c001c00060022, extendPacket5 0x4e004e002a0018, extendPacket5 0x528052818060606⟩,
      ⟨extendPacket5 0x70007002d002b, extendPacket5 0x530053002d0035, extendPacket5 0x4b004b10890891⟩,
      ⟨extendPacket5 0xc000c00140026, extendPacket5 0x6600660038003a, extendPacket5 0x7800782828001e⟩,
      ⟨extendPacket5 0x21002100720019, extendPacket5 0x690069000a0005, extendPacket5 0x1111111100000000⟩], [
      ⟨0, 1, extendPacket5 0x1ad51ad520eb04d4⟩,
      ⟨0, 2, extendPacket5 0xf080f08270a0780⟩,
      ⟨0, 3, extendPacket5 0x49d049d07e10780⟩,
      ⟨0, 4, extendPacket5 0x27232723030f031d⟩,
      ⟨0, 5, extendPacket5 0x31d031d16e9049d⟩,
      ⟨1, 2, extendPacket5 0x655565550b874d56⟩,
      ⟨1, 3, extendPacket5 0x2b362b3661804ad6⟩,
      ⟨1, 4, extendPacket5 0x416b416b61e1410a⟩,
      ⟨1, 5, extendPacket5 0x537e537e31822b1f⟩,
      ⟨1, 6, extendPacket5 0x4217421700000000⟩,
      ⟨2, 3, extendPacket5 0xf080f082f820000⟩,
      ⟨2, 4, extendPacket5 0x651d651d08880000⟩,
      ⟨2, 5, extendPacket5 0x31d031d1688049d⟩,
      ⟨2, 6, extendPacket5 0x31d031d00000000⟩,
      ⟨3, 4, extendPacket5 0x2397239700610000⟩,
      ⟨3, 5, extendPacket5 0x31d031d0b87031d⟩,
      ⟨3, 6, extendPacket5 0x49d049d00000000⟩,
      ⟨4, 5, extendPacket5 0x208a208a036e208a⟩,
      ⟨4, 6, extendPacket5 0x208a208a00000000⟩,
      ⟨5, 6, extendPacket5 0x780078000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc800c80019002f, extendPacket5 0xc000c00050017, extendPacket5 0x2a802a800a410483⟩,
      ⟨extendPacket5 0x2d002d002b0011, extendPacket5 0xf000f00070041, extendPacket5 0x4209420940925500⟩,
      ⟨extendPacket5 0x1b001b004600e2, extendPacket5 0x1d001d00220050, extendPacket5 0x40a140a118183300⟩,
      ⟨extendPacket5 0x4000400fc0027, extendPacket5 0x22002200240053, extendPacket5 0x2828282852804803⟩,
      ⟨extendPacket5 0xc800c8001f0018, extendPacket5 0xc000c002f006c, extendPacket5 0x4b2a80⟩], [
      ⟨0, 1, extendPacket5 0x7a907a946f90000⟩,
      ⟨0, 2, extendPacket5 0x4b404b407800b95⟩,
      ⟨0, 3, extendPacket5 0x610780⟩,
      ⟨0, 4, extendPacket5 0x29002900000000⟩,
      ⟨0, 5, extendPacket5 0x8e90780⟩,
      ⟨0, 6, extendPacket5 0x1141⟩,
      ⟨1, 2, extendPacket5 0x4d1f4d1f049d6d95⟩,
      ⟨1, 3, extendPacket5 0x282b282b208a2802⟩,
      ⟨1, 4, extendPacket5 0x6180618000007800⟩,
      ⟨1, 5, extendPacket5 0x282b282b5b972802⟩,
      ⟨1, 6, extendPacket5 0x20c3⟩,
      ⟨2, 3, extendPacket5 0x28020780⟩,
      ⟨2, 4, extendPacket5 0x6180618000004597⟩,
      ⟨2, 5, extendPacket5 0x1a8f0780⟩,
      ⟨2, 6, extendPacket5 0x49d⟩,
      ⟨3, 5, extendPacket5 0x8880000⟩,
      ⟨4, 6, extendPacket5 0x2397⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1400140060000d, extendPacket5 0xa000a0018000f, extendPacket5 0x484848480660002d⟩,
      ⟨extendPacket5 0xea00ea00110004, extendPacket5 0x14001400410022, extendPacket5 0x4c804c8014410078⟩,
      ⟨extendPacket5 0xf000f001a0009, extendPacket5 0x1700170056002d, extendPacket5 0x4c804c818600055⟩,
      ⟨extendPacket5 0x1400140025000d, extendPacket5 0xa000a0069000f, extendPacket5 0x9090000⟩,
      ⟨extendPacket5 0x1400140017000d, extendPacket5 0xa000a006b000f, extendPacket5 0x3480000⟩], [
      ⟨0, 1, extendPacket5 0x480048246408e9⟩,
      ⟨0, 2, extendPacket5 0x4b404b4270a0c5c⟩,
      ⟨0, 3, extendPacket5 0x610000⟩,
      ⟨0, 4, extendPacket5 0x4b404b400000000⟩,
      ⟨0, 5, extendPacket5 0x1e61049d⟩,
      ⟨1, 2, extendPacket5 0x2cfe2cfe0f080028⟩,
      ⟨1, 3, extendPacket5 0x49ca49ca0000037c⟩,
      ⟨1, 4, extendPacket5 0x6969696900610000⟩,
      ⟨1, 5, extendPacket5 0x11080bbd⟩,
      ⟨1, 6, extendPacket5 0x7800000⟩,
      ⟨2, 3, extendPacket5 0xf080000⟩,
      ⟨2, 4, extendPacket5 0x651d651d0c660000⟩,
      ⟨2, 5, extendPacket5 0x1e000c15⟩,
      ⟨3, 4, extendPacket5 0x610000⟩,
      ⟨3, 5, extendPacket5 0x31d⟩,
      ⟨4, 5, extendPacket5 0x12070000⟩,
      ⟨4, 6, extendPacket5 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x220022002600d8, extendPacket5 0x180018003a0024, extendPacket5 0x606060618062a80⟩,
      ⟨extendPacket5 0x290029000d0005, extendPacket5 0x2d002d003d004b, extendPacket5 0xa140a1402852828⟩,
      ⟨extendPacket5 0xb000b0023000c, extendPacket5 0x35003500430066, extendPacket5 0xc120c12300302a8⟩,
      ⟨extendPacket5 0x220022002800d8, extendPacket5 0x18001800540024, extendPacket5 0x2a800000⟩], [
      ⟨0, 1, extendPacket5 0x28022802048f362a⟩,
      ⟨0, 2, extendPacket5 0xc3c0c3c23850c5c⟩,
      ⟨0, 3, extendPacket5 0x3340334048f0000⟩,
      ⟨0, 4, extendPacket5 0x23be23be030f0000⟩,
      ⟨0, 5, extendPacket5 0x12070000⟩,
      ⟨0, 6, extendPacket5 0x48f1688⟩,
      ⟨1, 2, extendPacket5 0x4123412324052cfe⟩,
      ⟨1, 3, extendPacket5 0x20a320a3030f282a⟩,
      ⟨1, 4, extendPacket5 0x8a108a1208a0000⟩,
      ⟨1, 5, extendPacket5 0x280228020b87282a⟩,
      ⟨1, 6, extendPacket5 0x48f2802⟩,
      ⟨2, 3, extendPacket5 0xc150c15048f0000⟩,
      ⟨2, 4, extendPacket5 0x410a410a00000000⟩,
      ⟨2, 5, extendPacket5 0xf080f080b870000⟩,
      ⟨2, 6, extendPacket5 0x888049d⟩,
      ⟨3, 4, extendPacket5 0x2397239700000000⟩,
      ⟨3, 5, extendPacket5 0x31d031d19800000⟩,
      ⟨4, 5, extendPacket5 0x2397239712070000⟩,
      ⟨5, 6, extendPacket5 0x12070000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x26002600c800c8, extendPacket5 0x3a003a000c000c, extendPacket5 0x140a140a2a802a80⟩,
      ⟨extendPacket5 0x1f001f00080008, extendPacket5 0x3f003f00440044, extendPacket5 0x140a140a2a802a80⟩], [
      ⟨0, 1, extendPacket5 0x390a390a00001980⟩,
      ⟨0, 2, extendPacket5 0xc3c0c3c0f080f08⟩,
      ⟨0, 3, extendPacket5 0x7800780⟩,
      ⟨0, 4, extendPacket5 0x208a208a00000000⟩,
      ⟨0, 5, extendPacket5 0x19800000⟩,
      ⟨0, 6, extendPacket5 0x16881688⟩,
      ⟨1, 2, extendPacket5 0x502b502b00000000⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨1, 6, extendPacket5 0x24052802⟩,
      ⟨2, 3, extendPacket5 0x2f820780⟩,
      ⟨2, 4, extendPacket5 0x410a410a00000000⟩,
      ⟨2, 6, extendPacket5 0x888049d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd800d80003001d, extendPacket5 0x24002400530027, extendPacket5 0x2a802a80211202a8⟩,
      ⟨extendPacket5 0x80008000e001c, extendPacket5 0x440044006e004e, extendPacket5 0x2a802a80211202a8⟩], [
      ⟨0, 1, extendPacket5 0x19801980079219a8⟩,
      ⟨0, 2, extendPacket5 0xf080f0828020888⟩,
      ⟨0, 3, extendPacket5 0x7800780⟩,
      ⟨0, 5, extendPacket5 0x780078019800780⟩,
      ⟨0, 6, extendPacket5 0x1688168811081688⟩,
      ⟨1, 2, extendPacket5 0x24170000⟩,
      ⟨1, 3, extendPacket5 0x120028⟩,
      ⟨1, 4, extendPacket5 0x23970000⟩,
      ⟨1, 5, extendPacket5 0x2802280223970028⟩,
      ⟨1, 6, extendPacket5 0x2802280200000028⟩,
      ⟨2, 3, extendPacket5 0x270a0780⟩,
      ⟨2, 5, extendPacket5 0x780078000000780⟩,
      ⟨2, 6, extendPacket5 0x49d049d030f049d⟩,
      ⟨3, 6, extendPacket5 0x7800000⟩,
      ⟨4, 6, extendPacket5 0x30f0000⟩,
      ⟨5, 6, extendPacket5 0x7800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
