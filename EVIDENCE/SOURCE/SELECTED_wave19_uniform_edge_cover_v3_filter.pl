use strict;
use warnings;
local $/;
my $source=<STDIN>;
defined $source or die "missing source\n";
my $old='        const auto bn=budget.nodes,bsn=budget.safe_nodes,bs=budget.safe,bu=budget.unsafe;';
my $new=join("\n",
    '        const auto bn=budget.nodes;',
    '        const auto bsn=budget.safe_nodes;',
    '        const auto bs=budget.safe;',
    '        const auto bu=budget.unsafe;');
my $count=($source=~s/\Q$old\E/$new/g);
$count==1 or die "declaration replacement count=$count\n";
my $names=($source=~s/wave19_uniform_edge_cover_v2/wave19_uniform_edge_cover_v3/g);
$names>=6 or die "basename replacement count=$names\n";
print $source;
