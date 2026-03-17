#!/usr/bin/perl -w

@secrets = qw(camel llama alpaca);
@goodUsers = ("Luis", "Luis Ceja", "lou", "luis", "lulu");
print "What is your name? ";
$name = <STDIN>;
chomp($name);
$name =~ s/^\s+|\s+$//g;
if (grep {$_ eq $name} @goodUsers){
    print "Hello, $name! How good of you to be here!\n";
} else {
    $tries = 3;
    $correct = "false";
    print "Hello, $name\n";
    while($correct eq "false" and $tries > 0){
        print "What is the secret word? ($tries remaining...)\n";
        $guess = <STDIN>;
        chomp($guess);
        for my $s (@secrets){
            if($s eq $guess){
                $correct = "true";
                last;
            }
        }
        $tries -= 1;
    }
    if ($correct eq "true"){
        print "Correct! Goodbye!\n";
    }else{
        print "Tsk tsk tsk... You're a bad bunny!\nShoo!\n";
    }
}