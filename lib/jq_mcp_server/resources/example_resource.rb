module JqMcpServer
  module Resources
    class ExampleResource
      def self.call(_params = {})
        MCP::Resource.new(
          uri: "https://test_resource.invalid",
          name: "test-resource",
          title: "Test Resource",
          description: "Test resource that echoes back the uri as its content",
          mime_type: "text/plain"
        )
      end
    end
  end
end
