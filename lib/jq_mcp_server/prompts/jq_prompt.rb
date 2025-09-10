require "mcp"

module JqMcpServer
  module Prompts
    class JqPrompt < MCP::Prompt
      name "jq_prompt"
      description "Generate jq queries for JSON data manipulation"
      arguments(
        json_structure: {
          type: "string",
          description: "Sample JSON structure or schema"
        },
        goal: {
          type: "string", 
          description: "What you want to extract or transform from the JSON"
        }
      )

      class << self
        def call(json_structure:, goal:)
          prompt_text = <<~PROMPT
            You are a jq expert. Given the following JSON structure and goal, provide an efficient jq query.

            JSON Structure:
            #{json_structure}

            Goal:
            #{goal}

            Please provide:
            1. A jq query that accomplishes the goal
            2. A brief explanation of how it works
            3. Any edge cases or considerations

            Format your response as:
            Query: [jq query here]
            Explanation: [explanation here]
            Notes: [any additional considerations]
          PROMPT

          MCP::Prompt::Response.new(prompt_text)
        end
      end
    end
  end
end