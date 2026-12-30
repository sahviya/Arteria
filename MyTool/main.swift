import Foundation

//let prod = Product(id: 101, name: "Shoes", price: 3489, quantity: 1)
//print ("Product ID: \(prod.id)")
//

print("-------------WELCOME TO MARKETMATE--------------")
var choice = 0
while choice != 7 {
    
    print("""
 1. Add Product
 2. View Products
 3. Search Product
 4. Update Product
 5. Delete Product
 6. Manage Sales
 7. Exit
 
 Enter your choice:
 """)
    choice = getIntInput()
    print("You Selected: \(choice)")

    print("You Selected : \(choice)")
    var products: [Product] = []
    
    switch choice{
    case 1 : print("Add product Selected")
        
        
        print("Enter ID:")
        let id = getIntInput()
        
        print("Enter product name:")
        let name = getStringInput()
        
        print("Enter price:")
        let price = getDoubleInput()
        
        print("Enter quantity:")
        let quantity = getIntInput()
        
        let product = Product(
            id: id,
            name: name,
            price: price,
            quantity: quantity
        )
        products.append(product)
        print("Product added successfully!")
        
        
        
    case 2 : print("View Product")
        if products.isEmpty {
            print("No products available!")
        } else {
            for product in products {
                print("ID: \(product.id)")
                print("Name: \(product.name)")
                print("Price: \(product.price)")
                print("Quantity: \(product.quantity)")
            }
        }
        
    case 3 : print("Search Product")
    case 4 : print("Update Product")
    case 5 : print("Delete Product")
    case 6 : print("Manage Sales")
    case 7 : print("Exiting Market Mate.. THANK YOU VISIT AGAIN")
    default : print("Invalid Choice!! ")
    }
}


func getIntInput() -> Int {
    return Int(readLine() ?? "") ?? 0
}

func getDoubleInput() -> Double {
    return Double(readLine() ?? "") ?? 0.0
}

func getStringInput() -> String {
    return readLine() ?? ""
}
