import Levine.RankSevenData.Chart00

namespace Levine.RankSeven.Data.Core00

open LowSigned SpaceCensus CoreProfile
set_option maxRecDepth 65536

def layout : Fin 2→Layout := ![⟨4,0x333333322110013,0x444444443433124⟩,⟨4,0x333333322110013,0x444444443431324⟩]
def graph : Fin 2→List ℕ := ![[12, 54, 194, 32601, 32673],[12, 58, 194, 32597, 32673]]
theorem reads : ∀ i,Cores.Reads (layout i) (graph i) := by decide +kernel

end Levine.RankSeven.Data.Core00
