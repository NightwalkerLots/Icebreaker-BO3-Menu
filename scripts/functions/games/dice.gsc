DiceRandom(  ) {
    d = randomIntRange(1,7);
    if( d > 6 ) d = randomIntRange(1,7);
    if( d > 6 ) d = randomIntRange(1,7);
    if( d > 6 ) d = randomIntRange(1,7);
    //drunken code fuck off
    return d;
}

SetDiceBet( val ) {
    self.ice_dicebet = val;
    S("Bet Amount set to " + val);
}

RollDice( player = self ) {
    pd1 = DiceRandom();
    pd2 = DiceRandom();
    hd1 = DiceRandom();
    hd2 = DiceRandom();

    pt = int(pd1) + int(pd2);
    ht = int(hd1) + int(hd2);
    if(!isDefined(player.ice_dicebet)) player.ice_dicebet = int(200);
    if(!isDefined(player.ice_dicebal)) player.ice_dicebal = int(2000);

    if( player.ice_dicebal <= 0 ) {
        player iPrintLnBold("BankRupt :(");
        return;
    }

    player iPrintLnBold("Your Roll: ^1" + pd1 + " ^7& ^1" + pd2 + " ^7Total: ^1" + pt);
    wait 1.1;
    player iPrintLnBold("House Roll: ^1" + hd1 + " ^7& ^1" + hd2 + " ^7Total: ^1" + ht);
    wait 1.1;

    if( pt == ht ) {
        player iPrintLnBold("You Broke Even!");
        return;
    }

    if( pt > ht ) { // player win
        player.ice_dicebal = player.ice_dicebal + player.ice_dicebet;
        player iPrintLnBold("You Won! +^2" + int(player.ice_dicebet) + "^7 Bal: " + player.ice_dicebal);
    } else { //player lose
        player.ice_dicebal = player.ice_dicebal - player.ice_dicebet;
        player iPrintLnBold("You Lost! -^1" + int(player.ice_dicebet) + "^7 Bal: " + player.ice_dicebal);
    }
}