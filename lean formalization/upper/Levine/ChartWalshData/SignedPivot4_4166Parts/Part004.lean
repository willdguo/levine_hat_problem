import Levine.ChartWalshData.SignedPivot4_4166Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4166 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4166 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x11001100b60021, 0x3a003a0038003a], 6, ![
    ⟨extendPacket1 0x840084003100dc, extendPacket1 0x68186818540115c8⟩,
    ⟨extendPacket1 0xe200e200c200ca, extendPacket1 0x7502750274420bc2⟩,
    ⟨extendPacket1 0x31003100400040, extendPacket1 0x5401540102440244⟩,
    ⟨extendPacket1 0x28002800f40031, extendPacket1 0x7ec07ec06b085401⟩,
    ⟨extendPacket1 0x68006800700058, extendPacket1 0x7c847c8403107dd0⟩,
    ⟨extendPacket1 0xa800a800a80080, extendPacket1 0x6ea06ea06ea01060⟩], [
    ⟨16, [
      ⟨extendPacket1 0x84008400070016, extendPacket1 0x10001000b0003, extendPacket1 0x6018601841411e00⟩,
      ⟨extendPacket1 0x66006600010018, extendPacket1 0x3000300150014, extendPacket1 0x1818181841411e00⟩,
      ⟨extendPacket1 0x28002800070016, extendPacket1 0x80008000b0003, extendPacket1 0x7800780000000000⟩], [
      ⟨0, 1, extendPacket1 0x385d385d406d1855⟩,
      ⟨0, 2, extendPacket1 0x425116c2⟩,
      ⟨0, 3, extendPacket1 0x4803480342170000⟩,
      ⟨0, 4, extendPacket1 0x402b1420⟩,
      ⟨1, 2, extendPacket1 0x22500af0⟩,
      ⟨1, 3, extendPacket1 0x3029302903240000⟩,
      ⟨1, 4, extendPacket1 0xe0d⟩,
      ⟨2, 3, extendPacket1 0x22500000⟩,
      ⟨2, 4, extendPacket1 0x3620000⟩,
      ⟨3, 4, extendPacket1 0x3240000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166
