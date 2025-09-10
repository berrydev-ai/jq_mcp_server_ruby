require "mcp"

module JqMcpServer
  module Tools
    class ExampleTool < MCP::Tool
      description "A simple example tool that adds two numbers"
      input_schema(
        properties: {
          a: {type: "number"},
          b: {type: "number"}
        },
        required: ["a", "b"]
      )

      class << self
        def call(a:, b:)
          MCP::Tool::Response.new([{
            type: "text",
            text: "The sum of #{a} and #{b} is #{a + b}"
          }])
        end
      end
    end
  end
end
