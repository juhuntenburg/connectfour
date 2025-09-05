# frozen_string_literal: true
require_relative "../lib/connectfour/cage"

describe Cage do

  subject(:cage) { described_class.new }

  describe "#initialize" do
    context "when initialized" do
      it "creates a 7x6 column major array" do
        expect(cage.grid.size).to eq(7)
        expect(cage.grid.first.size).to eq(6)
        expect(cage.grid.flatten.size).to eq(42)
        expect(cage.grid).to be_an(Array)
        expect(cage.grid.first).to be_an(Array)
      end
    end
  end

  describe "#is_free?" do
    context "when the selected column is empty" do
      subject(:free_cage) { described_class.new }
      it "returns true" do
        column = 6
        expect(free_cage.is_free?(column)).to be true
      end
    end

    context "when the selected column has some space" do
      subject(:half_cage) { described_class.new }
      it "returns true" do
        column = 2
        half_cage.grid[column] = Array.new(6, "R") << nil
        expect(half_cage.is_free?(column)).to be true
      end
    end

    context "when the selected column is full" do
      subject(:full_cage) { described_class.new }
      it "returns true" do
        column = 3
        full_cage.grid[column] = Array.new(7, "R")
        expect(full_cage.is_free?(column)).to be false
      end
    end
  end

  describe "#update_grid" do
    context ""
  end
end
