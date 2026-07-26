terraform {

required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.71.0"
    }
  }
}

provider "azurerm" {
  features {
    
  }
}

# variable "resource_name" {
  

# }

variable "resource_name1" {

}

resource "azurerm_resource_group" "rg1" {
  for_each ={
    rg1="centralindia"
    rg2 ="westeurope" 
    rg3="eastus"
    rg4="eastus"
  }
  #  for_each =toset(var.resource_name1)
    name =each.key
    location =each.value
  
}

# resource "azurerm_resource_group" "rgggg2" {
#     name ="rg"
#     location ="centralindia"
  
# }


# resource "azurerm_resource_group" "rgggg1" {

#     name ="doess"
#     location ="centralindia"
  
# }

# resource "azurerm_resource_group" "rgggg2" {
#     name ="s"
#     location ="centralindia"
  
# }




