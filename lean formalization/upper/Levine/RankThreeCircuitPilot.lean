import Levine.RankThreeCircuitData
import Levine.RankThreeCircuitBook
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeStarRows
open RankThreeMasks RankThreeCircuitBook

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 8192
set_option Elab.async false

def cube193 : GoodCube :=
  ⟨⟨193, 0x29cf7c9a4fa91afc51b704e237d16284564f031a3029657c2e377b6248511d0429cb7c9e4fad1af851b304e637d56280564b031e302d65782e337b6648551d00289f7dca4ef91bac50e705b2368163d4571f024a3179642c2f677a3249011c54289b7dce4efd1ba850e305b6368563d0571b024e317d64282f637a3649051c50359f60ca53f906ac4de718b22b817ed44a1f1f4a2c79792c3267673254010154359b60ce53fd06a84de318b62b857ed04a1b1f4e2c7d7928326367365405015034cf619a52a907fc4cb719e22ad17f844b4f1e1a2d29787c333766625551000434cb619e52ad07f84cb319e62ad57f804b4b1e1e2d2d78783333666655550000, #[0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa, 0xcccccccccccccccccccccccccccccccc, 0x99996666999966669999666699996666, 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0, 0x5a5a5a5aa5a5a5a5a5a5a5a55a5a5a5a, 0x3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c, 0x96969696696969696969696996969696, 0xff00ff00ff00ff00ff00ff00ff00ff00, 0xaa55aa5555aa55aaaa55aa5555aa55aa, 0x33cc33cc33cc33cc33cc33cc33cc33cc, 0x66996699669966999966996699669966, 0xf00ff00ff00ff00f0ff00ff00ff00ff0, 0x5aa55aa55aa55aa5a55aa55aa55aa55a, 0xc33cc33cc33cc33cc33cc33cc33cc33c, 0x69966996699669966996699669966996]⟩, by kernel_check_true⟩

def rows193 : Array CellData := #[
  ⟨0,[37, 901, 3433, 2501, 3689, 1722, 2352, 278, 297, 1131, 1474, 3825, 5508],#[[33, 41, 49, 57, 65, 81, 97, 101, 113, 117], [42, 58, 70, 74, 86, 90, 102, 106, 118, 122], [16, 48, 80, 84, 112, 120], [68], [32, 64], [], [], [104], [96], [], [], [], [], [], []],[(221,4), (223,2), (277,4), (19,32), (21,2)],[]⟩,
  ⟨44,[37, 108, 1394, 4345, 278, 1474, 2352, 1383, 2038, 2501, 2571],#[[65, 81, 101, 117], [102, 106, 118, 122], [16, 80, 120], [], [64], [], [], [104], [], [], [], [], [], [], []],[(2,1), (1,2), (10,12), (9,1), (8,2), (7,1), (109,1), (107,1), (118,16), (117,1), (292,16), (242,12), (240,2), (233,2), (232,1)],[0, 1, 2, 3, 4, 5, 6]⟩]

theorem checked193 : rows193.all (fun c => c.verified cube193.val relation edges layout) = true := by kernel_check_true

end Levine.RankThreeStarRows
