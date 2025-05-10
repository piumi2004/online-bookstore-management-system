package com.obms.onlinebookstoremanagementsystem.model;

public class inventoryItem {
    private String itemID;
    private int availableStock;

    public inventoryItem(){
    }

    public inventoryItem(String itemID, int availableStock) {
        this.itemID = itemID;
        this.availableStock = availableStock;
    }

    public String getItemID() {
        return itemID;
    }

    public void setItemID(String itemID) {
        this.itemID = itemID;
    }

    public int getAvailableStock() {
        return availableStock;
    }

    public void setAvailableStock(int availableStock) {
        this.availableStock = availableStock;
    }

    @Override
    public String toString() {
        return "inventoryItem{" +
                "itemID='" + itemID + '\'' +
                ", availableStock=" + availableStock +
                '}';
    }
}
