# Shoe Online Store (Ruby on Rails)

CSEN 278, Fall 2026, Assignment 6 (Option A: Extend the Online Store App)

- **GitHub:** `https://github.com/pvijai/Shopping-Cart`
- **Live demo (AWS):** `(http://54.221.2.56:3000/)`

## Description

An online shoe store built with Ruby on Rails. Shoppers can browse and search a
catalog of shoes, add items to a cart, create an account, check out with a
demo payment form, and review their order history. Customers can also rate and
review products. Admins manage the product catalog and can view every order.

The app extends the online store built in class (Product, Cart, Cartprod,
Order, admin user) with user accounts, order history tied to users, product
reviews, search, image uploads and a demo payment step.

## Main features

**Shopping**
- Catalog home page with product tiles and search by name or description
- Product detail page with an "Add to Cart" button, images and reviews
- Shopping cart: change quantities, remove items, see the running total
- Checkout form with a demo payment step (see Known limitations)

**Accounts and authorization**
- Sign up, log in and log out, with the session kept between pages
- Orders belong to the user who placed them
- A user can only view their own orders; admins can view all orders
- A user can only edit or delete their own reviews
- Only admins can create, edit or delete products

**Product reviews**
- Logged-in users can leave a rating (1 to 5) and a comment, one per product
- Product page lists all reviews and shows the average rating

**Admin**
- "Manage Products" page to create, edit and delete products (including image upload)
- A product that appears in a cart or an order cannot be deleted

## Models and associations

```
User     has_many :orders
         has_many :reviews
Product  has_many :cartprods
         has_many :reviews
         has_one_attached :image
Cart     has_many :cartprods
Cartprod belongs_to :cart
         belongs_to :product
         belongs_to :order (optional, set at checkout)
Order    belongs_to :user
         has_many :cartprods
Review   belongs_to :user
         belongs_to :product
```

`Cartprod` is the join table between carts (and orders) and products. It holds
the quantity of each product. At checkout the cart's lines are attached to the
new order.

| Model | Main fields |
|---|---|
| User | name, email, password_digest, admin (boolean) |
| Product | name, description, price, image (Active Storage) |
| Cart | (one per browser session) |
| Cartprod | cart_id, product_id, order_id, quantity |
| Order | user_id, name, email, address, card_last4 |
| Review | user_id, product_id, rating, comment |

### Validations
- Product: name present, price is a number of 0 or more, image must be JPEG/PNG/GIF/WebP and under 5 MB
- User: name present, email present and unique, password required (`has_secure_password`)
- Review: rating between 1 and 5, comment present, one review per user per product
- Cartprod: quantity is a whole number above 0
- Order: name, email and address present; card number (Luhn check), expiry and CVV validated at checkout

## How to run the application

Requirements: Ruby 3.2 or newer, Bundler, SQLite 3.

```bash
git clone (https://github.com/pvijai/Shopping-Cart)
cd shoppingCart
bundle install
bin/rails db:setup      # creates the database, loads the schema and runs the seeds
bin/rails server
```

Open http://54.221.2.56:3000/

To reset the data at any time: `bin/rails db:reset`

## Sample logins

All seeded accounts use the password `password`.

| Role | Email |
|---|---|
| Admin | admin@example.com |
| Customer | sam@example.com |
| Customer | priya@example.com |

The seeds create 10 shoes (with images), 6 reviews and 3 orders so there is
data to look at right away. Sam and Priya each have order history.

**Demo checkout:** log in, add shoes to the cart, click Checkout, and use the
test card `4242 4242 4242 4242` with any future expiry (for example `12/30`) and
any 3-digit CVV. Other numbers that pass the check: `4111 1111 1111 1111` and
`5555 5555 5555 4444`.

## Screenshots

SHOPPING PAGE BEFORE LOGIN:


<img width="2048" height="1280" alt="unknown" src="https://github.com/user-attachments/assets/38c0a5f6-4a1a-4fc7-8961-72e83759b133" />


SYSTEM ASKS THE USER TO LOGIN AND DOESNT ALLOW TO PROCEED CHECKOUT
<img width="2048" height="861" alt="unknown" src="https://github.com/user-attachments/assets/35ff5404-848a-49b9-8edb-26f824ebe175" />
<img width="2048" height="643" alt="unknown" src="https://github.com/user-attachments/assets/83afecbe-1513-4293-9d2e-1f6747a717d6" />


LOGIN AS CUSTOMER:
<img width="2048" height="1280" alt="unknown" src="https://github.com/user-attachments/assets/acd17588-5aa0-4c52-9abb-b38e9c15ad71" />

ITEMS ARE ADDED TO CART:

<img width="2048" height="777" alt="unknown" src="https://github.com/user-attachments/assets/3d74c833-ccc8-4da6-a1a2-5e51b50058f2" />

VALIDATIONS ARE ADDED FOR FIELDS:

<img width="2048" height="1280" alt="unknown" src="https://github.com/user-attachments/assets/86d17f99-242e-41f4-8287-7b3685d55652" />

ORDER HAS BEEN PLACED:
<img width="2048" height="801" alt="unknown" src="https://github.com/user-attachments/assets/43eee6f1-89aa-4193-8f5d-4e72f9e0b841" />

ORDERS PAGE:
<img width="2048" height="583" alt="unknown" src="https://github.com/user-attachments/assets/a58a6d2a-1743-4822-b36a-4e8fcd3b8cb8" />

VIEW ORDER DETAILS:
<img width="2048" height="768" alt="unknown" src="https://github.com/user-attachments/assets/c5e53935-6f44-4d6a-ad0e-59f4221aae9c" />

LOGGED IN AS ANOTHER USER,CAN SEE ONLY RESPECTIVE USER ORDERS:
<img width="2048" height="417" alt="unknown" src="https://github.com/user-attachments/assets/ed3fc458-b241-490b-b510-26715d766d85" />

FILTER FUNCTIONALITY: SEARCH BY NAME OR DESCRIPTION

<img width="2048" height="896" alt="unknown" src="https://github.com/user-attachments/assets/086c3c06-e291-4d90-ba34-c10db3a890df" />


REVIEW FUNCTIONALITY:
When you click the shoe name in the tile, you will be redirected to each shoe details:
<img width="2048" height="1280" alt="unknown" src="https://github.com/user-attachments/assets/7985f53a-8724-49b8-a646-a00acccced83" />


can edit their own review:
<img width="2048" height="1082" alt="unknown" src="https://github.com/user-attachments/assets/b0be81a2-38ff-43a5-b5d0-6d76de3a27ba" />

CANNOT EDIT OTHER REVIEWS:

<img width="2048" height="1219" alt="unknown" src="https://github.com/user-attachments/assets/0210062b-6b5f-49c8-baef-b320939ccdcf" />

LOGGED IN AS ADMIN. ADMIN CAN VIEW ALL ORDERS:

<img width="2048" height="566" alt="unknown" src="https://github.com/user-attachments/assets/b0f389c6-8015-4ee7-ad01-bfd4bacaf987" />

ADMIN HAS THE CAPABILITY TO ADD PRODUCTS,EDIT PRODUCTS AND DELETE IT:
<img width="2048" height="1280" alt="unknown" src="https://github.com/user-attachments/assets/6db2f910-61a9-4a8e-9ec1-24029c01befa" />


1 USER CAN WRITE REVIEW ONLY ONCE PER PRODUCT:

<img width="2048" height="1280" alt="unknown" src="https://github.com/user-attachments/assets/e26d1279-9d5a-4190-aaeb-bd660d0a0c8a" />


## Known limitations

- **Payment is a demo.** The card form validates the format only. Nothing is charged, and only the last 4 digits are stored. The full number, expiry and CVV are never saved.
- Order totals use the product's current price, so editing a price later changes the totals shown on old orders.
- A product that has been ordered (or is in a cart) cannot be deleted. Archiving products is not implemented.
- Search covers product name and description only. There are no categories.
- Admin accounts are created through the seeds or the Rails console, not through the sign-up form.
- No password reset, email confirmation or order status tracking.
- Uploaded images and the SQLite database are stored on the server's disk, so a redeploy that replaces the server resets them. Running `bin/rails db:seed` restores the sample data and images.

## Deployment (AWS)

EC2 INSTANCE has been used
<img width="1161" height="506" alt="Pasted Graphic" src="https://github.com/user-attachments/assets/2bd3e6f1-81cd-4ef8-978a-fcd184583f76" />

