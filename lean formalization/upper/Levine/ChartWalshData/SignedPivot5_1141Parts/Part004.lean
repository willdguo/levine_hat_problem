import Levine.ChartWalshData.SignedPivot5_1141Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xa800a800a800a800a5016300930163,
  0x24]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5100510051005101b2005100510051, fill 0x55015501550155014142550155015501⟩,
  ⟨fill 0x7a007a007a007a009100e400240008, fill 0x19821982198219825441790878487f80⟩,
  ⟨fill 0x18801880188018801080008010800d2, fill 0x589058905890589059807f8059806722⟩,
  ⟨fill 0x1a0010000e4, fill 0x272026007908⟩], [
  ⟨0, 1, fill 0x50d050d050d050d051a00d9019840a4a⟩,
  ⟨0, 2, fill 0x11a211a211a211a250590a681e001390⟩,
  ⟨0, 3, fill 0x139000000d90⟩,
  ⟨1, 2, fill 0x51295129512951294172060133041801⟩,
  ⟨1, 3, fill 0x139000000601⟩,
  ⟨2, 3, fill 0x24090b91⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1141
