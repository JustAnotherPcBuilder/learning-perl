#!/usr/bin/perl -w

print "What is your name? ";
$name = <STDIN>;
chomp ($name);
if ( $name eq "Luis Ceja"){
    print "Oh, hello again, Luis! How good of you to be here!\n";
} else{
    print "Hello, $name!\n";
}
