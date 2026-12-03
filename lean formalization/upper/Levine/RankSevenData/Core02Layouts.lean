import Levine.RankSevenData.Chart02

namespace Levine.RankSeven.Data.Core02

open LowSigned SpaceCensus CoreProfile
set_option maxRecDepth 65536

def layout : Fin 1→Layout := ![⟨4,0x333333322100013,0x444444443241234⟩]
def graph : Fin 1→List ℕ := ![[28, 42, 228, 32579, 32657]]
theorem reads : ∀ i,Cores.Reads (layout i) (graph i) := by decide +kernel

end Levine.RankSeven.Data.Core02
