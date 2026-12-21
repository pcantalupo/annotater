use strict;
use warnings;
use File::Path qw(remove_tree);
use Test::More tests => 5;

# Runs the example/ folder shown to new users. Its database path (db/viruses)
# is relative to the directory where Reann.pl is started.

BEGIN {
	use_ok('Reann');
}

chdir("example") or die "Run the tests from the repository root\n";
remove_tree("annotater");

# capture the progress messages
open (my $log, ">", \my $output) or die "Can't capture output: $!\n";
my $stdout = select($log);

my $ra = Reann->new( {	'config' => 'config.txt',
			'file'   => 'e7.fa',
			'folder' => 'annotater',
		  }
		);
$ra->run;
$ra->Report;

select($stdout);
close ($log);

open (my $in, "<", "ann.report.txt") or die "Can't open ann.report.txt: $!\n";
my @lines = <$in>;
close ($in);
is( scalar(@lines), 2,                "example: header plus one row per sequence");
like( $lines[1] // "", qr/NC_001526/, "example: E7 hits the HPV16 genome");
like( $output, qr/^\[1\/1\] blastn against \S*db\/viruses$/m, "example: search progress is printed");
like( $output, qr/^1 of 1 sequences had a hit$/m,             "example: hit count is printed");

chdir("../..");    # Reann->new moved into example/annotater
