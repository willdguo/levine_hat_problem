import Levine.RankThreeMass26SignedRows.Block02Chart765Price
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup000
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup001
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup002
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup003
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup004
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup005
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup006
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup007
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup008
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup009
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup010
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup011
import Levine.RankThreeMass26SignedRows.Block02Chart765cellGroup012

namespace Levine.RankThreeMass26Signed

def circuitBlock2Chart765 : Verified := ⟨Split765.receipt, by
  apply test_of_parts
  · exact Split765.price_ok
  · change (Split765.cellGroup000 ++ Split765.cellGroup001 ++ Split765.cellGroup002 ++ Split765.cellGroup003 ++ Split765.cellGroup004 ++ Split765.cellGroup005 ++ Split765.cellGroup006 ++ Split765.cellGroup007 ++ Split765.cellGroup008 ++ Split765.cellGroup009 ++ Split765.cellGroup010 ++ Split765.cellGroup011 ++ Split765.cellGroup012).all (cellPart Split765.receipt) = true
    simp only [List.all_append, Split765.cellGroup000_ok, Split765.cellGroup001_ok, Split765.cellGroup002_ok, Split765.cellGroup003_ok, Split765.cellGroup004_ok, Split765.cellGroup005_ok, Split765.cellGroup006_ok, Split765.cellGroup007_ok, Split765.cellGroup008_ok, Split765.cellGroup009_ok, Split765.cellGroup010_ok, Split765.cellGroup011_ok, Split765.cellGroup012_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
