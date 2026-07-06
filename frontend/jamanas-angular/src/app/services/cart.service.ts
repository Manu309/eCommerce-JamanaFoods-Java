import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';
import { CartItem } from '../models/index';

@Injectable({
  providedIn: 'root'
})
export class CartService {

  private cartItems = new BehaviorSubject<CartItem[]>(this.getCartFromStorage());
  public cartItems$ = this.cartItems.asObservable();

  constructor() { }

  addToCart(item: CartItem): void {
    const currentCart = this.cartItems.value;
    const existingItem = currentCart.find(i => i.productId === item.productId);

    if (existingItem) {
      existingItem.quantity += item.quantity;
    } else {
      currentCart.push(item);
    }

    this.cartItems.next(currentCart);
    this.saveCartToStorage(currentCart);
  }

  removeFromCart(productId: number): void {
    const currentCart = this.cartItems.value.filter(i => i.productId !== productId);
    this.cartItems.next(currentCart);
    this.saveCartToStorage(currentCart);
  }

  updateQuantity(productId: number, quantity: number): void {
    const currentCart = this.cartItems.value;
    const item = currentCart.find(i => i.productId === productId);

    if (item && quantity > 0) {
      item.quantity = quantity;
    } else if (quantity <= 0) {
      this.removeFromCart(productId);
      return;
    }

    this.cartItems.next(currentCart);
    this.saveCartToStorage(currentCart);
  }

  getCart(): CartItem[] {
    return this.cartItems.value;
  }

  getCartTotal(): number {
    return this.cartItems.value.reduce((total, item) => total + (item.price * item.quantity), 0);
  }

  clearCart(): void {
    this.cartItems.next([]);
    localStorage.removeItem('cart');
  }

  private getCartFromStorage(): CartItem[] {
    const cart = localStorage.getItem('cart');
    return cart ? JSON.parse(cart) : [];
  }

  private saveCartToStorage(cart: CartItem[]): void {
    localStorage.setItem('cart', JSON.stringify(cart));
  }

}
