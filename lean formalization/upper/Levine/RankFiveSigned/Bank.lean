import Levine.LowSignedProfiles
import Levine.RankFiveSigned.Cuts00
import Levine.RankFiveSigned.Cuts01
import Levine.RankFiveSigned.Cuts02
import Levine.RankFiveSigned.Cuts03
import Levine.RankFiveSigned.Cuts04
import Levine.RankFiveSigned.Cuts05
import Levine.RankFiveSigned.Cuts06
import Levine.RankFiveSigned.Cuts07
import Levine.RankFiveSigned.Cuts08
import Levine.RankFiveSigned.Cuts09
import Levine.RankFiveSigned.Cuts10
import Levine.RankFiveSigned.Cuts11
import Levine.RankFiveSigned.Cuts12
import Levine.RankFiveSigned.Cuts13
import Levine.RankFiveSigned.Cuts14
import Levine.RankFiveSigned.Cuts15
import Levine.RankFiveSigned.Cuts16
import Levine.RankFiveSigned.Cuts17
import Levine.RankFiveSigned.Cuts18
import Levine.RankFiveSigned.Cuts19
import Levine.RankFiveSigned.Cuts20
import Levine.RankFiveSigned.Cuts21
import Levine.RankFiveSigned.Cuts22
import Levine.RankFiveSigned.Cuts23
import Levine.RankFiveSigned.Cuts24
import Levine.RankFiveSigned.Cuts25
import Levine.RankFiveSigned.Cuts26
import Levine.RankFiveSigned.Cuts27
import Levine.RankFiveSigned.Cuts28
import Levine.RankFiveSigned.Cuts29
import Levine.RankFiveSigned.Cuts30
import Levine.RankFiveSigned.Cuts31
import Levine.RankFiveSigned.Cuts32
import Levine.RankFiveSigned.Cuts33
import Levine.RankFiveSigned.Cuts34
import Levine.RankFiveSigned.Cuts35
import Levine.RankFiveSigned.Cuts36
import Levine.RankFiveSigned.Cuts37
import Levine.RankFiveSigned.Cuts38
import Levine.RankFiveSigned.Cuts39
import Levine.RankFiveSigned.Cuts40
import Levine.RankFiveSigned.Cuts41
import Levine.RankFiveSigned.Cuts42
import Levine.RankFiveSigned.Cuts43
import Levine.RankFiveSigned.Cuts44
import Levine.RankFiveSigned.Cuts45

namespace Levine.RankFiveSigned

private def groups : Array (Array LowSigned.Sheets.Bracket) := #[cuts0, cuts1, cuts2, cuts3, cuts4, cuts5, cuts6, cuts7, cuts8, cuts9, cuts10, cuts11, cuts12, cuts13, cuts14, cuts15, cuts16, cuts17, cuts18, cuts19, cuts20, cuts21, cuts22, cuts23, cuts24, cuts25, cuts26, cuts27, cuts28, cuts29, cuts30, cuts31, cuts32, cuts33, cuts34, cuts35, cuts36, cuts37, cuts38, cuts39, cuts40, cuts41, cuts42, cuts43, cuts44, cuts45]

/-- The index distinguishes the existing cut archive from the new rank-five cuts. -/
def bank (i : ℕ) : LowSigned.Profile :=
  if i < 2048 then LowSigned.profile i else
    let k := i - 2048
    let row := do
      let group ← groups[k / 48]?
      group[k % 48]?
    (row.map LowSigned.Sheets.Bracket.profile).getD (LowSigned.profile 0)

end Levine.RankFiveSigned
