#!/usr/bin/perl
use strict;
use warnings;
use DBI;
use Text::CSV;

my $games_file = 'docs/games.csv';
my $betting_file = 'docs/betting_info.csv';

my $dbh = DBI->connect("dbi:mysql:e_card", "root", "", { RaiseError => 1 });

sub read_csv {
    my ($file) = @_;
    my $csv = Text::CSV->new({ binary => 1 }) or die "Text::CSV error: $!";
    open my $fh, "<:encoding(utf8)", $file or die "Cannot open $file: $!";
    
    my $headers = $csv->getline($fh);
    my @data;
    
    while (my $row = $csv->getline($fh)) {
        push @data, $row;
    }
    
    close $fh;
    return \@data;
}

my $games_data = read_csv($games_file);
for my $row (@$games_data) {
    $dbh->do("INSERT INTO games (id, title, rtp) VALUES (?, ?, ?)", 
        undef, $row->[0], $row->[1], $row->[2]);
}

my $betting_data = read_csv($betting_file);
for my $row (@$betting_data) {
    $dbh->do("INSERT INTO betting_info (user_id, game_id, bet_amount, win_amount) VALUES (?, ?, ?, ?)",
        undef, $row->[0], $row->[1], $row->[2], $row->[3]);
}

$dbh->disconnect;

print "Data imported successfully.\n";