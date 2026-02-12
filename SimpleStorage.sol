// SPDX-License-Identifier: MIT
pragma solidity 0.8.31; // our solidity version

contract SimpleStorage {

    //working with variable and basic functions
    uint256 public  favoriteNumber = 100;
    int32 favoriteIntNumber = -77;
    string favoriteText ="One hundred";

    function updateFavoriteNumber  (uint256 _favoriteNumber) public {
     favoriteNumber = _favoriteNumber;
    }

    function retrieve() public view returns ( uint256) {
     return favoriteNumber;
    }
    function retrieveFavoriteIntNumber() public view returns ( int32) {
     return favoriteIntNumber;
    }

    //making dynamic arrays
    struct Person{
        string name;
        uint256 age;
        address wallet_address;
    }

    Person[] public listOnPersons;
    mapping ( string => uint256) public nameToAge;

    //add to array
    function addPerson (string memory  _name, uint256 _age, address _wallet_address) public {
        Person memory newPerson = Person(_name,_age,_wallet_address);
        listOnPersons.push(newPerson);
        nameToAge[_name] = _age;
    }
}
