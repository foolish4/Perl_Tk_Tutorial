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






my %key_state=(
	'w'=>0,
	'a'=>0,
	's'=>0,
	'd'=>0,
);








# Target.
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
$window->bind("<KeyPress-w>",sub { SetKey('w',1)});
$window->bind("<KeyPress-s>",sub { SetKey('s',1)});
$window->bind("<KeyPress-a>",sub { SetKey('a',1)});
$window->bind("<KeyPress-d>",sub { SetKey('d',1)});

$window->bind("<KeyRelease-w>",sub { SetKey('w',0)});
$window->bind("<KeyRelease-s>",sub { SetKey('s',0)});
$window->bind("<KeyRelease-a>",sub { SetKey('a',0)});
$window->bind("<KeyRelease-d>",sub { SetKey('d',0)});





$window->repeat($delay,(\&AnimationLoop),$canvas,$window);



$window->deiconify;
MainLoop;




# Sub: SetKey.
sub SetKey {
	my ($key,$state)=@_;
	$key_state{$key}=$state;
}






# Sub: AnimationLoop.
sub AnimationLoop {
	my ($canvas_widget,$window_widget)=@_;
	
	
	my $dx=0;
	my $dy=0;
	
	
	if ($key_state{'w'}) {
		$dy-=$rect_speed;
	}
	elsif ($key_state{'s'}) {
		$dy+=$rect_speed;
	}
	elsif ($key_state{'a'}) {
		$dx-=$rect_speed;
	}
	elsif ($key_state{'d'}) {
		$dx+=$rect_speed;
	}
	
	
	# Only move the rectangle if there is a change in position.
	if ($dx!=0 || $dy!=0) {
		$rect_x += $dx;
		$rect_y += $dy;
		
		$canvas->move($rect_id, $dx, $dy);
	}
}



