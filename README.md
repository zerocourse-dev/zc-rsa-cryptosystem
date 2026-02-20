# RSA Encryption System

A ZeroCourse capstone project for Course 1.1: Discrete Mathematics (Week 9).

## What You'll Build

Implement a complete RSA encryption system across three classes:

- **NumberTheory** — mod_exp, gcd, extended_gcd, mod_inverse, euler_totient
- **Primality** — prime?, miller_rabin, generate_prime
- **RSA** — generate_keypair, encrypt, decrypt, sign, verify

## Getting Started

1. Install dependencies: `bundle install`
2. Run the tests: `bundle exec rspec`
3. Implement in order: NumberTheory → Primality → RSA
4. Run tests to check progress.

## How RSA Works

1. Pick two large primes p, q. Compute n = p*q and phi = (p-1)(q-1).
2. Choose e coprime to phi (usually 65537). Compute d = e^(-1) mod phi.
3. Public key = (e, n), Private key = (d, n).
4. Encrypt: ciphertext = message^e mod n
5. Decrypt: message = ciphertext^d mod n
