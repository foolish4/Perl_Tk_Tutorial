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




# Draw init rect.
my $rect_size=50;
my $rect_speed=5;
my $rect_x=10;
my $rect_direction=1;
my $rect_id;



$rect_id=$canvas->createRectangle(
	$rect_x,
	$window_height/2 - $rect_size/2,
	$rect_x + $rect_size,
	$window_height/2 + $rect_size/2,
	-fill=>"red",
	-outline=>"black",
);




$window->repeat($delay,\&AnimationLoop,$canvas,$window);



$window->deiconify;
MainLoop;



# Sub: AnimationLoop
sub AnimationLoop {
	my ($canvas_widget,$window_widget)=@_;
	
	$rect_x+=$rect_direction*$rect_speed;
	
	
	if ($rect_x>=$window_width-$rect_size) {
		$rect_x=$window_width-$rect_size;
		$rect_direction*=-1;
	}
	elsif ($rect_x<=0) {
		$rect_x=0;
		$rect_direction*=-1;
	}
	
	
	
	my $dx=$rect_direction*$rect_speed;
	my $dy=0;
	$canvas_widget->move($rect_id,$dx,$dy);
}



