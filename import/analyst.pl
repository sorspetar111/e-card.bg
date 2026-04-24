#!/usr/bin/perl
use strict;
use warnings;
use DBI;
use Text::CSV;

my $dbh = DBI->connect("dbi:mysql:e_card", "root", "", { RaiseError => 1 });

my $sth = $dbh->prepare("
        SELECT 
            g.title,
            g.rtp,
            b.user_id AS unique_users,
            SUM(b.total_bet) AS total_bet,
            SUM(b.total_win) AS total_win
        FROM games g
        JOIN (SELECT game_id, 
                     user_id, 
                     SUM(bet_amount) total_bet, 
                     SUM(win_amount) total_win 
              FROM betting_info 
              GROUP BY game_id, user_id) b ON g.id = b.game_id
        ORDER BY g.rtp ASC ");

$sth->execute;

my @rows;
while (my $row = $sth->fetchrow_arrayref) {
    push @rows, $row;
}

$sth->finish;
$dbh->disconnect;

my $csv = Text::CSV->new({ binary => 1 }) or die "Text::CSV error";
open my $fh, ">:encoding(utf8)", "report.csv" or die "Cannot open report.csv: $!";

$csv->combine(qw(game_title rtp unique_users total_bet total_win));
print $fh $csv->string(), "\n";

for my $row (@rows) {
    $csv->combine(@$row);
    print $fh $csv->string(), "\n";
}

close $fh;

print "Report generated: report.csv\n";