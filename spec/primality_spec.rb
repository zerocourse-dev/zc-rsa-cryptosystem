# frozen_string_literal: true

require "spec_helper"

RSpec.describe Primality do
  subject(:tester) { described_class.new }

  describe "#prime?" do
    it("returns true for 2") { expect(tester.prime?(2)).to be true }
    it("returns true for 7") { expect(tester.prime?(7)).to be true }
    it("returns false for 1") { expect(tester.prime?(1)).to be false }
    it("returns false for 15") { expect(tester.prime?(15)).to be false }
    it("returns false for negative") { expect(tester.prime?(-5)).to be false }
    it("returns true for 997") { expect(tester.prime?(997)).to be true }
    it("returns false for 0") { expect(tester.prime?(0)).to be false }
  end

  describe "#miller_rabin" do
    it "identifies 997 as prime" do
      expect(tester.miller_rabin(997)).to be true
    end

    it "identifies 561 as composite (Carmichael number)" do
      expect(tester.miller_rabin(561, 20)).to be false
    end

    it "identifies small primes" do
      [5, 7, 11, 13, 17, 19, 23].each do |p|
        expect(tester.miller_rabin(p)).to be(true), "Expected #{p} to be prime"
      end
    end

    it "identifies small composites" do
      [4, 6, 8, 9, 10, 12, 14, 15].each do |c|
        expect(tester.miller_rabin(c)).to be(false), "Expected #{c} to be composite"
      end
    end
  end

  describe "#generate_prime" do
    it "generates a prime number" do
      prime = tester.generate_prime(16)
      expect(tester.prime?(prime)).to be true
    end

    it "generates a number of approximately the right size" do
      prime = tester.generate_prime(8)
      expect(prime).to be > 2**6
      expect(prime).to be < 2**9
    end

    it "generates different primes on successive calls" do
      primes = Array.new(5) { tester.generate_prime(16) }
      expect(primes.uniq.size).to be > 1
    end
  end
end
