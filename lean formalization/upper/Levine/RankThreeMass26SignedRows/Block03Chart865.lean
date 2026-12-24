import Levine.RankThreeMass26SignedRows.Block03Chart865Price
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup000
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup001
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup002
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup003
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup004
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup005
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup006
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup007
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup008
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup009
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup010
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup011
import Levine.RankThreeMass26SignedRows.Block03Chart865cellGroup012

namespace Levine.RankThreeMass26Signed

def circuitBlock3Chart865 : Verified := ⟨Split865.receipt, by
  apply test_of_parts
  · exact Split865.price_ok
  · change (Split865.cellGroup000 ++ Split865.cellGroup001 ++ Split865.cellGroup002 ++ Split865.cellGroup003 ++ Split865.cellGroup004 ++ Split865.cellGroup005 ++ Split865.cellGroup006 ++ Split865.cellGroup007 ++ Split865.cellGroup008 ++ Split865.cellGroup009 ++ Split865.cellGroup010 ++ Split865.cellGroup011 ++ Split865.cellGroup012).all (cellPart Split865.receipt) = true
    simp only [List.all_append, Split865.cellGroup000_ok, Split865.cellGroup001_ok, Split865.cellGroup002_ok, Split865.cellGroup003_ok, Split865.cellGroup004_ok, Split865.cellGroup005_ok, Split865.cellGroup006_ok, Split865.cellGroup007_ok, Split865.cellGroup008_ok, Split865.cellGroup009_ok, Split865.cellGroup010_ok, Split865.cellGroup011_ok, Split865.cellGroup012_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
