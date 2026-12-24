import Levine.RankThreeMass26SignedRows.Block03Chart991Price
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup000
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup001
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup002
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup003
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup004
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup005
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup006
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup007
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup008
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup009
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup010
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup011
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup012
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup013
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup014
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup015
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup016
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup017
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup018
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup019
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup020
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup021
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup022
import Levine.RankThreeMass26SignedRows.Block03Chart991cellGroup023

namespace Levine.RankThreeMass26Signed

def circuitBlock3Chart991 : Verified := ⟨Split991.receipt, by
  apply test_of_parts
  · exact Split991.price_ok
  · change (Split991.cellGroup000 ++ Split991.cellGroup001 ++ Split991.cellGroup002 ++ Split991.cellGroup003 ++ Split991.cellGroup004 ++ Split991.cellGroup005 ++ Split991.cellGroup006 ++ Split991.cellGroup007 ++ Split991.cellGroup008 ++ Split991.cellGroup009 ++ Split991.cellGroup010 ++ Split991.cellGroup011 ++ Split991.cellGroup012 ++ Split991.cellGroup013 ++ Split991.cellGroup014 ++ Split991.cellGroup015 ++ Split991.cellGroup016 ++ Split991.cellGroup017 ++ Split991.cellGroup018 ++ Split991.cellGroup019 ++ Split991.cellGroup020 ++ Split991.cellGroup021 ++ Split991.cellGroup022 ++ Split991.cellGroup023).all (cellPart Split991.receipt) = true
    simp only [List.all_append, Split991.cellGroup000_ok, Split991.cellGroup001_ok, Split991.cellGroup002_ok, Split991.cellGroup003_ok, Split991.cellGroup004_ok, Split991.cellGroup005_ok, Split991.cellGroup006_ok, Split991.cellGroup007_ok, Split991.cellGroup008_ok, Split991.cellGroup009_ok, Split991.cellGroup010_ok, Split991.cellGroup011_ok, Split991.cellGroup012_ok, Split991.cellGroup013_ok, Split991.cellGroup014_ok, Split991.cellGroup015_ok, Split991.cellGroup016_ok, Split991.cellGroup017_ok, Split991.cellGroup018_ok, Split991.cellGroup019_ok, Split991.cellGroup020_ok, Split991.cellGroup021_ok, Split991.cellGroup022_ok, Split991.cellGroup023_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
