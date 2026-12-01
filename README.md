# Docker Sandbox sbx schema v3 example
Target Audience: Mac users that want to use terminal-based AI agents safely.

## What
This is an example of how to use sbx and sbxenv.yaml with the newest docker sandbox schema v3.
* sbx is a docker CLI tool used for running terminal-based AI agents in a secure sandbox.
* sbxenv.yaml allows safe usage to be paired with the benefits of declarative config.

## FYI 
This is AI related; however, **100% of IaC and README are written by me (a human)**!  
I'm offering guidance on learning a useful skill that's currently hard to learn for the
following reasons:
* sbx has 3 schema versions: v1, v2, and v3.
* v1 & v2 can be used together.
* v3 is a breaking change (You can't mix the newest schema v3 syntax with earlier versions).
* At the time of this writing, all videos, articles, and instances of asking an AI agent
  for help that I was able to find resulted in v1 & v2 examples, but the docs gave schema
  v3 examples.

## Why use docker's sxb?
* BLUF: sbx allows terminal-based AI agents to be used safely.
* I recently gained a working mastery of sbx.
  * Before: I'd hesitate to use terminal-based AI agents, because I kept expecting that
    potential hazards would outweighted the benefits.
  * Now: I'm confident that I can safely embrace the benefits of using terminal-based AI
    agents, tools, and workflows.

## AI is a tool worth using, but it's a double-edged sword.
* A commonly cited **MIT report says 95% of AI projects fail to deliver tangible
  net benefits**.  
  <ins>[The original report is a 26-page pdf, so here's a link to a summary](https://www.jonkrohn.com/posts/2025/9/20/95-of-enterprise-ai-projects-fail-per-mit-research)</ins>.
  * In order to net-benefit from AI agents, it's necessary to be skilled in:
    * Identifying limitations, risks, downsides, hazards, benefits, and ideal vs non-ideal
      usage scenarios.
    * Taking the time to ask and critically think about:
      * If the upsides outweigh the downsides for a given usage scenario.
      * The difference between hype and realistic expectations.
      * The tendency for benefits to come with a cost:  
        Agentic workflows are similar to CICD pipelines and deployment automation, in that
        they can all increase efficiency, but for non-trivial scenarios, they can't be
        implemented with a snap of one's fingers. The benefits only materialize when skilled
        engineers invest engineering time and effort.
* Fundamental Limitations of AI:
  1. AI needs humans in the loop for complex scenarios, because AI is fundamentally lacking
     in wisdom, judgement, verification, and accountability. At best, explicit training and
     harness engineering can help minimize the need for human oversight for simple
     scenarios.
  2. It's very easy to confuse AI, because ambiguity is an inherent property of all human
     languages. Humans use context clues and judgement to disambiguate meaning. Agents depend
     on human input, harness engineering, RAG, skills, and agent personas to accurately
     disambiguate meaning. Each dependency benefits from human involvement.
* Too many companies ignore the lessons taught in The Phoenix Project, and mistakenly come up
  with the same unrealistic 2-10x efficiency boost expectations from adoptiong agentic
  workflows. The unreasonable expectations stem from the same logical fallacy that led
  factory line managers in the 1900s to have unrealistic expectations regarding efficiency
  boosts from automated machinery's ability to improve the efficiency of their assembly lines.
  * I wish more people would read The Phoenix Project and understand the theory of constraints:
     * Throughput of an value flow pipelines, like software development and assembly lines,
       only improves when the efficiency of the bottleneck increases.
     * **AI agents are often used to improve the efficiency of non-bottlenecks**, and
       thoughtless usage leads to companies blowing past their expected AI budgets,
       in exchange for minor efficiency gains.
     * It tends to be the case that a minor ~10% efficiency boost from Agentic Workflows
       optimizing non-bottlenecks, isn't justifiable when evaluated in terms of a big picture
       view that takes financial costs and exposure to security risks and hazards into
       consideration.

## AI isn't just financially expensive, it has the potential to introduce many significant security issues.
* I'm a responsible person whose aware of hazards and unwilling to compromise on security.
  1. I've heard too many horror stories about AI leaking credentials, intellectual property,
     data, and misusing credentials present on an admin's laptop to cause fireable offenses.
  2. I care about security and my reputation, and I get anxious about the fact that
     credentials are sometimes stored as files in a user's home directory, and browser
     based MCP servers can give an agent access to web services an engineer is logged into.
* Prudent caution led me to avoid usage of terminal-based AI, in favor of browser based
  AI tools, which offer a turn-key user experience, and are inherently easier to embed
  safety guardrails into.
* I'm learning AI like everyone else, but I've found that most learning materials promote
  risky and unsafe usage patterns.  
  That's why originally:  
  * I focused on learning about AI, its limitations, and the reasoning behind why and how
    a best practice is intended to help.
  * I avoided gaining hands-on experience with YOLO based terminal usage.
  * I held the opinion that terminal-based agentic workflows offered the most benefits, but
    also the most security risks and hazards.

## Agentic Sandboxes address all of my security concerns.
* One day while learning about AI, I came to a realize that agentic sandboxes are
  fundamentally different than container vs VM sandboxes I'm used to.
* I was pleasantly surprised to discover agentic sandboxes are advanced enough to address
  all of my security concerns:
  * `openshell` (started by Nvidia and donated to CNCF), and `sbx` (docker sandbox)
    both offer:
    1. compute/filesystem sandboxing (which isolates the agent from credentials on your
       laptop)
    2. API key sandboxing (which prevents API key leakage)
    3. network whitelisting (which prevents data exfiltration)
  * I tried both, and my initial experience was that:
    * openshell had alpha-level bugs and a poor UX (no declarative options outside of
      kubernetes).
    * sbx was great all around; it's only downside was poor documentation, which inspired
      me to write this.

--------------------------------------------------------------------------------------------

# sbx (schema v3) + sbxenv.yaml Usage Notes and Tips
The following instructions have been manually tested / QA'd based on a factory reset Mac:  

TO DO: QA'd these instructions by factory resetting my Mac
1. Manually install oMLX, it's an extremely intuitive method of locally hosting AI models.
   * It's got a great UX:
     * A wizard that guides you through the setup, model download, and model benchmarking.
     * My M3 has 36GB ram and the highest performing model that fit comfortably was 
       "Qwen3.5-9B-Claude-Deckard-Agent-Coder-Heretic-qx86-hi-mlx" @ 8.96 GB in size.
