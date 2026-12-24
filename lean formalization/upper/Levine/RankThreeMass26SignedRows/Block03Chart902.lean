import Levine.RankThreeMass26SignedRows.Block03Chart902Price
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup000
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup001
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup002
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup003
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup004
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup005
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup006
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup007
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup008
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup009
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup010
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup011
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup012
import Levine.RankThreeMass26SignedRows.Block03Chart902cellGroup013

namespace Levine.RankThreeMass26Signed

def circuitBlock3Chart902 : Verified := ⟨Split902.receipt, by
  apply test_of_parts
  · exact Split902.price_ok
  · change (Split902.cellGroup000 ++ Split902.cellGroup001 ++ Split902.cellGroup002 ++ Split902.cellGroup003 ++ Split902.cellGroup004 ++ Split902.cellGroup005 ++ Split902.cellGroup006 ++ Split902.cellGroup007 ++ Split902.cellGroup008 ++ Split902.cellGroup009 ++ Split902.cellGroup010 ++ Split902.cellGroup011 ++ Split902.cellGroup012 ++ Split902.cellGroup013).all (cellPart Split902.receipt) = true
    simp only [List.all_append, Split902.cellGroup000_ok, Split902.cellGroup001_ok, Split902.cellGroup002_ok, Split902.cellGroup003_ok, Split902.cellGroup004_ok, Split902.cellGroup005_ok, Split902.cellGroup006_ok, Split902.cellGroup007_ok, Split902.cellGroup008_ok, Split902.cellGroup009_ok, Split902.cellGroup010_ok, Split902.cellGroup011_ok, Split902.cellGroup012_ok, Split902.cellGroup013_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
