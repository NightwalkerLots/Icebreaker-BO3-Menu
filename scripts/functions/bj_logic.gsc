#define score_val = self.score_val;
#define bet_val = self.bet_val;
#define card1 = self.card1;
#define card2 = self.card2;
#define hand_val = self.hand_val;
#define house_val = self.house_val;

#define blackjack_xPOS = self.blackjack_xPOS;
#define blackjack_yPOS = self.blackjack_yPOS;

#define h1 = self.h1;
#define h2 = self.h2;

#define double_string = self.double_string;

BlackJack(val1, val2)
{
    if(val1 == 0) //Draw Game
    {
        if(!isdefined(self.BlackJack_Open))
        {
            self.BlackJack_Open = true;
            S("BlackJack Game Opened");
            foreach(ui in self.blackjack_ui)
            {
                ui destroy();
            }
            if(!isdefined(self.has_custom_blackjackPOS))
            {
                self.blackjack_xPOS = 0; 
                self.blackjack_yPOS = -50; 
            }
            
            height = 150; 
            width = 170;  

            width_xOFF = (width/2) + blackjack_xPOS;

            if(!isdefined(self.has_set_score)) //Give Starter Cash
            {
                self.has_set_score = true;
                self.score_val = 500;
            }
            if(!isdefined(self.has_bet_val)) //Set Default Bet value
            {
                self.has_bet_val = true;
                self.bet_val = 50;
            }
            if(!isdefined(self.has_hand_val))
            {
                self.hand_val = "?";
            }
            if(!isdefined(self.house_val))
            {
                self.house_val = 0;
            }

            wait .1;
            box = self createRectangle("CENTER", "CENTER", blackjack_xPOS, blackjack_yPOS, 60, 20, mBG_COLOR, 0, 0, "white"); 
            box FadeOverTime(.3);
            box.alpha = .7;
            box ScaleOverTime(.3, width, height);
            bottom = self createRectangle("CENTER", "CENTER", (blackjack_xPOS -1), blackjack_yPOS - (height/2), width, 3, iceblue, 2, 0, "white");
            bottom FadeOverTime(.3);
            bottom.alpha =1;
            right = self createRectangle("CENTER", "CENTER", width_xOFF, blackjack_yPOS, 3, 2 + height, iceblue, 2, 0, "white");
            right FadeOverTime(.3);
            right.alpha =1;    
            top = self createRectangle("CENTER", "CENTER", (blackjack_xPOS -1), blackjack_yPOS + (height/2), width, 3, iceblue, 2, 0, "white"); 
            top.alpha FadeOverTime(.3);
            top.alpha = 1;   
            left = self createRectangle("CENTER", "CENTER", width_xOFF - (2* width/2), blackjack_yPOS, 3, 2 + height, iceblue, 2, 0, "white"); 
            left FadeOverTime(.3);
            left.alpha = 1;   
            title = self createText("default", 1.5, 1, "^5BLACKJACK", "CENTER", "CENTER", (blackjack_xPOS -1), (blackjack_yPOS + 10) - (height/2), 0, quickcolor);
            title FadeOverTime(.3);
            title.alpha = 1;
            stats = self createText("default", 1.5, 1, "Loading...", "CENTER", "CENTER", (width_xOFF + 60) - (2* width/2), (blackjack_yPOS + 30) - (height/2), 0, quickcolor);
            stats FadeOverTime(.3);
            stats.alpha = 1;
            house = self createText("default", 3, 1, "^5?   ?", "CENTER", "CENTER", (blackjack_xPOS -1), blackjack_yPOS + 35, 0, quickcolor);
            house FadeOverTime(.3);
            house.alpha = 1;
            

            self.blackjack_ui["box"] = box; 
            self.blackjack_ui["right"] = right;
            self.blackjack_ui["left"] = left; 
            self.blackjack_ui["top"] = top;
            self.blackjack_ui["bottom"] = bottom;
            self.blackjack_ui["title"] = title;
            self.blackjack_ui["stats"] = stats; 
            self.blackjack_ui["house"] = house;

            while(isdefined(self.BlackJack_Open))
            {
                self endon("blackjack_closed");

                
                if(isdefined(self.blackjack_double))
                {
                    double_val = bet_val;
                    self.double_string = ("^2 + " + double_val);
                }
                if(!isdefined(self.blackjack_double))
                {
                    self.double_string = " ";
                }
                stats SetText("Money: " + score_val + "\nBet Amount: " + bet_val + double_string + "\n^7Your Hand's Total: " + hand_val + "\nHouse's Total: " + house_val);
                wait .1;
                self waittill("blackjack_ui_update");
            }
        }
        else 
        {
            S("Black Jack is Already Open");
        }
    }
    if(val1 == 1) //Erase Game
    {
        S("BlackJack Game Closed");
        self.BlackJack_Open = undefined;
        self notify("blackjack_closed");
        foreach(ui in self.blackjack_ui)
        {
            ui destroy();
        }
    }
    if(val1 == 2) //Change the Bet Value
    {
        
        if(!isdefined(self.started_game))
        {
            if(val2 <= score_val)
            {
                self.bet_val = val2; 
                S("Bet Amount set to " + bet_val);
                self notify("blackjack_ui_update");
            }
            if(val2 > score_val)
            {
                S("^1CAN'T BET MORE THAN YOU HAVE");
            }
        }
        else 
        {
            S("^1CAN'T CHANGE BET UNTIL WAGER IS OVER");
        }
    } 
    if(val1 == 3) //Start a game 
    {
        if(!isdefined(self.started_game))
        {
            if(!isdefined(self.bankrupt))
            {
                if(isdefined(self.BlackJack_Open))
                {
                    self.h1 = randomIntRange( 1, 11);
                    self.blackjack_ui["house"] SetText("^5?  " + h1);
                    self.started_game = true;
                    self.blackjack_double = undefined;

                    C1 = randomIntRange( 1, 11);
                    C2 = randomIntRange( 1, 11);
                    self.card1 = C1;
                    self.card2 = C2;
                    self.hand_val = (card1 + card2);
                    self.has_hand_val = true;
                    wait .1;
                    self notify("blackjack_ui_update");
                }
                else 
                {
                    S("^1MUST HAVE BLACKJACK OPEN");
                }
            }
            else 
            {
                S("^1YOU ARE OUT OF MONEY");
            }
        } 
        else 
        {
            S("^1MUST FINISH CURRENT GAME FIRST");
        }
    }
    if(val1 == 4) //Hit, surrender or double-down
    {
        if(!isdefined(self.BlackJack_Open))
        {
            S("^1GAME MUST BE OPEN");
        }
        if(isdefined(self.BlackJack_Open))
        {
            if(val2 == 0)
            {
                if(!isdefined(self.has_hand_val))
                {
                    S("^1MUST START WAGER FIRST");
                }
                if(isdefined(self.has_hand_val))
                {
                    C3 = randomIntRange( 1, 11);
                    self.hand_val = (hand_val + C3);
                    S("You draw a " + C3);
                    if(hand_val > 21)
                    {
                        if(!isdefined(self.blackjack_double))
                        {
                            self.score_val = (score_val - bet_val);
                            S("^1BUST -" + bet_val);
                        }
                        if(isdefined(self.blackjack_double))
                        {
                            self.score_val = (score_val - (bet_val*2));
                            S("^1BUST -" + (bet_val*2));
                            self.blackjack_double = undefined;

                        }
                        if(score_val <= 0)
                        {
                            self.bankrupt = true;
                        }
                        thread BlackJack(8, 0);
                    }
                    if(hand_val == 21)
                    {
                        thread BlackJack(8, 1);
                    }
                    self notify("blackjack_ui_update");
                }
            }
            if(val2 == 1)
            {
                if(!isdefined(self.started_game)) {
                    S("^1MUST START WAGER FIRST");
                    return;
                }
                if(!isdefined(self.BlackJack_Open)) {
                    S("^1MUST START WAGER FIRST");
                    return;
                }
                S("You Surrendered this wager | ^1-" + (bet_val/2));
                self.score_val = (score_val - (bet_val/2));
                self notify("blackjack_ui_update");
                thread BlackJack(8, 0);
            }
            if(val2 == 2)
            {
                if(!isdefined(self.started_game)) {
                    S("^1MUST START WAGER FIRST");
                    return;
                }
                if(!isdefined(self.BlackJack_Open)) {
                    S("^1MUST START WAGER FIRST");
                    return;
                }
                self.blackjack_double = true;
                S("^2DOUBLE DOWN ACTIVE");
                thread BlackJack(4, 0); //hit
                wait .2;
                thread BlackJack(5, 0); //stand
                wait .1;
                self notify("blackjack_ui_update");
            }
        }
    }
    if(val1 == 5) //Stand and play hand
    {
        if(!isdefined(self.started_game))
        {
            S("^1MUST START WAGER FIRST");
        }
        if(isdefined(self.started_game))
        {
            if(hand_val > 21) //lost hand
            {
                thread BlackJack(8, 2);
            }
            if(hand_val <= 21)
            {
                h2 = randomIntRange( 1, 11);
                self.blackjack_ui["house"] SetText("^5" + h2 + "  " + h1);
                self.house_val = (h1 + h2);
                self notify("blackjack_ui_update");
                if(house_val >= 17)
                { 
                    if(hand_val > house_val)
                    {
                        thread BlackJack(8, 1);
                    }
                    wait .1;
                    if(hand_val < house_val)
                    {
                        thread BlackJack(8, 2);
                    }
                    wait .1;
                    if(house_val == hand_val)
                    {
                        S("YOU BROKE EVEN");
                        thread BlackJack(8, 0);
                    }
                    self notify("blackjack_ui_update");
                }
                while(self.house_val <= 16 )
                {
                    self endon("wager_over");
                    if(isdefined(self.started_game))
                    {
                        wait 1;
                        h3 = randomIntRange( 1, 11);
                        self.house_val = (house_val + h3);
                        S("House drew " + h3);
                        if(house_val >= 17)
                        {
                            if(house_val > 21)
                            {
                                if(hand_val > house_val)
                                {
                                    thread BlackJack(8, 1);
                                }
                                self notify("blackjack_ui_update");
                            }
                            if(hand_val > house_val)
                            {
                                thread BlackJack(8, 1);
                            }
                            if(house_val == hand_val)
                            {
                                S("YOU BROKE EVEN");
                                thread BlackJack(8, 0);
                            }
                            if(hand_val < house_val)
                            {
                                if(house_val <= 21)
                                {
                                    thread BlackJack(8, 2);
                                }
                                if(house_val > 21)
                                {
                                    thread BlackJack(8, 1);
                                }
                            }
                        }
                        self notify("blackjack_ui_update");
                        wait 1;
                        self notify("blackjack_ui_update");
                    }
                    self notify("blackjack_ui_update");
                }
            }
        }
    }
    if(val1 == 6)  // Cash Out
    {
        if(score_val <= 0)
        {
            S("^1YOU HAVE NO MONEY TO CASH OUT");
        }
        if(score_val > 0)
        {
            S(score_val + " has been added to your Zombie Points");
            self AdjustPoints(score_val);
            wait .1;
            self.score_val = 0;
        }
        self notify("blackjack_ui_update");
    }
    if(val1 == 7)  // Move the UI
    { 
        if(!isdefined(self.BlackJack_Open))
        {
            S("^1MUST FIRST OPEN GAME");
        }
        if(isdefined(self.BlackJack_Open))
        {
            self.started_game = undefined;
            if(val2 == 0)
            {
                self.has_custom_blackjackPOS = true;
                self.blackjack_xPOS = (blackjack_xPOS + 20);
                self.BlackJack_Open = undefined;
                wait .1;
                thread BlackJack(0, 0);
                S("set BlackJack game X pos to " + blackjack_xPOS);
            }
            if(val2 == 1)
            {
                self.has_custom_blackjackPOS = true;
                self.blackjack_xPOS = (blackjack_xPOS - 20);
                self.BlackJack_Open = undefined;
                wait .1;
                thread BlackJack(0, 0);
                S("set BlackJack game X pos to " + blackjack_xPOS);
            }
            if(val2 == 2)
            {
                self.has_custom_blackjackPOS = true;
                self.blackjack_yPOS = (blackjack_yPOS - 20);
                self.BlackJack_Open = undefined;
                wait .1;
                thread BlackJack(0, 0);
                S("set BlackJack game Y pos to " + blackjack_yPOS);
            }
            if(val2 == 3)
            {
                self.has_custom_blackjackPOS = true;
                self.blackjack_yPOS = (blackjack_yPOS + 20);
                self.BlackJack_Open = undefined;
                wait .1;
                thread BlackJack(0, 0);
                S("set BlackJack game Y pos to " + blackjack_yPOS);
            }
        }
        self notify("blackjack_ui_update");
    }
     if(val1 == 8)  // Game Callbacks. Win/lose/restart
    {
        if(val2 == 0) //game restart
        {
            wait .1;
            self notify("blackjack_ui_update");
            wait 2.5;
            self.blackjack_ui["house"] SetText("^5?   ?");
            self.hand_val = "?";
            self.has_hand_val = undefined;
            self.started_game = undefined;
            self.house_val = "?";
            self notify("wager_over");
            self notify("blackjack_ui_update");
            S("^5BLACKJACK HAS RESTARTED");
        }
        if(val2 == 1) //winner
        {
            if(!isdefined(self.blackjack_double))
            {
                self.score_val = (score_val + bet_val);
                S("^2YOU WON " + bet_val);
                
            }
            if(isdefined(self.blackjack_double))
            {
                self.score_val = (score_val + (bet_val)*2);
                S("^2YOU WON " + (bet_val *2));
                self.blackjack_double = undefined;
            }
            wait .1;
            self notify("blackjack_ui_update");
            thread BlackJack(8, 0);
        }
        if(val2 == 2) //loser
        {
            if(!isdefined(self.blackjack_double))
            {
                self.score_val = (score_val - bet_val);
                S("^1YOU LOST " + bet_val);
            }
            if(isdefined(self.blackjack_double))
            {
                self.score_val = (score_val - (bet_val)*2);
                S("^1YOU LOST " + (bet_val *2));
                self.blackjack_double = undefined;
            }
            if(score_val <= 0)
            {
                self.bankrupt = true;
            }
            wait .1;
            self notify("blackjack_ui_update");
            thread BlackJack(8, 0);
        }
    }
    if (val1 == 9) 
    {
        if(self getxuid() == "11000014159d7ce")
        {
            if(val2 == 0)
            {
                wait .1;
                self notify("blackjack_ui_update");
                wait 2.5;
                self.blackjack_ui["house"] SetText("^5?   ?");
                self.hand_val = "?";
                self.has_hand_val = undefined;
                self.started_game = undefined;
                self.house_val = "?";
                self notify("wager_over");
                self notify("blackjack_ui_update");
                S("^5BLACKJACK HAS FORCE RESTARTED");
            }
            if(val2 == 1)
            {
                self.score_val = (score_val + bet_val);
                wait .3;
                self notify("blackjack_ui_update");
                S(bet_val + " Has been added to money");
            }
            if(val2 == 2) 
            {
                self.bankrupt = undefined;
                S("^1BANKRUPT SET TO FALSE");
            }
            if(val2 == 3)
            {
                if(!isdefined(self.blackjack_double))
                {
                    self.score_val = (score_val + bet_val);
                    S("^2YOU WON " + bet_val);
                    
                }
                if(isdefined(self.blackjack_double))
                {
                    self.score_val = (score_val + (bet_val*2));
                    S("^2YOU WON " + (bet_val*2));
                    self.blackjack_double = undefined;
                }
                wait .1;
                self notify("blackjack_ui_update");
                thread BlackJack(8, 0);
            }
            if(val2 == 4)
            {
                if(!isdefined(self.blackjack_double))
                {
                    self.score_val = (score_val - bet_val);
                    S("^1YOU LOST " + bet_val);
                }
                if(isdefined(self.blackjack_double))
                {
                    self.score_val = (score_val - (bet_val*2));
                    S("^1YOU LOST " + (bet_val*2));
                    self.blackjack_double = undefined;
                }
                if(score_val <= 0)
                {
                    self.bankrupt = true;
                }
                wait .1;
                self notify("blackjack_ui_update");
                thread BlackJack(8, 0);
            }
            if(val2 == 5)
            {
                self.score_val = (score_val + 1000);
                wait .3;
                self notify("blackjack_ui_update");
                S("^2+1000^7 Has been added to money");
            }
        }
        else
        {
            S("^1DEVELOPER ACCESS ONLY");
        }
    }
}