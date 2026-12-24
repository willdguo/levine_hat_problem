import Levine.RankThreeMass26SignedRows.Block03Chart880Price
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup000
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup001
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup002
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup003
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup004
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup005
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup006
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup007
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup008
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup009
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup010
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup011
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup012
import Levine.RankThreeMass26SignedRows.Block03Chart880cellGroup013

namespace Levine.RankThreeMass26Signed

def circuitBlock3Chart880 : Verified := ⟨Split880.receipt, by
  apply test_of_parts
  · exact Split880.price_ok
  · change (Split880.cellGroup000 ++ Split880.cellGroup001 ++ Split880.cellGroup002 ++ Split880.cellGroup003 ++ Split880.cellGroup004 ++ Split880.cellGroup005 ++ Split880.cellGroup006 ++ Split880.cellGroup007 ++ Split880.cellGroup008 ++ Split880.cellGroup009 ++ Split880.cellGroup010 ++ Split880.cellGroup011 ++ Split880.cellGroup012 ++ Split880.cellGroup013).all (cellPart Split880.receipt) = true
    simp only [List.all_append, Split880.cellGroup000_ok, Split880.cellGroup001_ok, Split880.cellGroup002_ok, Split880.cellGroup003_ok, Split880.cellGroup004_ok, Split880.cellGroup005_ok, Split880.cellGroup006_ok, Split880.cellGroup007_ok, Split880.cellGroup008_ok, Split880.cellGroup009_ok, Split880.cellGroup010_ok, Split880.cellGroup011_ok, Split880.cellGroup012_ok, Split880.cellGroup013_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
