import Levine.LowSignedProfiles
import Levine.RankFourSigned.Cuts00
import Levine.RankFourSigned.Cuts01
import Levine.RankFourSigned.Cuts02
import Levine.RankFourSigned.Cuts03
import Levine.RankFourSigned.Cuts04
import Levine.RankFourSigned.Cuts05
import Levine.RankFourSigned.Cuts06
import Levine.RankFourSigned.Cuts07
import Levine.RankFourSigned.Cuts08
import Levine.RankFourSigned.Cuts09
import Levine.RankFourSigned.Cuts10
import Levine.RankFourSigned.Cuts11
import Levine.RankFourSigned.Cuts12
import Levine.RankFourSigned.Cuts13
import Levine.RankFourSigned.Cuts14
import Levine.RankFourSigned.Cuts15
import Levine.RankFourSigned.Cuts16
import Levine.RankFourSigned.Cuts17
import Levine.RankFourSigned.Cuts18
import Levine.RankFourSigned.Cuts19
import Levine.RankFourSigned.Cuts20
import Levine.RankFourSigned.Cuts21
import Levine.RankFourSigned.Cuts22
import Levine.RankFourSigned.Cuts23
import Levine.RankFourSigned.Cuts24
import Levine.RankFourSigned.Cuts25
import Levine.RankFourSigned.Cuts26
import Levine.RankFourSigned.Cuts27

namespace Levine.RankFourSigned
open LowSigned

private def cuts : Array (Array Sheets.Bracket) := #[Cuts.part00, Cuts.part01, Cuts.part02, Cuts.part03, Cuts.part04, Cuts.part05, Cuts.part06, Cuts.part07, Cuts.part08, Cuts.part09, Cuts.part10, Cuts.part11, Cuts.part12, Cuts.part13, Cuts.part14, Cuts.part15, Cuts.part16, Cuts.part17, Cuts.part18, Cuts.part19, Cuts.part20, Cuts.part21, Cuts.part22, Cuts.part23, Cuts.part24, Cuts.part25, Cuts.part26, Cuts.part27]

def bank (i : Nat) : Profile :=
  if i < 2048 then profile i else
    let n := i - 2048
    let result := do
      let page ← cuts[n/64]?
      page[n%64]?
    (result.map Sheets.Bracket.profile).getD (profile 0)

end Levine.RankFourSigned
