#!/usr/bin/perl -w

$secretword = "llama";
print "What is your name? ";
$name = <STDIN>;
chomp $name;
if ($name eq "Luis"){
    print "Hello again, $name! How good to see you again!\n";
} else {
    print "Hello $name!\n";
    print "What is the secret word? ";
    $guess = <STDIN>;
    chomp($guess);
    $retry = 3;
    while ($guess ne $secretword and $retry > 0){
        print "Wrong answer! $retry tries remaining.\nWhat is the secret word? ";
        $retry -= 1;
        $guess = <STDIN>;
        chomp($guess);
    }
    if ($retry > 0){
        print "Correct! Good-bye!\n";
    } else {
        print "Tsk tsk tsk... You're a bad bunny!\nShoo!\n"
    }
}