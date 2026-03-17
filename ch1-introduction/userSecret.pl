#!/usr/bin/perl -w

%words = qw(
    fred    camel
    barney  llama
    betty   alpaca
    wilma   alpaca
);

print "What is your name? ";
$name = <STDIN>;
chomp($name);
print "Hello, $name!\n";
$secret = $words{$name} // "";
if ($secret eq ""){
    $secret = "groucho";
}
print "What is the secret word? ";
$guess = <STDIN>;
chomp($guess);
while($guess ne $secret){
    print "Wrong! Try again! What is the secret word? ";
    $guess = <STDIN>;
    chomp($guess);
}