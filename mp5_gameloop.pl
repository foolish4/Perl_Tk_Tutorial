#!/usr/bin/env perl

use v5.34.0;
use strict;
use warnings;
use Tk;


my $window_width=800;
my $window_height=600;


my $fps=60;
my $delay=int(1000/$fps);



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



my $canvas=$window->Canvas(
	-width=>$window_width,
	-height=>$window_height,
	-background=>"white",
)->pack(-fill=>"both",-expand=>1);



# Initialize a rectangle.
my $rect_size=50;
my $rect_color="red";
my $rect_x=$window_width/2 - $rect_size/2 +(100);
my $rect_y=$window_height/2 - $rect_size/2 +(100);
my $rect_dx=4;
my $rect_dy=-3;
my $rect_id;


# Game loop.
sub GameLoop {
	$rect_x+=$rect_dx;
	$rect_y+=$rect_dy;
	
	
	if ($rect_x<=0) {
		$rect_x=0;
		$rect_dx=abs($rect_dx);
	}
	elsif ($rect_x+$rect_size>=$window_width) {
		$rect_x=$window_width-$rect_size;
		$rect_dx=-abs($rect_dx);
	}
	
	
	
	if ($rect_y<=0) {
		$rect_y=0;
		$rect_dy=abs($rect_dy);
	}
	elsif ($rect_y+$rect_size>=$window_height) {
		$rect_y=$window_height-$rect_size;
		$rect_dy=-abs($rect_dy);
	}
	
	
	# Redraw.
	$canvas->coords(
		$rect_id,
		$rect_x,
		$rect_y,
		$rect_x+$rect_size,
		$rect_y+$rect_size,
	);
	
	
	# Wait for the next "GameLoop".
	$window->after($delay,\&GameLoop);
}


# Create the rectangle (stored in id).
$rect_id=$canvas->createRectangle(
	$rect_x,
	$rect_y,
	$rect_x+$rect_size,
	$rect_y+$rect_size,
	-fill=>$rect_color,
	-outline=>"black",
	-width=>2,
);




# Start the "GameLoop" after the window is ready.
$window->after($delay,\&GameLoop);



$window->deiconify;
MainLoop;



