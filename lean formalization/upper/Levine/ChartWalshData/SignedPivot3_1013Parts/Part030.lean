import Levine.ChartWalshData.SignedPivot3_1013Parts.Part029

namespace Levine.ChartWalshPrice.SignedPivot3_1013

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x46000a00060044], 6, ![
    ⟨extendPacket4 0x11001100110011, extendPacket4 0x5541554155415541⟩,
    ⟨extendPacket4 0x62007400160032, extendPacket4 0x690277081e0a6312⟩,
    ⟨extendPacket4 0x8006a00080008, extendPacket4 0x7f8016827f807f80⟩,
    ⟨extendPacket4 0x10004000400010, extendPacket4 0x140a040a040014⟩,
    ⟨extendPacket4 0x20002000200020, extendPacket4 0x560056005600560⟩,
    ⟨extendPacket4 0x74005000500074, extendPacket4 0x77080a100a107708⟩], [
    ⟨16, [
      ⟨extendPacket4 0x19001100160011, extendPacket4 0x5000100020001, extendPacket4 0x20c155001e004141⟩,
      ⟨extendPacket4 0x1007400190019, extendPacket4 0x9000200050005, extendPacket4 0x444433000a4120c1⟩,
      ⟨extendPacket4 0x72007b00710018, extendPacket4 0xa00050019000c, extendPacket4 0x6006030312210780⟩,
      ⟨extendPacket4 0x9001e007e0012, extendPacket4 0xd0006001e0012, extendPacket4 0x285618006606600⟩,
      ⟨extendPacket4 0x7a000f00160011, extendPacket4 0xe000700020001, extendPacket4 0x606048300000000⟩], [
      ⟨0, 1, extendPacket4 0x64a85637187467e8⟩,
      ⟨0, 2, extendPacket4 0x64044a0006107e9⟩,
      ⟨0, 3, extendPacket4 0x61000014410502⟩,
      ⟨0, 4, extendPacket4 0x610502⟩,
      ⟨1, 2, extendPacket4 0x220222160c352200⟩,
      ⟨1, 3, extendPacket4 0x2121000000000321⟩,
      ⟨1, 4, extendPacket4 0x14206341⟩,
      ⟨2, 3, extendPacket4 0x1ab0000000001ab⟩,
      ⟨2, 4, extendPacket4 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11007100060008, extendPacket4 0x10019002a0004, extendPacket4 0x5500122106060780⟩,
      ⟨extendPacket4 0x73007e00170001, extendPacket4 0x3001e002b0009, extendPacket4 0x3003066003030505⟩,
      ⟨extendPacket4 0x8000100180009, extendPacket4 0x40029002c000d, extendPacket4 0x6600144107800285⟩,
      ⟨extendPacket4 0x7b007100090008, extendPacket4 0x70019002d0004, extendPacket4 0x303000002850000⟩], [
      ⟨0, 1, extendPacket4 0x31a8035603370788⟩,
      ⟨0, 2, extendPacket4 0x4701000001a104a9⟩,
      ⟨0, 3, extendPacket4 0x7940502⟩,
      ⟨0, 4, extendPacket4 0x56300000000⟩,
      ⟨0, 5, extendPacket4 0x144100000000⟩,
      ⟨1, 2, extendPacket4 0x2202063506350514⟩,
      ⟨1, 3, extendPacket4 0x6350321⟩,
      ⟨1, 4, extendPacket4 0x112200000000⟩,
      ⟨2, 3, extendPacket4 0x33701bd⟩,
      ⟨2, 4, extendPacket4 0x6100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18001400070003, extendPacket4 0xc001a00030013, extendPacket4 0x1e00282803030033⟩,
      ⟨extendPacket4 0x1600050008001a, extendPacket4 0x22001b00040016, extendPacket4 0x1e002828078008a2⟩,
      ⟨extendPacket4 0x180014000f000b, extendPacket4 0xc001a00070017, extendPacket4 0x4830891⟩], [
      ⟨0, 1, extendPacket4 0x1420235e079401ca⟩,
      ⟨0, 2, extendPacket4 0x1420000001a108e1⟩,
      ⟨0, 3, extendPacket4 0x14200a0a00000000⟩,
      ⟨0, 4, extendPacket4 0x112200004120⟩,
      ⟨0, 5, extendPacket4 0x1420000000000000⟩,
      ⟨1, 2, extendPacket4 0x929000002960016⟩,
      ⟨1, 3, extendPacket4 0x929000000000000⟩,
      ⟨1, 4, extendPacket4 0x114300004141⟩,
      ⟨1, 5, extendPacket4 0xba1000000000000⟩,
      ⟨2, 3, extendPacket4 0x323000000000000⟩,
      ⟨2, 4, extendPacket4 0x61⟩,
      ⟨2, 5, extendPacket4 0x323000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7000a00110002, extendPacket4 0x23001c0001001a, extendPacket4 0x410a08a214412222⟩,
      ⟨extendPacket4 0x1e001b00760013, extendPacket4 0x26001d001a001b, extendPacket4 0x410a08a211442222⟩,
      ⟨extendPacket4 0x7000a00790002, extendPacket4 0x23001c001d001a, extendPacket4 0x5050000⟩], [
      ⟨0, 1, extendPacket4 0x882035615e023ca⟩,
      ⟨0, 2, extendPacket4 0x4b2a008203370000⟩,
      ⟨0, 3, extendPacket4 0xa0a13d50000⟩,
      ⟨0, 4, extendPacket4 0x112214414120⟩,
      ⟨0, 5, extendPacket4 0x288000000000000⟩,
      ⟨1, 2, extendPacket4 0x323000006350000⟩,
      ⟨1, 3, extendPacket4 0x6350000⟩,
      ⟨1, 4, extendPacket4 0x114300004141⟩,
      ⟨1, 5, extendPacket4 0xba1000000000000⟩,
      ⟨2, 3, extendPacket4 0x3370000⟩,
      ⟨2, 5, extendPacket4 0x929000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1013
