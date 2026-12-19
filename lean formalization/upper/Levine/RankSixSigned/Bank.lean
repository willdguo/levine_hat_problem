import Levine.LowSignedProfiles
import Levine.RankSixSigned.Cuts00
import Levine.RankSixSigned.Cuts01
import Levine.RankSixSigned.Cuts02
import Levine.RankSixSigned.Cuts03
import Levine.RankSixSigned.Cuts04
import Levine.RankSixSigned.Cuts05
import Levine.RankSixSigned.Cuts06
import Levine.RankSixSigned.Cuts07
import Levine.RankSixSigned.Cuts08
import Levine.RankSixSigned.Cuts09
import Levine.RankSixSigned.Cuts10
import Levine.RankSixSigned.Cuts11
import Levine.RankSixSigned.Cuts12
import Levine.RankSixSigned.Cuts13

namespace Levine.RankSixSigned

open LowSigned

def bank (i : ℕ) : Profile :=
  if i < 2048 then profile i else
    let j := i - 2048
    let item := match j / 64 with
      | 0 => Data.block00[j%64]?
      | 1 => Data.block01[j%64]?
      | 2 => Data.block02[j%64]?
      | 3 => Data.block03[j%64]?
      | 4 => Data.block04[j%64]?
      | 5 => Data.block05[j%64]?
      | 6 => Data.block06[j%64]?
      | 7 => Data.block07[j%64]?
      | 8 => Data.block08[j%64]?
      | 9 => Data.block09[j%64]?
      | 10 => Data.block10[j%64]?
      | 11 => Data.block11[j%64]?
      | 12 => Data.block12[j%64]?
      | 13 => Data.block13[j%64]?
      | _ => none
    (item.map (fun b => b.original.profile)).getD (profile 0)

end Levine.RankSixSigned
