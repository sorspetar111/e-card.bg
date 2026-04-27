#!/usr/bin/perl
use strict;
use warnings;
use DBI;
use JSON;

# Unified input handling
my $choice;

if (defined $ARGV[0] && $ARGV[0] =~ /^[1-9]$/) {
    $choice = int($ARGV[0]);
} else {
    print "Изберете число от 1 до 9: ";
    chomp($choice = <STDIN>);
    $choice = int($choice);
}

die "Невалидно число! Трябва да е между 1 и 9.\n"
    unless defined $choice && $choice >= 1 && $choice <= 9;

my %config = (
    1 => 10,
    2 => 20,
    3 => 30,
    4 => 40,
    5 => 50,
    6 => 60,
    7 => 70,
    8 => 80,
    9 => 90
);

my @cards;
my $winning_index = int(rand(9));

for my $i (0..8) {
    push @cards, {
        index   => $i + 1,
        value   => $config{$i + 1},
        winning => ($i == $winning_index) ? 1 : 0
    };
}

my $won = $cards[$choice - 1]{winning};
my $win_value = $cards[$choice - 1]{value};
my $multiplicator = 'n';
my $total_win = 0;

if ($won) {
    print "Печелите $win_value стойността от конфигурацията!\n";
    print "Искате ли да продължите и да удвоите печалбата? (y/n): ";
    
    my $resp = <STDIN>;
    chomp $resp;
    
    if ($resp eq 'y') {
        $multiplicator = 'y';
        my $chance = int(rand(2));
        
        if ($chance == 1) {
            $total_win = $win_value * 2;
            print "Честито! Вие спечелихте ${total_win} стойността!\n";
        } else {
            $total_win = 0;
            print "Вие загубихте!\n";
        }
    } else {
        $total_win = $win_value;
        print "Честито! Вие спечелихте ${total_win} стойността!\n";
    }
} else {
    print "Нямате печалба.\n";
    $total_win = 0;
}

my $game_id = sprintf("%06d", int(rand(1000000)));
my $generated_array = encode_json(\@cards);

my $dbh = DBI->connect("dbi:mysql:e_card", "root", "", { RaiseError => 1 });
$dbh->do("SET NAMES utf8");

$dbh->do(
    "INSERT INTO playground_history 
    (game_id, generated_array, input_number, multiplicator, total_win_amount)
    VALUES (?, ?, ?, ?, ?)",
    undef,
    $game_id,
    $generated_array,
    $choice,
    $multiplicator,
    $total_win
);

$dbh->disconnect;

print "Играта приключи. game_id: $game_id\n";
