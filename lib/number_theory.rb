# frozen_string_literal: true

# Number Theory helpers for RSA.
#
# If you completed the Modular Arithmetic project, reuse those implementations here.

class NumberTheory
  def mod_exp(base, exp, mod)
    raise NotImplementedError, "Implement mod_exp"
  end

  def gcd(a, b)
    raise NotImplementedError, "Implement gcd"
  end

  def extended_gcd(a, b)
    raise NotImplementedError, "Implement extended_gcd"
  end

  def mod_inverse(a, m)
    raise NotImplementedError, "Implement mod_inverse"
  end

  # Euler's totient for two prime factors: phi(p*q) = (p-1)(q-1)
  def euler_totient(p, q)
    raise NotImplementedError, "Implement euler_totient"
  end
end
