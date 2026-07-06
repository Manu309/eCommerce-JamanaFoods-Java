import { Component, OnInit } from '@angular/core';
import { ActivatedRoute, Router } from '@angular/router';
import { ProductService } from '../../services/product.service';
import { CartService } from '../../services/cart.service';
import { Product } from '../../models/index';

@Component({
  selector: 'app-product-detail',
  template: `
    <div *ngIf="product" class="product-detail">
      <h1>{{ product.name }}</h1>
      <img [src]="product.imageUrl || 'assets/placeholder.png'" [alt]="product.name">
      <p class="price">\${{ product.price }}</p>
      <p>{{ product.description }}</p>
      <input [(ngModel)]="quantity" type="number" min="1" placeholder="Quantity">
      <button (click)="addToCart()" class="btn">Add to Cart</button>
      <button [routerLink]="['/products']" class="btn btn-secondary">Back to Products</button>
    </div>
  `,
  styles: [`
    .product-detail { max-width: 600px; margin: 40px auto; padding: 20px; }
    img { width: 100%; max-width: 400px; }
    .price { font-size: 24px; color: #d4a574; font-weight: bold; }
    input { width: 100%; padding: 8px; margin: 10px 0; }
    .btn { background-color: #d4a574; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; margin-right: 10px; }
    .btn-secondary { background-color: #999; }
  `]
})
export class ProductDetailComponent implements OnInit {
  product: Product | null = null;
  quantity = 1;

  constructor(private route: ActivatedRoute, private productService: ProductService, private cartService: CartService) { }

  ngOnInit(): void {
    const id = Number(this.route.snapshot.paramMap.get('id'));
    this.productService.getProductById(id).subscribe(
      (data: Product) => this.product = data
    );
  }

  addToCart(): void {
    if (this.product) {
      this.cartService.addToCart({
        productId: this.product.id,
        quantity: this.quantity,
        price: this.product.price
      });
      alert('Added to cart!');
    }
  }
}
