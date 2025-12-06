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


$window->geometry("${window_width}x${window_height}+${x_pos}+${y_pos}");	# Width, height, (position).
$window->configure(-background=>"blue");
$window->resizable(0,0);
$window->deiconify;
$window->title("hello");



my $canvas=$window->Canvas(
	-width=>$window_width,
	-height=>$window_height,
	-background=>'white',
)->pack(-fill=>'both',-expand=>1);



# Create a rectangle.
$canvas->createRectangle(
	0,	# x
	0,	# y
	0+100,	# x+width
	0+100,	# y+height
	-fill=>'red',
	#-outline=>'black',
	-width=>0,
);


# Create a oval.
$canvas->createOval(
	0,
	100,
	0+100,
	100+100,
	-fill=>'blue',
	#-outline=>'black',
	-width=>0,
);


# Create a triangle (polygon).
$canvas->createPolygon(
	150,300,
	50,500,
	250,500,
	-fill=>'green',
	#-outline=>'black',
	#-width=>0,
);


$window->deiconify;
MainLoop;



