import Levine.RankThreeMass26SignedRows.Block04Chart992Price
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup000
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup001
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup002
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup003
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup004
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup005
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup006
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup007
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup008
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup009
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup010
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup011
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup012
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup013
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup014
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup015
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup016
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup017
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup018
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup019
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup020
import Levine.RankThreeMass26SignedRows.Block04Chart992cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock4Chart992 : Verified := ⟨Split992.receipt, by
  apply test_of_parts
  · exact Split992.price_ok
  · change (Split992.cellGroup000 ++ Split992.cellGroup001 ++ Split992.cellGroup002 ++ Split992.cellGroup003 ++ Split992.cellGroup004 ++ Split992.cellGroup005 ++ Split992.cellGroup006 ++ Split992.cellGroup007 ++ Split992.cellGroup008 ++ Split992.cellGroup009 ++ Split992.cellGroup010 ++ Split992.cellGroup011 ++ Split992.cellGroup012 ++ Split992.cellGroup013 ++ Split992.cellGroup014 ++ Split992.cellGroup015 ++ Split992.cellGroup016 ++ Split992.cellGroup017 ++ Split992.cellGroup018 ++ Split992.cellGroup019 ++ Split992.cellGroup020 ++ Split992.cellGroup021).all (cellPart Split992.receipt) = true
    simp only [List.all_append, Split992.cellGroup000_ok, Split992.cellGroup001_ok, Split992.cellGroup002_ok, Split992.cellGroup003_ok, Split992.cellGroup004_ok, Split992.cellGroup005_ok, Split992.cellGroup006_ok, Split992.cellGroup007_ok, Split992.cellGroup008_ok, Split992.cellGroup009_ok, Split992.cellGroup010_ok, Split992.cellGroup011_ok, Split992.cellGroup012_ok, Split992.cellGroup013_ok, Split992.cellGroup014_ok, Split992.cellGroup015_ok, Split992.cellGroup016_ok, Split992.cellGroup017_ok, Split992.cellGroup018_ok, Split992.cellGroup019_ok, Split992.cellGroup020_ok, Split992.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
