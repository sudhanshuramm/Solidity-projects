// SPDX-License-Identifier: MIT
pragma solidity >0.8.0;

contract scientificCalculator{

    function power(uint num) public pure returns(uint){
        if (num == 0) return 0;
        else{
            return num **2;
        }
    }

    function squareroot(int num) public pure returns(int){
        require(num >0 ,"Cannot calculate square root of zero");
        if (num == 0) return 0;
        
        int256 result = num/2;
        for (uint i =0; i<10;i++){
            result = (result +num/result)/2;

        }
        return result;

    }
    
}