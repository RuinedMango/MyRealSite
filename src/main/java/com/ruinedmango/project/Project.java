package com.ruinedmango.project;

/**
 * A single public repository shown on the portfolio.
 */
public record Project(
        String name,
        String description,
        String language,
        String url
) {
    public Project {
        description = description == null || description.isBlank()
                ? "No description yet."
                : description;
        language = language == null || language.isBlank()
                ? "Other"
                : language;
    }
}
