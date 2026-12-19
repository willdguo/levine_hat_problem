import Levine.LowSignedProfiles
import Levine.RankThreeCutProfiles.Block00
import Levine.RankThreeCutProfiles.Block01
import Levine.RankThreeCutProfiles.Block02
import Levine.RankThreeCutProfiles.Block03
import Levine.RankThreeCutProfiles.Block04
import Levine.RankThreeCutProfiles.Block05
import Levine.RankThreeCutProfiles.Block06
import Levine.RankThreeCutProfiles.Block07
import Levine.RankThreeCutProfiles.Block08
import Levine.RankThreeCutProfiles.Block09
import Levine.RankThreeCutProfiles.Block10
import Levine.RankThreeCutProfiles.Block11
import Levine.RankThreeCutProfiles.Block12
import Levine.RankThreeCutProfiles.Block13
import Levine.RankThreeCutProfiles.Block14
import Levine.RankThreeCutProfiles.Block15
import Levine.RankThreeCutProfiles.Block16
import Levine.RankThreeCutProfiles.Block17
import Levine.RankThreeCutProfiles.Block18
import Levine.RankThreeCutProfiles.Block19
import Levine.RankThreeCutProfiles.Block20
import Levine.RankThreeCutProfiles.Block21
import Levine.RankThreeCutProfiles.Block22
import Levine.RankThreeCutProfiles.Block23
import Levine.RankThreeCutProfiles.Block24
import Levine.RankThreeCutProfiles.Block25
import Levine.RankThreeCutProfiles.Block26
import Levine.RankThreeCutProfiles.Block27
import Levine.RankThreeCutProfiles.Block28
import Levine.RankThreeCutProfiles.Block29
import Levine.RankThreeCutProfiles.Block30
import Levine.RankThreeCutProfiles.Block31
import Levine.RankThreeCutProfiles.Block32
import Levine.RankThreeCutProfiles.Block33
import Levine.RankThreeCutProfiles.Block34
import Levine.RankThreeCutProfiles.Block35
import Levine.RankThreeCutProfiles.Block36
import Levine.RankThreeCutProfiles.Block37
import Levine.RankThreeCutProfiles.Block38
import Levine.RankThreeCutProfiles.Block39
import Levine.RankThreeCutProfiles.Block40
import Levine.RankThreeCutProfiles.Block41
import Levine.RankThreeCutProfiles.Block42
import Levine.RankThreeCutProfiles.Block43
import Levine.RankThreeCutProfiles.Block44
import Levine.RankThreeCutProfiles.Block45
import Levine.RankThreeCutProfiles.Block46
import Levine.RankThreeCutProfiles.Block47

namespace Levine.RankThreeSigned
open LowSigned

private def blocks : Array (Array FastSheets.Bracket) := #[brackets0, brackets1, brackets2, brackets3, brackets4, brackets5, brackets6, brackets7, brackets8, brackets9, brackets10, brackets11, brackets12, brackets13, brackets14, brackets15, brackets16, brackets17, brackets18, brackets19, brackets20, brackets21, brackets22, brackets23, brackets24, brackets25, brackets26, brackets27, brackets28, brackets29, brackets30, brackets31, brackets32, brackets33, brackets34, brackets35, brackets36, brackets37, brackets38, brackets39, brackets40, brackets41, brackets42, brackets43, brackets44, brackets45, brackets46, brackets47]

def profileAt (i : ℕ) : Profile :=
  if i < 2048 then profile i else
    let n := i-2048
    let row := do
      let block ← blocks[n/48]?
      block[n%48]?
    (row.map (fun b => b.original.profile)).getD (profile 0)

end Levine.RankThreeSigned
