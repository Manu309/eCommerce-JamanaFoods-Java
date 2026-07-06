import { Component } from '@angular/core';
import { AuthService } from '../../services/auth.service';
import { Router } from '@angular/router';

@Component({
  selector: 'app-login',
  template: `
    <div class="auth-container">
      <h1>Login</h1>
      <form (ngSubmit)="login()">
        <input [(ngModel)]="credentials.username" name="username" placeholder="Username" required>
        <input [(ngModel)]="credentials.password" name="password" type="password" placeholder="Password" required>
        <button type="submit" class="btn">Login</button>
      </form>
      <p>Don't have an account? <a routerLink="/register">Register</a></p>
    </div>
  `,
  styles: [`
    .auth-container { max-width: 400px; margin: 60px auto; padding: 30px; border: 1px solid #ddd; border-radius: 8px; }
    form { margin-top: 20px; }
    input { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
    .btn { width: 100%; background-color: #d4a574; color: white; padding: 10px; cursor: pointer; border: none; border-radius: 4px; }
    p { text-align: center; margin-top: 15px; }
    a { color: #d4a574; text-decoration: none; }
  `]
})
export class LoginComponent {
  credentials = { username: '', password: '' };

  constructor(private authService: AuthService, private router: Router) { }

  login(): void {
    this.authService.login(this.credentials).subscribe(
      (response) => {
        alert('Login successful!');
        this.router.navigate(['/']);
      },
      (error) => {
        alert('Login failed. Please check your credentials.');
      }
    );
  }
}
