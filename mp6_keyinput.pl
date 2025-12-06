#!/usr/bin/env perl

use v5.34.0;
use strict;
use warnings;
use Tk;


my $window_width=800;
my $window_height=600;



my $delay=int(1000/60);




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
	-background=>"white",
)->pack(
	-fill=>"both",
	-expand=>1,
);


my $rect_x=100;
my $rect_y=100;
my $rect_width=50;
my $rect_height=50;
my $rect_id;
my $rect_speed=10;




$rect_id=$canvas->createRectangle(
	$rect_x,
	$rect_y,
	$rect_x+$rect_width,
	$rect_y+$rect_height,
	-fill=>"red",
	-outline=>"black",
);



# Key input.
$window->bind("<w>",sub { MoveRectangle(0,-$rect_speed)});
$window->bind("<s>",sub { MoveRectangle(0,$rect_speed)});
$window->bind("<a>",sub { MoveRectangle(-$rect_speed,0)});
$window->bind("<d>",sub { MoveRectangle($rect_speed,0)});




$window->repeat($delay,(\&AnimationLoop),$canvas,$window);



$window->deiconify;
MainLoop;



# Sub: AnimationLoop
sub AnimationLoop {
	my ($canvas_widget,$window_widget)=@_;
}


# Sub: MoveRectangle
sub MoveRectangle {
	my ($dx,$dy)=@_;
	
	$rect_x+=$dx;
	$rect_y+=$dy;
	
	
	$canvas->move($rect_id,$dx,$dy);
}


