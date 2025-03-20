require "graphql/client"
require "graphql/client/http"
require_relative "../../module/graphql_client"


module Queries
  class GitHubPullRequestsQuery
    include GitHubGraphQLClient

    PullRequestsQuery = Client.parse <<~GRAPHQL
      query($owner: String!, $repo: String!, $first: Int) {
        repository(owner: $owner, name: $repo){
          pullRequests(first: $first, states: OPEN) {
            edges {
              node {
                title
                number
                url
                author {
                  login
                }
                createdAt
                mergedAt
                state
            }
          }
        }
      }
    }
  GRAPHQL

    def self.fetch(owner, repo, first)
      response = Client.query(
        PullRequestsQuery,
        variables: { owner: owner, repo: repo, first: first}
      )

      if response.errors.any?
        raise "GraphQL Error: #{response.errors[:data].join(', ')}"
      end



      response.data.repository.pull_requests.edges.map do |pr|
        {
          number: pr.node.number,
          title: pr.node.title,
          url: pr.node.url,
          author: pr.node.author.login
        }
      end


    end
  end
end
