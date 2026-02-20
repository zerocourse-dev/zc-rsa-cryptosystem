# frozen_string_literal: true

# Primality Testing — deterministic and probabilistic (Miller-Rabin).

class Primality
  def prime?(n)
    raise NotImplementedError, "Implement prime?"
  end

  def miller_rabin(n, k = 10)
    raise NotImplementedError, "Implement miller_rabin"
  end

  def generate_prime(bits = 16)
    raise NotImplementedError, "Implement generate_prime"
  end
end
