#!/usr/bin/env perl

use v5.34.0;
use strict;
use warnings;
use Tk;
#use Tk::JPEG;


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
$window->deiconify; 



my $image_file="mimimicoffee23.ppm"; # Get the image file name.


my $canvas=$window->Canvas(
    -width=>$window_width,
    -height=>$window_height,
    -background=>'white',
)->pack(-fill=>'both',-expand=>1);




# Load image.
my $image;
eval {
	$image=$canvas->Photo(
		-file=>$image_file
	);
};
if ($@) {
	say(STDERR "Error loading image: $@.");
	exit;
}


# Draw the image.
$canvas->createImage(
	420,300,
	-image=>$image,
	-anchor=>"center",
);



$window->deiconify;
MainLoop;



