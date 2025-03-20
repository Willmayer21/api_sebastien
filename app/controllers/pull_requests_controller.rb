class PullRequestsController < ApplicationController
  def github
    pull_requests = Queries::GitHubPullRequestsQuery.fetch("rails", "rails", 10)
    render json: pull_requests
  rescue => e
    render json: {error: e.message }, status: :unprocessable_entity
  end

  def gitlab
    merge_requests = Queries::GitLabMergeRequestsQuery.fetch("gitlab-org/gitlab", 10)
    render json: merge_requests
  rescue => e
    render json: {error: e.message }, status: :unprocessable_entity
  end


end
