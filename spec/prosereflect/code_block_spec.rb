# frozen_string_literal: true

require "spec_helper"

RSpec.describe Prosereflect::CodeBlock do
  describe "#text_content" do
    it "joins the text of child nodes after parsing a document" do
      document = Prosereflect::Parser.parse_document(
        "type" => "doc",
        "content" => [
          {
            "type" => "code_block",
            "content" => [
              { "type" => "text", "text" => "tel: +1 555" },
              { "type" => "text", "text" => "\nfax: +1 556" },
            ],
          },
        ],
      )

      code_block = document.content.first

      expect(code_block).to be_a(described_class)
      expect(code_block.text_content).to eq("tel: +1 555\nfax: +1 556")
    end

    it "joins the text of lines added with add_line" do
      code_block = described_class.new
      code_block.add_lines(["a = 1", "b = 2"])

      expect(code_block.text_content).to eq("a = 1b = 2")
    end

    it "returns String content as is" do
      code_block = described_class.new
      code_block.content = "puts 1"

      expect(code_block.text_content).to eq("puts 1")
    end

    it "returns an empty string without content" do
      expect(described_class.new.text_content).to eq("")
    end
  end
end
