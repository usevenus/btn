#!/usr/bin/env perl

use strict;
use warnings;

use Benchmark qw(cmpthese);

# Define a class for each framework with a simple accessor

package User::Venus {
  use Venus::Class;
  attr 'name';
}

package User::Mo {
  use Mo;
  has 'name';
}

package User::Mojo {
  use Mojo::Base -base;
  has 'name';
}

package User::Moo {
  use Moo;
  has 'name' => (is => 'rw');
}

package User::Moose {
  use Moose;
  has 'name' => (is => 'rw');
  __PACKAGE__->meta->make_immutable;
}

package User::Mouse {
  use Mouse;
  has 'name' => (is => 'rw');
  __PACKAGE__->meta->make_immutable;
}

package main;

# Create instances
my $venus = User::Venus->new(name => 'test');
my $mo    = User::Mo->new(name => 'test');
my $mojo  = User::Mojo->new(name => 'test');
my $moo   = User::Moo->new(name => 'test');
my $moose = User::Moose->new(name => 'test');
my $mouse = User::Mouse->new(name => 'test');

print "Benchmark: Accessor get/set\n\n";

cmpthese(-5, {
  'Venus' => sub { $venus->name; $venus->name('new') },
  'Mo'    => sub { $mo->name;    $mo->name('new') },
  'Mojo'  => sub { $mojo->name;  $mojo->name('new') },
  'Moo'   => sub { $moo->name;   $moo->name('new') },
  'Moose' => sub { $moose->name; $moose->name('new') },
  'Mouse' => sub { $mouse->name; $mouse->name('new') },
});
