module sui_week_1::garden;

use std::string;

public struct Flower has key, store {
    id: UID,
    name: string::String,
    growth: u64,
}

public struct Garden has key {
    id: UID,
    totalFlower: u64,
}

fun init(ctx: &mut TxContext) {
    let garden = Garden {
        id: object::new(ctx),
        totalFlower: 0,
    };

    transfer::share_object(garden)
}

entry fun createFlow(garden: &mut Garden, name: vector<u8>, ctx: &mut TxContext) {
    let flower = Flower {
        id: object::new(ctx),
        name: string::utf8(name),
        growth: 50,
    };
    garden.totalFlower = garden.totalFlower+1;

    transfer::transfer(flower, tx_context::sender(ctx))
}

entry fun waterFlower(flower: &mut Flower, _ctx: &mut TxContext) {
  
        flower.growth = flower.growth+1
   
}

entry fun fertilizeFlower(flower: &mut Flower, amount: u64, _ctx: &mut TxContext) {
    flower.growth = flower.growth+amount
}
