#!/usr/bin/env perl

use v5.34.0;
use strict;
use warnings;
use Tk;


my $window_width=800;
my $window_height=600;


my $window=MainWindow->new;
$window->withdraw;
$window->update;


my $screen_width=$window->screenwidth;
my $screen_height=$window->screenheight;
my $x_pos=int(($screen_width-$window_width)/2);
my $y_pos=int(($screen_height-$window_height)/2);


$window->geometry("${window_width}x${window_height}+${x_pos}+${y_pos}");
$window->configure(-background=>"blue");
$window->resizable(0,0);
$window->deiconify;
$window->title("hello");


my $canvas=$window->Canvas(
	-width=>$window_width,
	-height=>$window_height,
	-background=>'white',
)->pack(-fill=>'both',-expand=>1);


# Draw text.
$canvas->createText(
	200,100,
	-text=>"Hello, world!",
	-font=>"{Times New Roman} 24 bold",
	-fill=>'darkred',
	-anchor=>'center',
);



$window->deiconify;
MainLoop;



