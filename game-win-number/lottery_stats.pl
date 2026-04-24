#!/usr/bin/perl
use strict;
use warnings;
use DBI;

my $dbh = DBI->connect("dbi:mysql:e_card", "root", "", { RaiseError => 1 });

$dbh->do("SET NAMES utf8");

my $total_games = $dbh->selectrow_array("SELECT COUNT(*) FROM playground_history");
my $avg_win = $dbh->selectrow_array("SELECT AVG(total_win_amount) FROM playground_history");
my $games_with_mult = $dbh->selectrow_array("SELECT COUNT(*) FROM playground_history WHERE multiplicator = 'y'");
my $max_loss = $dbh->selectrow_array("SELECT MIN(total_win_amount) FROM playground_history");
my $max_win = $dbh->selectrow_array("SELECT MAX(total_win_amount) FROM playground_history");
my $net_result = $dbh->selectrow_array("SELECT SUM(total_win_amount) FROM playground_history");

my $mult_percent = $total_games > 0 ? ($games_with_mult / $total_games) * 100 : 0;

print "=" x 40, "\n";
print "Статистика на игрите\n";
print "=" x 40, "\n";
print "Брой игри: $total_games\n";
print "Средна печалба: $avg_win\n";
print "Брой игри с мултипликатор: $games_with_mult\n";
print "Процент игри с мултипликатор: $mult_percent%\n";
print "Най-голяма загуба: $max_loss\n";
print "Най-голяма печалба: $max_win\n";
print "Нетен резултат: $net_result\n";
print "=" x 40, "\n";

$dbh->disconnect;