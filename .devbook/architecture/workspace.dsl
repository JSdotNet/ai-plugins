workspace "ai-plugins" {

    !identifiers hierarchical

    model {
        maintainer = person "Maintainer" "Authors every asset and installs the plugins in their own repositories."

        marketplace = softwareSystem "jsdotnet-ai-plugins" "The plugin marketplace: specialists, a tracker, and the checks that hold them." {
            group "Specialists" {
                architecture = container "architecture" "arc42 chapters, decision and debt records, and C4 and runtime diagrams."
                csharpCoding = container "csharp-coding" "C# .NET implementation, tests, review, and runtime packages."
                reactCoding = container "react-coding" "React and TypeScript implementation against a .NET API contract."
                qa = container "qa" "Runtime validation through Aspire and Playwright, with evidence." {
                    qaAgent = component "qa agent" "Runs or targets the application, validates scenarios, and writes the report."
                    qaMonitor = component "qa-monitor agent" "Watches the logs and traces of an application already running."
                    aspireRun = component "aspire-run" "Starts the application through Aspire."
                    deployed = component "deployed-environment-validation" "Validates an environment that is already deployed."
                    fromIssue = component "feature-test-from-issue" "Derives the scenarios from an issue."
                    validation = component "playwright-validation" "Drives the browser scenarios and captures evidence."
                    e2eAuthoring = component "playwright-e2e-authoring" "Turns a passed scenario into a committed test file."
                    logMonitor = component "aspire-log-monitor" "Reads Aspire logs and traces for the whole session."
                }
                domainDesign = container "domain-design" "Bounded contexts, ubiquitous language, domain models, and context maps."
                uxDesign = container "ux-design" "Wireframes, user flows, design guidelines, and UI reviews."
                documentation = container "documentation" "How-tos, explanations, articles, proposals, infographics, and profiles."
                productOwner = container "product-owner" "Epics, stories, and bugs as Markdown."
                review = container "review" "Review passes driven by TODOs, questions, and improvements."
                specBuilder = container "spec-builder" "The create-* contracts every asset is authored against." {
                    agent = component "spec-builder.agent.md" "Plans, edits, and self-checks an asset in one conversation."
                    createSkills = component "create-* skills" "Draft one asset type each, to its contract."
                    contracts = component "create-*.md contracts" "Say what each asset type must carry to load in both hosts."
                    canvasContract = component "create-canvas.md" "Says what a Copilot canvas extension must carry."
                    workflow = component "agent-spec-workflow.md" "The single-agent authoring workflow."
                    conciseness = component "spec-conciseness.md" "Pruning rules and the body budgets."
                    sessionHooks = component "Session-start hooks" "State the authoring rules at the start of every session."
                    budgetStatus = component "budget-status.ts" "Reports an asset's body count against its budget."
                }
                aikido = container "aikido" "Aikido Security scanning, triage, and fixes."
            }
            group "Trackers" {
                github = container "github" "Issue sync, pull requests, Actions workflows, and Dependabot."
            }
            tools = container "Repository tools" "check-assets.mjs, tool-map.json, and bump-version.mjs."
        }

        copilot = softwareSystem "GitHub Copilot" "One of the two hosts: the Copilot CLI and app."
        claude = softwareSystem "Claude Code and Claude Desktop" "The other host: Claude Code, and Claude Desktop through it."
        engine = softwareSystem "Delivery engine" "delivery and delivery-schedule, from the jsdotnet-devbook marketplace."
        devbook = softwareSystem "devbook" "The .devbook/ folder convention and its check, from the jsdotnet-devbook marketplace."
        backlog = softwareSystem "Backlog" "Plans and work items for changes to this repository."
        gitHub = softwareSystem "GitHub" "The repository, its pull requests, and CI."
        aspireCli = softwareSystem "Aspire CLI" "Starts the application under test and reads its health, logs, traces, and browser logs from the shell."
        aspireMcp = softwareSystem "Aspire MCP server" "Serves the same reads to a host without a shell."
        playwrightCli = softwareSystem "Playwright CLI" "Drives a browser from the shell."

        maintainer -> marketplace "Authors"
        maintainer -> backlog "Plans changes in"
        copilot -> marketplace "Loads"
        claude -> marketplace "Loads"
        engine -> marketplace "Consults a specialist by role"
        marketplace -> devbook "Writes chapters to its rules through the specialists"
        marketplace -> gitHub "Syncs issues through the github plugin"
        gitHub -> marketplace "Runs check-assets on every pull request"

        marketplace.tools -> marketplace.architecture "Checks"
        marketplace.tools -> marketplace.csharpCoding "Checks"
        marketplace.tools -> marketplace.reactCoding "Checks"
        marketplace.tools -> marketplace.qa "Checks"
        marketplace.tools -> marketplace.domainDesign "Checks"
        marketplace.tools -> marketplace.uxDesign "Checks"
        marketplace.tools -> marketplace.documentation "Checks"
        marketplace.tools -> marketplace.productOwner "Checks"
        marketplace.tools -> marketplace.review "Checks"
        marketplace.tools -> marketplace.specBuilder "Checks"
        marketplace.tools -> marketplace.aikido "Checks"
        marketplace.tools -> marketplace.github "Checks"

        marketplace.qa.qaAgent -> marketplace.qa.aspireRun "Runs"
        marketplace.qa.qaAgent -> marketplace.qa.deployed "Runs"
        marketplace.qa.qaAgent -> marketplace.qa.fromIssue "Runs"
        marketplace.qa.qaAgent -> marketplace.qa.validation "Runs"
        marketplace.qa.qaAgent -> marketplace.qa.e2eAuthoring "Runs"
        marketplace.qa.qaAgent -> marketplace.qa.logMonitor "Runs"
        marketplace.qa.qaMonitor -> marketplace.qa.logMonitor "Runs"
        marketplace.qa.deployed -> marketplace.qa.validation "Hands the scenarios to"
        marketplace.qa.fromIssue -> marketplace.qa.aspireRun "Starts the application with"
        marketplace.qa.fromIssue -> marketplace.qa.validation "Hands the scenarios to"
        marketplace.qa.e2eAuthoring -> marketplace.qa.validation "Codifies a passed scenario of"
        marketplace.qa.aspireRun -> aspireCli "Starts the application with" "Shell"
        marketplace.qa.logMonitor -> aspireCli "Reads logs and traces with" "Shell"
        marketplace.qa.logMonitor -> aspireMcp "Falls back to, without a shell," "MCP"
        marketplace.qa.validation -> playwrightCli "Drives the browser with" "Shell"

        marketplace.specBuilder.agent -> marketplace.specBuilder.createSkills "Dispatches"
        marketplace.specBuilder.agent -> marketplace.specBuilder.canvasContract "Reads"
        marketplace.specBuilder.agent -> marketplace.specBuilder.workflow "Follows"
        marketplace.specBuilder.agent -> marketplace.specBuilder.conciseness "Reads"
        marketplace.specBuilder.createSkills -> marketplace.specBuilder.contracts "Read their own"
        marketplace.specBuilder.createSkills -> marketplace.specBuilder.conciseness "Read"
        marketplace.specBuilder.sessionHooks -> marketplace.specBuilder.contracts "State the rules the contracts hold"
        marketplace.specBuilder.budgetStatus -> marketplace.specBuilder.conciseness "Reports the budgets of"
    }

    views {
        systemContext marketplace "context" "The marketplace, the people and systems around it." {
            include maintainer marketplace copilot claude engine devbook backlog gitHub
            autolayout lr
        }

        container marketplace "plugins" "One container per plugin, grouped by kind, and the tools that check them." {
            include marketplace.architecture marketplace.csharpCoding marketplace.reactCoding marketplace.qa marketplace.domainDesign marketplace.uxDesign marketplace.documentation marketplace.productOwner marketplace.review marketplace.specBuilder marketplace.aikido marketplace.github marketplace.tools
            autolayout tb
        }

        component marketplace.qa "qa-structure" "The qa agents, the skills they run, and the tools those reach." {
            include *
            autolayout lr
        }

        component marketplace.specBuilder "spec-builder-structure" "The spec-builder agent, its skills, contracts, and hooks." {
            include *
            autolayout lr
        }
    }
}
