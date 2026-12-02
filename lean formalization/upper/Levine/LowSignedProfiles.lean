import Levine.LowSignedBrackets
import Levine.LowSignedSheets.Part00
import Levine.LowSignedSheets.Part01
import Levine.LowSignedSheets.Part02
import Levine.LowSignedSheets.Part03
import Levine.LowSignedSheets.Part04
import Levine.LowSignedSheets.Part05

namespace Levine.LowSigned

private def defaultProfile : Profile := ⟨0,[],by kernel_check_true⟩

def profile (i : ℕ) : Profile :=
  let j := i%256
  let sheet := match i/256 with
    | 0 => Sheets.Data.table00[j]?
    | 1 => Sheets.Data.table01[j]?
    | 2 => Sheets.Data.table02[j]?
    | 3 => Sheets.Data.table03[j]?
    | 4 => Sheets.Data.table04[j]?
    | 5 => Sheets.Data.table05[j]?
    | _ => none
  (sheet.map Sheets.Bracket.profile).getD defaultProfile

end Levine.LowSigned
