DiceRandom(  ) {
    d = randomIntRange(1,7);
    if( d > 6 ) d = randomIntRange(1,7);
    if( d > 6 ) d = randomIntRange(1,7);
    if( d > 6 ) d = randomIntRange(1,7);
    //drunken code fuck off
    return d;
}

SetDiceBet( val, player = self ) {
    if(!isDefined(player.ice_dicebal)) player.ice_dicebal = int(1000);
    if( val > player.ice_dicebal ) {
        player iPrintLnBold("^1! ^7Bet Can't be bigger than ballance");
        return;
    }

    self.ice_dicebet = val;
    S("Bet Amount set to " + val);
}

DiceCashOut( player = self ) {
    cli_AdjustPoints(player, int(player.ice_dicebal));
    player iPrintLnBold("Cashed Out. +^2" + player.ice_dicebal + " Points");
    player.ice_dicebal = 100;
    player iPrintLnBold("Ballance is now ^1" + (player.ice_dicebal));
}

RollDice( player = self ) {
    pd1 = DiceRandom();
    pd2 = DiceRandom();
    hd1 = DiceRandom();
    hd2 = DiceRandom();

    pt = int(pd1) + int(pd2);
    ht = int(hd1) + int(hd2);
    if(!isDefined(player.ice_dicebet)) player.ice_dicebet = int(200);
    if(!isDefined(player.ice_dicebal)) player.ice_dicebal = int(1000);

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
        bias = int(player.ice_dicebet) / 2;
        player.ice_dicebal = player.ice_dicebal - bias;
        player iPrintLnBold("You Lost! -^1" + int(bias) + "^7 Bal: " + player.ice_dicebal);
    }
}
