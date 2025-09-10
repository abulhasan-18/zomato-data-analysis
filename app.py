from flask import Flask, app, render_template, request, jsonify
import mysql.connector
import random

app = Flask(__name__)

def create_connection():
    db_config = {
        'host': 'localhost',  # Change to your MySQL host
        'user': 'root',  # Replace with your MySQL username
        'password': 'root',  # Replace with your MySQL password
        'database': 'zomato_db'  # Replace with your database name
    }
    return mysql.connector.connect(**db_config)


@app.route('/')
def index():
    return render_template('index.html');

@app.route('/place_order', methods=['POST'])
def place_order():
    cursor = None
    connection = None
    try:
        order_date = request.get_json()

        cart = order_date['cart']
        address = order_date['address']

        if not cart or not address:
            return {'error': 'Cart and address are required'}, 400

        connection = create_connection()
        cursor = connection.cursor()

        for item in cart:
            item_name = item['name']
            quantity = item['quantity']

            cursor.execute("SELECT item_id FROM items WHERE item_name = %s", (item_name,))
            result = cursor.fetchone()

            if not result:
                return {'error': f'Item {item_name} not found'}, 404

            item_id = result[0]
            user_id = random.randint(1, 5)

            sql = """
            INSERT INTO orders (user_id, item_id, quantity, delivery_address) 
            VALUES (%s, %s, %s, %s)
            """
            cursor.execute(sql, (user_id, item_id, quantity, address))

        connection.commit()
        return {'message': 'Order placed successfully'}, 200

    except mysql.connector.Error as err:
        print(f"Error: {err}")
        return {'error': 'Failed to place order'}, 500
    finally:
        if cursor:
            cursor.close()
        if connection:
            connection.close()

@app.route('/orders', methods=['GET'])
def get_orders():
    cursor = None
    connection = None
    try:
        connection = create_connection()
        cursor = connection.cursor()
        cursor.execute("SELECT * FROM orders")
        orders = cursor.fetchall()

        return jsonify({"orders": orders}), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 500
    finally:
        if cursor:
            cursor.close()
        if connection:
            connection.close()

if __name__ == '__main__':
    app.run(debug=True)
