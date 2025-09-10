# frozen_string_literal: true

require_relative "jq_mcp_server/version"
require_relative "jq_mcp_server/http_server"
require_relative "jq_mcp_server/tools/example_tool"
require_relative "jq_mcp_server/tools/query_s3_tool"
require_relative "jq_mcp_server/prompts/jq_prompt"
require_relative "jq_mcp_server/resources/s3_resource"

module JqMcpServer
  class Error < StandardError; end

  http_server = JqMcpServer::HTTPServer.new(
    host: "localhost",
    port: 9292,
    tools: [
      JqMcpServer::Tools::QueryS3Tool,
      JqMcpServer::Tools::ExampleTool
    ],
    prompts: [
      JqMcpServer::Prompts::JqPrompt
    ],
    resources: [
      JqMcpServer::Resources::S3Resource
    ]
  )

  http_server.start
end
