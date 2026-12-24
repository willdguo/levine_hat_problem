import Levine.RankThreeMass26SignedRows.Block01Chart742Price
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup000
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup001
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup002
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup003
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup004
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup005
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup006
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup007
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup008
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup009
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup010
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup011
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup012
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup013
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup014
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup015
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup016
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup017
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup018
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup019
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup020
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup021
import Levine.RankThreeMass26SignedRows.Block01Chart742cellGroup022

namespace Levine.RankThreeMass26Signed

def circuitBlock1Chart742 : Verified := ⟨Split742.receipt, by
  apply test_of_parts
  · exact Split742.price_ok
  · change (Split742.cellGroup000 ++ Split742.cellGroup001 ++ Split742.cellGroup002 ++ Split742.cellGroup003 ++ Split742.cellGroup004 ++ Split742.cellGroup005 ++ Split742.cellGroup006 ++ Split742.cellGroup007 ++ Split742.cellGroup008 ++ Split742.cellGroup009 ++ Split742.cellGroup010 ++ Split742.cellGroup011 ++ Split742.cellGroup012 ++ Split742.cellGroup013 ++ Split742.cellGroup014 ++ Split742.cellGroup015 ++ Split742.cellGroup016 ++ Split742.cellGroup017 ++ Split742.cellGroup018 ++ Split742.cellGroup019 ++ Split742.cellGroup020 ++ Split742.cellGroup021 ++ Split742.cellGroup022).all (cellPart Split742.receipt) = true
    simp only [List.all_append, Split742.cellGroup000_ok, Split742.cellGroup001_ok, Split742.cellGroup002_ok, Split742.cellGroup003_ok, Split742.cellGroup004_ok, Split742.cellGroup005_ok, Split742.cellGroup006_ok, Split742.cellGroup007_ok, Split742.cellGroup008_ok, Split742.cellGroup009_ok, Split742.cellGroup010_ok, Split742.cellGroup011_ok, Split742.cellGroup012_ok, Split742.cellGroup013_ok, Split742.cellGroup014_ok, Split742.cellGroup015_ok, Split742.cellGroup016_ok, Split742.cellGroup017_ok, Split742.cellGroup018_ok, Split742.cellGroup019_ok, Split742.cellGroup020_ok, Split742.cellGroup021_ok, Split742.cellGroup022_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
