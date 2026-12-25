import Levine.ChartWalshData.SignedPivot4_3021Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_3021

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3021 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x73007300360037, 0x69006900690068], 6, ![
    ⟨extendPacket0 0xbc00bc00620011, extendPacket0 0x2e882e8865025541⟩,
    ⟨extendPacket0 0x19001900310062, extendPacket0 0x2ac12ac155216502⟩,
    ⟨extendPacket0 0xaa00aa00800080, extendPacket0 0x3082308229042904⟩,
    ⟨extendPacket0 0x80008000940094, extendPacket0 0x2904290451685168⟩,
    ⟨extendPacket0 0x58005800700070, extendPacket0 0x7c907c9003700370⟩,
    ⟨extendPacket0 0xe000e000c800c8, extendPacket0 0x2a602a6055805580⟩], [
    ⟨16, [
      ⟨extendPacket0 0x41004100530012, extendPacket0 0x12001200030012, extendPacket0 0x4411441130030660⟩,
      ⟨extendPacket0 0xf200f200140003, extendPacket0 0x140014000c0013, extendPacket0 0xc120c1250280033⟩,
      ⟨extendPacket0 0x4e004e00250006, extendPacket0 0x150015000e001e, extendPacket0 0x4092409224090618⟩,
      ⟨extendPacket0 0x5c005c00120017, extendPacket0 0x2100210011001f, extendPacket0 0x4c804c84422004b⟩,
      ⟨extendPacket0 0x45004500530012, extendPacket0 0x23002300030012, extendPacket0 0xc210c2100000000⟩,
      ⟨extendPacket0 0x4000400530012, extendPacket0 0x31003100030012, extendPacket0 0x78007800000000⟩], [
      ⟨0, 1, extendPacket0 0xe970e9735930000⟩,
      ⟨0, 2, extendPacket0 0x8a608a665910059⟩,
      ⟨0, 3, extendPacket0 0x65910059⟩,
      ⟨0, 4, extendPacket0 0x482d482d45ae0038⟩,
      ⟨0, 5, extendPacket0 0xa140a1400000000⟩,
      ⟨1, 2, extendPacket0 0x31290483⟩,
      ⟨1, 3, extendPacket0 0x112f0483⟩,
      ⟨1, 4, extendPacket0 0x4493449301a60000⟩,
      ⟨1, 5, extendPacket0 0x229022900000000⟩,
      ⟨2, 4, extendPacket0 0x4408440800000210⟩,
      ⟨3, 4, extendPacket0 0x210⟩,
      ⟨4, 5, extendPacket0 0xfa00fa00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19001900410011, extendPacket0 0x2000200120001, extendPacket0 0x2a802a8044115500⟩,
      ⟨extendPacket0 0x16001600230014, extendPacket0 0x500050013000c, extendPacket0 0xa0a0a0a11115028⟩,
      ⟨extendPacket0 0xf000f00c80005, extendPacket0 0x700070020000d, extendPacket0 0x483048355000528⟩,
      ⟨extendPacket0 0x25002500410011, extendPacket0 0xb000b00120001, extendPacket0 0x2409240900000000⟩], [
      ⟨0, 1, extendPacket0 0xe0c0e0c548121c0⟩,
      ⟨0, 2, extendPacket0 0x361c361c00007518⟩,
      ⟨0, 3, extendPacket0 0x41804180525503a⟩,
      ⟨0, 4, extendPacket0 0x12a012a044310000⟩,
      ⟨0, 5, extendPacket0 0x44080000⟩,
      ⟨1, 2, extendPacket0 0x9b009b00000000⟩,
      ⟨1, 3, extendPacket0 0x9b009b05440545⟩,
      ⟨1, 4, extendPacket0 0x6aa06aa114e0000⟩,
      ⟨1, 5, extendPacket0 0x11160000⟩,
      ⟨2, 3, extendPacket0 0x2899289900000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3021
