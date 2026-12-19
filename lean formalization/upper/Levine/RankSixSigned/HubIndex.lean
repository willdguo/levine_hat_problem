import Levine.RankSixSigned.PositiveLayouts
import Levine.RankSixSigned.HubDispatch

namespace Levine.RankSixSigned.HubRoutes
open FixedSpaces
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 16384
set_option Elab.async false

open private terminal445 terminal453 terminal452 terminal458 terminal466 terminal463 from Levine.RankSixSigned.PositiveLayouts

private def published445 : Destination :=
  ⟨terminal445.stars, fun {_} move {_ _ _} carry f high => terminal445.listed move carry f high⟩

private def published453 : Destination :=
  ⟨terminal453.stars, fun {_} move {_ _ _} carry f high => terminal453.listed move carry f high⟩

private def published452 : Destination :=
  ⟨terminal452.stars, fun {_} move {_ _ _} carry f high => terminal452.listed move carry f high⟩

private def published458 : Destination :=
  ⟨terminal458.stars, fun {_} move {_ _ _} carry f high => terminal458.listed move carry f high⟩

private def published466 : Destination :=
  ⟨terminal466.stars, fun {_} move {_ _ _} carry f high => terminal466.listed move carry f high⟩

private def published463 : Destination :=
  ⟨terminal463.stars, fun {_} move {_ _ _} carry f high => terminal463.listed move carry f high⟩

private def records : Array Destination := #[published445, published453, published452, published458, published466, published463]

def lookup (q : Nat) := records[q]?.getD published445

end Levine.RankSixSigned.HubRoutes
