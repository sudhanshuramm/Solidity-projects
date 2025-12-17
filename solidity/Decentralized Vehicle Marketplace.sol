// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract vehiclesell{
    struct vehicle {
        string model;
        string name ;
        string carowner;
        address  owneraddress; 
        uint256 price;
        bool issold;
        
    }
    address public shopowner;
    vehicle[] public check;
    event buyerdetails(address indexed ownername  , string model , string name , string newowner,uint price , bool issold);
    event vehiclelist(address indexed name , string emodel , string ename , uint eprice , bool eissold);
    event resold (uint indexed index , uint price);
    

    function addvehicle(string memory emodel,string memory ename ,string memory ecarowner, uint256 eprice) public {
        require(eprice>0,"prise should be greater than zero");
        
        vehicle memory newcar = vehicle(emodel,ename,ecarowner,msg.sender ,eprice, false);
        check.push(newcar);
        emit vehiclelist(msg.sender, emodel, ename, eprice, false);

        }

    function buy(uint num, string memory ename)payable public{
         require(num < check.length, "Vehicle does not exist");
        require(check[num].issold == false,"already sold out");
        require(msg.value >= check[num].price," increase amount");
        vehicle storage c = check[num];
        c.issold = true;
        address previousowner = c.owneraddress;
        c.owneraddress = msg.sender;

        uint extramoney = msg.value - c.price;
        emit buyerdetails(msg.sender, c.model, c.name, ename, c.price, c.issold);
        c.carowner = ename;

        (bool success, ) = previousowner.call{value: c.price}("");
        require(success, "Transfer failed.");
        
        if (extramoney >0){
            (bool rsuccess, ) = msg.sender.call{value: extramoney}("");
        require(rsuccess, "Transfer failed.");
        }
    }

    function resell(uint index , uint amount)public {
        require(index < check.length, "Vehicle does not exist");
        vehicle storage c = check[index];
        require(msg.sender == c.owneraddress,"only owner can call ");
        require (c.issold == true, " cannot resell");
        c.issold = false;
        c.price = amount;
        
        emit resold( index , amount);
    }


}



