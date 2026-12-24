import Levine.RankThreeMass26SignedRows.Block01Chart698Price
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup000
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup001
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup002
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup003
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup004
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup005
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup006
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup007
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup008
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup009
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup010
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup011
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup012
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup013
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup014
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup015
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup016
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup017
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup018
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup019
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup020
import Levine.RankThreeMass26SignedRows.Block01Chart698cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock1Chart698 : Verified := ⟨Split698.receipt, by
  apply test_of_parts
  · exact Split698.price_ok
  · change (Split698.cellGroup000 ++ Split698.cellGroup001 ++ Split698.cellGroup002 ++ Split698.cellGroup003 ++ Split698.cellGroup004 ++ Split698.cellGroup005 ++ Split698.cellGroup006 ++ Split698.cellGroup007 ++ Split698.cellGroup008 ++ Split698.cellGroup009 ++ Split698.cellGroup010 ++ Split698.cellGroup011 ++ Split698.cellGroup012 ++ Split698.cellGroup013 ++ Split698.cellGroup014 ++ Split698.cellGroup015 ++ Split698.cellGroup016 ++ Split698.cellGroup017 ++ Split698.cellGroup018 ++ Split698.cellGroup019 ++ Split698.cellGroup020 ++ Split698.cellGroup021).all (cellPart Split698.receipt) = true
    simp only [List.all_append, Split698.cellGroup000_ok, Split698.cellGroup001_ok, Split698.cellGroup002_ok, Split698.cellGroup003_ok, Split698.cellGroup004_ok, Split698.cellGroup005_ok, Split698.cellGroup006_ok, Split698.cellGroup007_ok, Split698.cellGroup008_ok, Split698.cellGroup009_ok, Split698.cellGroup010_ok, Split698.cellGroup011_ok, Split698.cellGroup012_ok, Split698.cellGroup013_ok, Split698.cellGroup014_ok, Split698.cellGroup015_ok, Split698.cellGroup016_ok, Split698.cellGroup017_ok, Split698.cellGroup018_ok, Split698.cellGroup019_ok, Split698.cellGroup020_ok, Split698.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
