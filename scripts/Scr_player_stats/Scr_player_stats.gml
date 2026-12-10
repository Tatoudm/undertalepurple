function player_damage(amount)
{
    global.hp = max(global.hp - amount, 0);
}

function player_heal(amount)
{
global.hp = min(global.hp + amount, global.max_hp)
}

function player_gain_exp(amount)
{
    global.exp += amount;

    while global.lv < 20 && global.exp >= global.exp_thresholds[global.lv]
    {
        global.lv += 1;
        global.max_hp += 4;
        global.atk += 2;

        if global.lv mod 4 == 1
        {
            global.def += 1;
        }

        if global.lv == 20
        {
            global.max_hp = 99;
        }

        global.hp = global.max_hp;
    }
}

