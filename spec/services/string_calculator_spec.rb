# frozen_string_literal: true

require "rails_helper"

RSpec.describe StringCalculator do
  subject(:calculator) { described_class.new }

  describe "#add" do
    # ─── Step 1: Empty string ────────────────────────────────────────────────
    context "when given an empty string" do
      it "returns 0" do
        expect(calculator.add("")).to eq(0)
      end
    end

    # ─── Step 2: Single number ───────────────────────────────────────────────
    context "when given a single number" do
      it "returns the number itself" do
        expect(calculator.add("1")).to eq(1)
      end

      it "works for any single number" do
        expect(calculator.add("42")).to eq(42)
      end
    end

    # ─── Step 3: Two numbers ─────────────────────────────────────────────────
    context "when given two comma-separated numbers" do
      it "returns their sum" do
        expect(calculator.add("1,5")).to eq(6)
      end

      it "works for any two numbers" do
        expect(calculator.add("10,20")).to eq(30)
      end
    end

    # ─── Step 4: Arbitrary amount of numbers ─────────────────────────────────
    context "when given any amount of numbers" do
      it "returns the sum of three numbers" do
        expect(calculator.add("1,2,3")).to eq(6)
      end

      it "returns the sum of many numbers" do
        expect(calculator.add("1,2,3,4,5,6,7,8,9,10")).to eq(55)
      end
    end

    # ─── Step 5: Newline as delimiter ─────────────────────────────────────────
    context "when numbers are separated by newlines" do
      it "handles newline between numbers" do
        expect(calculator.add("1\n2,3")).to eq(6)
      end

      it "handles only newlines as separators" do
        expect(calculator.add("1\n2\n3")).to eq(6)
      end
    end

    # ─── Step 6: Custom delimiter ────────────────────────────────────────────
    context "when a custom delimiter is specified" do
      it "uses a semicolon delimiter" do
        expect(calculator.add("//;\n1;2")).to eq(3)
      end

      it "uses a pipe delimiter" do
        expect(calculator.add("//|\n4|5|6")).to eq(15)
      end

      it "uses a dot delimiter" do
        expect(calculator.add("//.\n1.2.3")).to eq(6)
      end
    end

    # ─── Step 7: Negative numbers ────────────────────────────────────────────
    context "when negative numbers are present" do
      it "raises an exception for a single negative number" do
        expect { calculator.add("-1") }
          .to raise_error(ArgumentError, "negative numbers not allowed -1")
      end

      it "raises an exception listing all negative numbers" do
        expect { calculator.add("1,-2,3,-4") }
          .to raise_error(ArgumentError, "negative numbers not allowed -2,-4")
      end

      it "includes negatives from custom-delimited strings" do
        expect { calculator.add("//;\n1;-2;-3") }
          .to raise_error(ArgumentError, "negative numbers not allowed -2,-3")
      end
    end
  end
end
