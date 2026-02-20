# frozen_string_literal: true

require "spec_helper"

RSpec.describe NumberTheory do
  subject(:nt) { described_class.new }

  describe "#mod_exp" do
    it "computes 2^10 mod 1000" do
      expect(nt.mod_exp(2, 10, 1000)).to eq(24)
    end

    it "handles exponent of 0" do
      expect(nt.mod_exp(5, 0, 3)).to eq(1)
    end

    it "handles large exponents efficiently" do
      expect(nt.mod_exp(2, 1000, 13)).to eq(3)
    end
  end

  describe "#gcd" do
    it "computes gcd(48, 18)" do
      expect(nt.gcd(48, 18)).to eq(6)
    end

    it "returns 1 for coprime numbers" do
      expect(nt.gcd(17, 13)).to eq(1)
    end
  end

  describe "#extended_gcd" do
    it "returns valid Bezout coefficients" do
      g, x, y = nt.extended_gcd(35, 15)
      expect(g).to eq(5)
      expect(35 * x + 15 * y).to eq(5)
    end
  end

  describe "#mod_inverse" do
    it "computes inverse of 3 mod 7" do
      inv = nt.mod_inverse(3, 7)
      expect((3 * inv) % 7).to eq(1)
    end

    it "raises when no inverse exists" do
      expect { nt.mod_inverse(6, 9) }.to raise_error(ArgumentError)
    end
  end

  describe "#euler_totient" do
    it "computes phi(p*q) for two primes" do
      expect(nt.euler_totient(3, 7)).to eq(12)
    end

    it "computes phi(5*11)" do
      expect(nt.euler_totient(5, 11)).to eq(40)
    end
  end
end
