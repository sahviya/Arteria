import Foundation

print("-------------WELCOME TO MARKETMATE--------------")


var choice = 0
var products: [Product] = []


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
               
                print("Qusntity: \(product.quantity)")
            }
        }
        
    case 3 : print("Search Product")
        
        
        print("Enter Product ID to search: ")
        let searchID = getIntInput()
        
        if let product = products.first(where: {$0.id == searchID}){
            print("Product Found!")
            print("ID: \(product.id)")
            print("Name: \(product.name)")
            print("Price: \(product.price)")
            print("Quantity: \(product.quantity)")
        }
        else {
            print("Product Not Found!")
        }
    case 4 : print("Update Product")
        
        print("Enter Product ID to Update: ")
        let updateID = getIntInput()
        
        if let index = products.firstIndex(where: { $0.id == updateID }) {
            
            print("Enter New Product Name:")
            products[index].name = getStringInput()

            print("Enter New Price:")
            products[index].price = getDoubleInput()

            print("Enter New Quantity:")
            products[index].quantity = getIntInput()

            print("Product Updated Successfully!")

        } else {
            print("Product Not Found!")
        }


    case 5 : print("Delete Product")
        print("Enter Product ID to Delete:")
            let deleteID = getIntInput()

            if let index = products.firstIndex(where: { $0.id == deleteID }) {

                products.remove(at: index)

                print("Product Deleted Successfully!")

            } else {
                print("Product Not Found!")
            }
    case 6 : print("Manage Sales")
        print("--------- AVAILABLE PRODUCTS ---------")

            if products.isEmpty {
                print("No products available!")

            } else {

                for product in products {
                    print("""
                    ID: \(product.id)
                    Name: \(product.name)
                    Price: ₹\(product.price)
                    Available Quantity: \(product.quantity)
                    ----------------------------
                    """)
                }

                print("Enter Product ID to Purchase:")
                let saleID = getIntInput()

                if let index = products.firstIndex(where: { $0.id == saleID }) {

                    print("Enter Quantity to Purchase:")
                    let saleQuantity = getIntInput()

                    if saleQuantity > 0 && saleQuantity <= products[index].quantity {

                        let total = products[index].price * Double(saleQuantity)

                        products[index].quantity -= saleQuantity

                        print("--------- SALES RECEIPT ---------")
                        print("Product: \(products[index].name)")
                        print("Quantity Purchased: \(saleQuantity)")
                        print("Total Amount: ₹\(total)")
                        print("Remaining Stock: \(products[index].quantity)")
                        print("Thank you for shopping!")

                    } else {
                        print("Invalid Quantity or Insufficient Stock!")
                    }

                } else {
                    print("Product Not Found!")
                }
            }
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
