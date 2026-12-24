import Levine.RankThreeMass26SignedRows.Block02Chart774Price
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup000
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup001
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup002
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup003
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup004
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup005
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup006
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup007
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup008
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup009
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup010
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup011
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup012
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup013
import Levine.RankThreeMass26SignedRows.Block02Chart774cellGroup014

namespace Levine.RankThreeMass26Signed

def circuitBlock2Chart774 : Verified := ⟨Split774.receipt, by
  apply test_of_parts
  · exact Split774.price_ok
  · change (Split774.cellGroup000 ++ Split774.cellGroup001 ++ Split774.cellGroup002 ++ Split774.cellGroup003 ++ Split774.cellGroup004 ++ Split774.cellGroup005 ++ Split774.cellGroup006 ++ Split774.cellGroup007 ++ Split774.cellGroup008 ++ Split774.cellGroup009 ++ Split774.cellGroup010 ++ Split774.cellGroup011 ++ Split774.cellGroup012 ++ Split774.cellGroup013 ++ Split774.cellGroup014).all (cellPart Split774.receipt) = true
    simp only [List.all_append, Split774.cellGroup000_ok, Split774.cellGroup001_ok, Split774.cellGroup002_ok, Split774.cellGroup003_ok, Split774.cellGroup004_ok, Split774.cellGroup005_ok, Split774.cellGroup006_ok, Split774.cellGroup007_ok, Split774.cellGroup008_ok, Split774.cellGroup009_ok, Split774.cellGroup010_ok, Split774.cellGroup011_ok, Split774.cellGroup012_ok, Split774.cellGroup013_ok, Split774.cellGroup014_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
