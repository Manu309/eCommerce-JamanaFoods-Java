import { Component, OnInit } from '@angular/core';
import { CartService } from '../../services/cart.service';
import { CartItem } from '../../models/index';
import { Router } from '@angular/router';

@Component({
  selector: 'app-cart',
  template: `
    <div class="cart-container">
      <h1>Shopping Cart</h1>
      <div *ngIf="cartItems.length === 0" class="empty-cart">
        <p>Your cart is empty</p>
        <a routerLink="/products" class="btn">Continue Shopping</a>
      </div>
      <div *ngIf="cartItems.length > 0" class="cart-content">
        <table class="cart-table">
          <tr>
            <th>Product ID</th>
            <th>Quantity</th>
            <th>Price</th>
            <th>Total</th>
            <th>Action</th>
          </tr>
          <tr *ngFor="let item of cartItems">
            <td>{{ item.productId }}</td>
            <td><input [(ngModel)]="item.quantity" type="number" min="1" (change)="updateQuantity(item)"></td>
            <td>\${{ item.price }}</td>
            <td>\${{ item.price * item.quantity }}</td>
            <td><button (click)="removeFromCart(item.productId)" class="btn btn-danger">Remove</button></td>
          </tr>
        </table>
        <div class="cart-summary">
          <h3>Total: \${{ getTotal() }}</h3>
          <button (click)="checkout()" class="btn">Proceed to Checkout</button>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .cart-container { max-width: 900px; margin: 40px auto; padding: 20px; }
    .empty-cart { text-align: center; padding: 40px; }
    .cart-table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
    .cart-table th, .cart-table td { border: 1px solid #ddd; padding: 10px; text-align: left; }
    .btn { background-color: #d4a574; color: white; padding: 8px 15px; border: none; border-radius: 4px; cursor: pointer; }
    .btn-danger { background-color: #e74c3c; }
    .cart-summary { text-align: right; padding: 20px; border-top: 1px solid #ddd; }
  `]
})
export class CartComponent implements OnInit {
  cartItems: CartItem[] = [];

  constructor(private cartService: CartService, private router: Router) { }

  ngOnInit(): void {
    this.cartService.cartItems$.subscribe(
      (items: CartItem[]) => this.cartItems = items
    );
  }

  updateQuantity(item: CartItem): void {
    this.cartService.updateQuantity(item.productId, item.quantity);
  }

  removeFromCart(productId: number): void {
    this.cartService.removeFromCart(productId);
  }

  getTotal(): number {
    return this.cartService.getCartTotal();
  }

  checkout(): void {
    this.router.navigate(['/checkout']);
  }
}
