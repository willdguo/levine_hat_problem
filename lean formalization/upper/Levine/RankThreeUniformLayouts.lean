import Levine.RankThreeUniformLayouts.Block00
import Levine.RankThreeUniformLayouts.Block01
import Levine.RankThreeUniformLayouts.Block02
import Levine.RankThreeUniformLayouts.Block03
import Levine.RankThreeUniformLayouts.Block04
import Levine.RankThreeUniformLayouts.Block05
import Levine.RankThreeUniformLayouts.Block06
import Levine.RankThreeUniformLayouts.Block07
import Levine.RankThreeUniformLayouts.Block08
import Levine.RankThreeUniformLayouts.Block09
import Levine.RankThreeUniformLayouts.Block10
import Levine.RankThreeUniformLayouts.Block11
import Levine.RankThreeUniformLayouts.Block12
import Levine.RankThreeUniformLayouts.Block13
import Levine.RankThreeUniformLayouts.Block14
import Levine.RankThreeUniformLayouts.Block15
import Levine.RankThreeUniformLayouts.Block16
import Levine.RankThreeUniformLayouts.Block17
import Levine.RankThreeUniformLayouts.Block18
import Levine.RankThreeUniformLayouts.Block19
import Levine.RankThreeUniformLayouts.Block20
import Levine.RankThreeUniformLayouts.Block21
import Levine.RankThreeUniformLayouts.Block22
import Levine.RankThreeUniformLayouts.Block23
import Levine.RankThreeUniformLayouts.Block24
import Levine.RankThreeUniformLayouts.Block25
import Levine.RankThreeUniformLayouts.Block26
import Levine.RankThreeUniformLayouts.Block27
import Levine.RankThreeUniformLayouts.Block28
import Levine.RankThreeUniformLayouts.Block29
import Levine.RankThreeUniformLayouts.Block30
import Levine.RankThreeUniformLayouts.Block31
import Levine.RankThreeUniformLayouts.Block32
import Levine.RankThreeUniformLayouts.Block33
import Levine.RankThreeUniformLayouts.Block34
import Levine.RankThreeUniformLayouts.Block35
import Levine.RankThreeUniformLayouts.Block36

namespace Levine.RankThreeSigned

private def groups : Array (Array Verified) := #[layouts0, layouts1, layouts2, layouts3, layouts4, layouts5, layouts6, layouts7, layouts8, layouts9, layouts10, layouts11, layouts12, layouts13, layouts14, layouts15, layouts16, layouts17, layouts18, layouts19, layouts20, layouts21, layouts22, layouts23, layouts24, layouts25, layouts26, layouts27, layouts28, layouts29, layouts30, layouts31, layouts32, layouts33, layouts34, layouts35, layouts36]

private def lookup (i : ℕ) : Option Verified := do
  let block ← groups[i/12]?
  block[i%12]?

/-- All 438 layouts have a certified uniform price for every orientation. -/
def signedLayout (i : ℕ) : Verified := (lookup i).getD layouts0[0]

end Levine.RankThreeSigned
