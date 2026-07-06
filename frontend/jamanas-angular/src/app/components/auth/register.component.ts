import { Component } from '@angular/core';
import { AuthService } from '../../services/auth.service';
import { Router } from '@angular/router';

@Component({
  selector: 'app-register',
  template: `
    <div class="auth-container">
      <h1>Register</h1>
      <form (ngSubmit)="register()">
        <input [(ngModel)]="user.username" name="username" placeholder="Username" required>
        <input [(ngModel)]="user.email" name="email" type="email" placeholder="Email" required>
        <input [(ngModel)]="user.firstName" name="firstName" placeholder="First Name" required>
        <input [(ngModel)]="user.lastName" name="lastName" placeholder="Last Name" required>
        <input [(ngModel)]="user.password" name="password" type="password" placeholder="Password" required>
        <input [(ngModel)]="user.phoneNumber" name="phone" placeholder="Phone Number" required>
        <button type="submit" class="btn">Register</button>
      </form>
      <p>Already have an account? <a routerLink="/login">Login</a></p>
    </div>
  `,
  styles: [`
    .auth-container { max-width: 400px; margin: 40px auto; padding: 30px; border: 1px solid #ddd; border-radius: 8px; }
    form { margin-top: 20px; }
    input { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
    .btn { width: 100%; background-color: #d4a574; color: white; padding: 10px; cursor: pointer; border: none; border-radius: 4px; }
    p { text-align: center; margin-top: 15px; }
    a { color: #d4a574; text-decoration: none; }
  `]
})
export class RegisterComponent {
  user = {
    username: '',
    email: '',
    firstName: '',
    lastName: '',
    password: '',
    phoneNumber: '',
    address: '',
    city: '',
    state: '',
    zipCode: '',
    country: ''
  };

  constructor(private authService: AuthService, private router: Router) { }

  register(): void {
    this.authService.register(this.user).subscribe(
      (response) => {
        alert('Registration successful! Please login.');
        this.router.navigate(['/login']);
      },
      (error) => {
        alert('Registration failed. Please try again.');
      }
    );
  }
}
