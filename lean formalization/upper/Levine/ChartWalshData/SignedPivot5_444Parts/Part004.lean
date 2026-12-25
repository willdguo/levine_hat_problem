import Levine.ChartWalshData.SignedPivot5_444Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x310031003100e7012701a700750035,
  0x11c011c011c01fb019b00bb01690119]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x7a007a007a01f1003101f1005a007a, fill 0x19921992199212015541120119821992⟩,
  ⟨fill 0xcc00cc00cc005a019200da015001d9, fill 0x19801980198198221421f8241446d91⟩,
  ⟨fill 0x1510151015100180064006c01240064, fill 0x1411141114117f847808078839487808⟩,
  ⟨fill 0x1880188018801c80088018801e80000, fill 0x38a038a038a038c0798038a038d00000⟩], [
  ⟨0, 1, fill 0x18f018f018f012bc3190127801e0386c⟩,
  ⟨0, 2, fill 0x10781078107800002802129609342815⟩,
  ⟨0, 3, fill 0x10891089108912bc0968129609680000⟩,
  ⟨1, 2, fill 0x109610961096225118011af001521816⟩,
  ⟨1, 3, fill 0x89708970897310d0968139801e00000⟩,
  ⟨2, 3, fill 0x109610961096033b0000098608660000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_444
