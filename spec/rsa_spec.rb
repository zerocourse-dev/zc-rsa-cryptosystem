# frozen_string_literal: true

require "spec_helper"

RSpec.describe RSA do
  subject(:rsa) { described_class.new }

  describe "#generate_keypair" do
    it "returns a hash with :public and :private keys" do
      keys = rsa.generate_keypair(16)
      expect(keys).to have_key(:public)
      expect(keys).to have_key(:private)
    end

    it "returns keys as [exponent, modulus] arrays" do
      keys = rsa.generate_keypair(16)
      expect(keys[:public].size).to eq(2)
      expect(keys[:private].size).to eq(2)
    end

    it "generates keys with the same modulus n" do
      keys = rsa.generate_keypair(16)
      expect(keys[:public][1]).to eq(keys[:private][1])
    end
  end

  describe "encrypt and decrypt (round-trip)" do
    let(:keys) { rsa.generate_keypair(16) }
    let(:public_key) { keys[:public] }
    let(:private_key) { keys[:private] }

    it "decrypts to the original message" do
      message = 42
      ciphertext = rsa.encrypt(message, public_key)
      expect(rsa.decrypt(ciphertext, private_key)).to eq(message)
    end

    it "works with message = 0" do
      ciphertext = rsa.encrypt(0, public_key)
      expect(rsa.decrypt(ciphertext, private_key)).to eq(0)
    end

    it "works with message = 1" do
      ciphertext = rsa.encrypt(1, public_key)
      expect(rsa.decrypt(ciphertext, private_key)).to eq(1)
    end
  end

  describe "#encrypt" do
    it "raises when message >= n" do
      keys = rsa.generate_keypair(8)
      n = keys[:public][1]
      expect { rsa.encrypt(n, keys[:public]) }.to raise_error(ArgumentError)
    end

    it "raises when message is negative" do
      keys = rsa.generate_keypair(16)
      expect { rsa.encrypt(-1, keys[:public]) }.to raise_error(ArgumentError)
    end
  end

  describe "sign and verify" do
    let(:keys) { rsa.generate_keypair(16) }
    let(:public_key) { keys[:public] }
    let(:private_key) { keys[:private] }

    it "verifies a valid signature" do
      message = 42
      signature = rsa.sign(message, private_key)
      expect(rsa.verify(message, signature, public_key)).to be true
    end

    it "rejects an invalid signature" do
      message = 42
      signature = rsa.sign(message, private_key)
      expect(rsa.verify(43, signature, public_key)).to be false
    end

    it "rejects a tampered signature" do
      message = 42
      signature = rsa.sign(message, private_key)
      expect(rsa.verify(message, signature + 1, public_key)).to be false
    end
  end
end
