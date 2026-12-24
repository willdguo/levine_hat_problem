import Levine.RankThreeMass26SignedRows.Block02Chart758Price
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup000
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup001
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup002
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup003
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup004
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup005
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup006
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup007
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup008
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup009
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup010
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup011
import Levine.RankThreeMass26SignedRows.Block02Chart758cellGroup012

namespace Levine.RankThreeMass26Signed

def circuitBlock2Chart758 : Verified := ⟨Split758.receipt, by
  apply test_of_parts
  · exact Split758.price_ok
  · change (Split758.cellGroup000 ++ Split758.cellGroup001 ++ Split758.cellGroup002 ++ Split758.cellGroup003 ++ Split758.cellGroup004 ++ Split758.cellGroup005 ++ Split758.cellGroup006 ++ Split758.cellGroup007 ++ Split758.cellGroup008 ++ Split758.cellGroup009 ++ Split758.cellGroup010 ++ Split758.cellGroup011 ++ Split758.cellGroup012).all (cellPart Split758.receipt) = true
    simp only [List.all_append, Split758.cellGroup000_ok, Split758.cellGroup001_ok, Split758.cellGroup002_ok, Split758.cellGroup003_ok, Split758.cellGroup004_ok, Split758.cellGroup005_ok, Split758.cellGroup006_ok, Split758.cellGroup007_ok, Split758.cellGroup008_ok, Split758.cellGroup009_ok, Split758.cellGroup010_ok, Split758.cellGroup011_ok, Split758.cellGroup012_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
