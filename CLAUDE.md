# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Ruby gem that provides a Model Context Protocol (MCP) server for querying JSON data stored in AWS S3 using jq. The server supports both MCP and OpenAI custom GPT integrations, providing jq-based querying, schema generation, and data synchronization capabilities.

## Development Commands

### Testing and Linting
- `rake spec` - Run the test suite
- `rake standard` - Run StandardRB linter
- `rake` - Run both tests and linter (default task)

### Development Setup
- `bin/setup` - Install dependencies and set up the development environment
- `bin/console` - Start an interactive console for experimentation
- `bundle exec rake install` - Install the gem locally for testing

### Running the Server
- `exe/jq_mcp_server` - Start the MCP HTTP server on localhost:9292
- The executable in `exe/jq_mcp_server` simply requires the main library file

## Architecture

### Core Structure
- **Main module**: `JqMcpServer` in `lib/jq_mcp_server.rb` - Initializes and starts the HTTP server
- **HTTP Server**: `lib/jq_mcp_server/http_server.rb` - Rack-based HTTP transport using Puma, with MCP-specific logging
- **MCP Components**: 
  - **Tools**: `lib/jq_mcp_server/tools/` - MCP tools (currently has example_tool.rb)
  - **Prompts**: `lib/jq_mcp_server/prompts/` - MCP prompts (currently has example_prompt.rb)  
  - **Resources**: `lib/jq_mcp_server/resources/` - MCP resources (currently has example_resource.rb)

### Server Configuration
The server is configured in the main module with:
- Host: localhost, Port: 9292
- Extensible arrays for tools, prompts, and resources
- Uses Streamable HTTP transport from the MCP gem

### Dependencies
- **mcp** (~> 0.2.0) - Model Context Protocol implementation
- **puma** (~> 6.0) - Web server
- **standard** (~> 1.3) - Ruby linter
- **rspec** (~> 3.0) - Testing framework

## Testing
- Tests use RSpec with documentation format
- Test files in `spec/` directory
- Configuration in `.rspec` sets format, color, and requires spec_helper

## Code Standards
- Uses StandardRB for code formatting and linting
- Ruby version requirement: >= 3.1.0
- Frozen string literals enabled