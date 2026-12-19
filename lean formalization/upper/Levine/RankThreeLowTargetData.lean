import Levine.RankThreeLowData
import Levine.RankThreeLowTargets.Page00
import Levine.RankThreeLowTargets.Page01
import Levine.RankThreeLowTargets.Page02
import Levine.RankThreeLowTargets.Page03
import Levine.RankThreeLowTargets.Page04
import Levine.RankThreeLowTargets.Page05
import Levine.RankThreeLowTargets.Page06
import Levine.RankThreeLowTargets.Page07
import Levine.RankThreeLowTargets.Page08
import Levine.RankThreeLowTargets.Page09
import Levine.RankThreeLowTargets.Page10
import Levine.RankThreeLowTargets.Page11
import Levine.RankThreeLowTargets.Page12
import Levine.RankThreeLowTargets.Page13
import Levine.RankThreeLowTargets.Page14
import Levine.RankThreeLowTargets.Page15
import Levine.RankThreeLowTargets.Page16
import Levine.RankThreeLowTargets.Page17
import Levine.RankThreeLowTargets.Page18
import Levine.RankThreeLowTargets.Page19
import Levine.RankThreeLowTargets.Page20
import Levine.RankThreeLowTargets.Page21
import Levine.RankThreeLowTargets.Page22
import Levine.RankThreeLowTargets.Page23
import Levine.RankThreeLowTargets.Page24

namespace Levine.RankThreeLowModel

private def blocks : Array (Array Nat) := #[page0, page1, page2, page3, page4, page5, page6, page7, page8, page9, page10, page11, page12, page13, page14, page15, page16, page17, page18, page19, page20, page21, page22, page23, page24]

def code (i : Nat) : Nat :=
  let p := blocks[i/2048]?.getD #[]
  ((p[i%2048/64]?.getD 0) >>> (288*(i%64))) % 2^288

def stars (i : Nat) := RankThreeLowData.unpackStars (code i)

end Levine.RankThreeLowModel
