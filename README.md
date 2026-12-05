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
git clone [<repository link>](https://github.com/pvijai/Shopping-Cart)
cd shoppingCart
bundle install
bin/rails db:setup      # creates the database, loads the schema and runs the seeds
bin/rails server
```

Open http://localhost:3000.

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

`<add screenshots: catalog, product page with reviews, cart, checkout, order history, admin product page>`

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

