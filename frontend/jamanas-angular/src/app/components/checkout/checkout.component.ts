import { Component } from '@angular/core';
import { OrderService } from '../../services/order.service';
import { CartService } from '../../services/cart.service';
import { AuthService } from '../../services/auth.service';
import { Router } from '@angular/router';

@Component({
  selector: 'app-checkout',
  template: `
    <div class="checkout-container">
      <h1>Checkout</h1>
      <form (ngSubmit)="placeOrder()">
        <h3>Shipping Information</h3>
        <input [(ngModel)]="orderData.shippingAddress" name="address" placeholder="Address" required>
        <input [(ngModel)]="orderData.shippingCity" name="city" placeholder="City" required>
        <input [(ngModel)]="orderData.shippingState" name="state" placeholder="State" required>
        <input [(ngModel)]="orderData.shippingZip" name="zip" placeholder="Zip Code" required>

        <h3>Payment Method</h3>
        <select [(ngModel)]="orderData.paymentMethod" name="payment" required>
          <option value="">Select Payment Method</option>
          <option value="credit_card">Credit Card</option>
          <option value="debit_card">Debit Card</option>
          <option value="paypal">PayPal</option>
        </select>

        <div class="order-summary">
          <h3>Order Total: \${{ total }}</h3>
          <button type="submit" class="btn">Place Order</button>
        </div>
      </form>
    </div>
  `,
  styles: [`
    .checkout-container { max-width: 600px; margin: 40px auto; padding: 20px; }
    form { margin-top: 20px; }
    h3 { margin-top: 20px; }
    input, select { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 4px; }
    .btn { background-color: #d4a574; color: white; padding: 10px 20px; width: 100%; cursor: pointer; border: none; border-radius: 4px; }
    .order-summary { margin-top: 30px; padding-top: 20px; border-top: 1px solid #ddd; }
  `]
})
export class CheckoutComponent {
  total = 0;
  orderData = {
    shippingAddress: '',
    shippingCity: '',
    shippingState: '',
    shippingZip: '',
    paymentMethod: ''
  };

  constructor(private orderService: OrderService, private cartService: CartService, 
              private authService: AuthService, private router: Router) {
    this.total = this.cartService.getCartTotal();
  }

  placeOrder(): void {
    const user = this.authService.getCurrentUser();
    if (!user) {
      alert('Please login to place an order');
      this.router.navigate(['/login']);
      return;
    }

    const order = {
      id: 0,
      userId: user.id,
      totalAmount: this.total,
      status: 'PENDING',
      ...this.orderData,
      createdAt: new Date(),
      updatedAt: new Date(),
      isShipped: false,
      shippedDate: null
    };

    this.orderService.createOrder(order).subscribe(
      (response) => {
        alert('Order placed successfully!');
        this.cartService.clearCart();
        this.router.navigate(['/']);
      },
      (error) => {
        alert('Error placing order. Please try again.');
      }
    );
  }
}
