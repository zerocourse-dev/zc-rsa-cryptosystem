# frozen_string_literal: true

require_relative "number_theory"
require_relative "primality"

# RSA Encryption System
#
# Key generation:
#   1. Choose two large primes p and q
#   2. Compute n = p * q
#   3. Compute phi(n) = (p-1)(q-1)
#   4. Choose e coprime to phi(n) (usually 65537)
#   5. Compute d = e^(-1) mod phi(n)
#   6. Public key = (e, n), Private key = (d, n)

class RSA
  def initialize
    @number_theory = NumberTheory.new
    @primality = Primality.new
  end

  def generate_keypair(bits = 16)
    raise NotImplementedError, "Implement generate_keypair"
  end

  def encrypt(message, public_key)
    raise NotImplementedError, "Implement encrypt"
  end

  def decrypt(ciphertext, private_key)
    raise NotImplementedError, "Implement decrypt"
  end

  def sign(message, private_key)
    raise NotImplementedError, "Implement sign"
  end

  def verify(message, signature, public_key)
    raise NotImplementedError, "Implement verify"
  end
end
