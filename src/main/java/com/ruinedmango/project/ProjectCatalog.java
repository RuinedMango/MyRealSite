package com.ruinedmango.project;

import java.util.List;

/**
 * The small set of repositories that are worth showing on the portfolio.
 *
 * <p>This is deliberately curated. Most of the public repositories are
 * experiments, and listing all of them makes the good ones harder to find.</p>
 */
public final class ProjectCatalog {
    private static final String GITHUB = "https://github.com/RuinedMango";

    private static final List<Project> PROJECTS = List.of(
            new Project(
                    "dreampool",
                    "A Java game framework built around PS1-style limits, and my test bed for Java performance and game-engine viability.",
                    "Java",
                    GITHUB + "/dreampool"
            ),
            new Project(
                    "Comicunity",
                    "A desktop comic reader for CBZ files, written in Java.",
                    "Java",
                    GITHUB + "/Comicunity"
            ),
            new Project(
                    "castdaemon",
                    "A Go daemon that watches podcast feeds and downloads new episodes.",
                    "Go",
                    GITHUB + "/castdaemon"
            ),
            new Project(
                    "ignis-bootstrap",
                    "A programming language I'm writing in Zig.",
                    "Zig",
                    GITHUB + "/ignis-bootstrap"
            )
    );

    private ProjectCatalog() {
    }

    public static List<Project> projects() {
        return PROJECTS;
    }
}
