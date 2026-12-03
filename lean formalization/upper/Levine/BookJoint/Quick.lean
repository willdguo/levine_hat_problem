import Levine.BookJoint.Data
import Levine.BookJoint.FastCatalogue
import Levine.BookJointQuickCheck

namespace Levine.BookPair.Joint

def quick (a : Fin 3) (i j : Fin 155) :=
  QuickSeating.run FastCatalogue.diagram Singles.template frame receipt route a i j

theorem of_quick {a i j} (ok : quick a i j=true) : run a i j=true :=
  QuickSeating.run_ok FastCatalogue.agrees ok

end Levine.BookPair.Joint
