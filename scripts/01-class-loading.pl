#!/usr/bin/env perl

use strict;
use warnings;

# Benchmark: Class loading
# Compares startup + class loading overhead across Perl OO frameworks

my @frameworks = (
  { name => 'Venus', script => 'scripts/venus/01-class-loading.pl' },
  { name => 'Mo',    script => 'scripts/mo/01-class-loading.pl' },
  { name => 'Mojo',  script => 'scripts/mojo/01-class-loading.pl' },
  { name => 'Moo',   script => 'scripts/moo/01-class-loading.pl' },
  { name => 'Moose', script => 'scripts/moose/01-class-loading.pl' },
  { name => 'Mouse', script => 'scripts/mouse/01-class-loading.pl' },
);

my @commands;
for my $fw (@frameworks) {
  push @commands, '-n', $fw->{name}, perl(path($fw->{script}));
}

my @args = (
  'hyperfine',
  '--warmup', '3',
  '--min-runs', '10',
  '-N',
  @commands,
);

print "Running: @args\n\n";
exec @args;

sub libs {
  map "-I@{[path($_)]}", qw(lib local/lib/perl5)
}

sub path {
  join("/", $ENV{PWD}, @_)
}

sub perl {
  "@{[join(' ', $^X, libs(), @_)]}"
}
