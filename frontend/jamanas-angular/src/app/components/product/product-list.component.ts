import { Component, OnInit } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { ProductService } from '../../services/product.service';
import { Product } from '../../models/index';

@Component({
  selector: 'app-product-list',
  template: `
    <div class="products-container">
      <h1>{{ pageTitle }}</h1>
      <div class="filter-bar">
        <button (click)="filterByCategory('')" [class.active]="selectedCategory === ''">All</button>
        <button (click)="filterByCategory('Sweets')" [class.active]="selectedCategory === 'Sweets'">Sweets</button>
        <button (click)="filterByCategory('Snacks')" [class.active]="selectedCategory === 'Snacks'">Snacks</button>
      </div>
      <div class="products-grid">
        <div *ngFor="let product of filteredProducts" class="product-card">
          <img [src]="product.imageUrl || 'assets/placeholder.png'" [alt]="product.name">
          <h3>{{ product.name }}</h3>
          <p class="category">{{ product.category }}</p>
          <p class="price">\${{ product.price }}</p>
          <button [routerLink]="['/products', product.id]" class="btn">View Details</button>
        </div>
      </div>
      <p *ngIf="filteredProducts.length === 0" class="no-products">No products found in this category.</p>
    </div>
  `,
  styles: [`
    .products-container { max-width: 1200px; margin: 0 auto; padding: 20px; }
    .filter-bar { margin: 20px 0; display: flex; gap: 10px; }
    .filter-bar button { padding: 10px 20px; border: 1px solid #d4a574; background: white; cursor: pointer; border-radius: 4px; }
    .filter-bar button.active { background: #d4a574; color: white; }
    .products-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 20px; margin-top: 20px; }
    .product-card { border: 1px solid #ddd; padding: 15px; border-radius: 8px; text-align: center; }
    .product-card img { width: 100%; height: 150px; object-fit: cover; border-radius: 4px; }
    .category { color: #666; font-size: 0.9em; font-style: italic; }
    .price { color: #d4a574; font-weight: bold; font-size: 1.2em; margin: 10px 0; }
    .btn { background-color: #d4a574; color: white; padding: 8px 15px; border: none; border-radius: 4px; cursor: pointer; width: 100%; }
    .no-products { text-align: center; color: #666; margin-top: 40px; font-size: 1.1em; }
  `]
})
export class ProductListComponent implements OnInit {
  products: Product[] = [];
  filteredProducts: Product[] = [];
  selectedCategory: string = '';
  pageTitle: string = 'Shop Products';

  constructor(
    private productService: ProductService,
    private route: ActivatedRoute
  ) { }

  ngOnInit(): void {
    // Listen to query params for category filter
    this.route.queryParams.subscribe(params => {
      this.selectedCategory = params['category'] || '';
      this.loadProducts();
    });
  }

  loadProducts(): void {
    this.productService.getAllProducts().subscribe(
      (data: Product[]) => {
        this.products = data;
        this.filterByCategory(this.selectedCategory);
      }
    );
  }

  filterByCategory(category: string): void {
    this.selectedCategory = category;
    
    if (category === '') {
      this.filteredProducts = this.products;
      this.pageTitle = 'All Products';
    } else {
      this.filteredProducts = this.products.filter(p => p.category === category);
      this.pageTitle = `${category}`;
    }
  }
}
