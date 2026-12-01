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
The following instructions have been manually QA'd and tested on a factory reset Mac:
1. Manually Install brew
   * [brew](https://brew.sh/): Mac's package manager, it makes installing other apps easy.
2. Verify brew install
   * Open a brand new terminal and type `brew` to verify install was successful.
3. Manually install oMLX
   * [oMLX](https://omlx.ai/): a Mac Dev UX optimized app that makes it easy to host AI
     models locally and has lots of performance tweaks like caching built in to get the
     most out of your hardware.
4. Complete oMLX's initial config and start it
   1. When you open it for the first time, it'll mention 
      ```text
      oMLX installed the `omlx` command at ~/.omlx/bin/omlx, but that folder is not on your PATH.

      To make `omlx` available in new Terminal sessions, oMLX can add a small PATH block to your shell init file. This only happens if you choose Update Shell File.
      ```
   1. Recommended to press the Update Shell File button.
   1. The setup wizard mentions a few items of note review them.
      * oMLX binds 127.0.0.1 by default (good security where it's only accessible from localhost.)
        we need to change this to 0.0.0.0, because sbx runs in a micro VM.
        Since the VM is locally hosted the API key still won't go over the network.
      * oMLX's default port is 8000, assuming no conflicts use it.
      * Downloaded local VLMs (Vision Language Models) get stored by default in
        `/Users/$USER/.omlx/models` (this is good to know if you want to manually backup.)
      * API Key: (you'll need to click the eye & the rotate key button)
   1. Normally I'd suggest copy-pasting the above oMLX Admin API key into a password
      manager, but there's no need in this case, as it'll end up cleartext in your home dir.  
      Notes:
      * Part of the key will be visually cut off, so it's recommended to click & use the
        select all text keyboard shortcut.
      * It's used to grants access to AI VLMs hosted on your Mac.
      * If you forget it you can look it up by pasting the following in a terminal  
        `cat /Users/$USER/.omlx/settings.json | grep '"api_key":'`
   1. Click "Start Server"
5. Use oMLX to download a VLM (Vision Language Model), which is used to power AI agents:
   1. Navigate to http://127.0.0.1:8000/admin/dashboard?tab=models&modelsTab=downloader&source=hf
   1. The page will have 3 sections:
      * DOWNLOAD FROM HUGGINGFACE
      * SEARCH HUGGINGFACE
      * BROWSE MODELS (it defaults to MLX only)
   1. In the "SEARCH HUGGINGFACE" section of the page type copy-paste the following:  
      `Qwen3.5-9B-Claude-Deckard-Agent-Coder-Heretic-qx86-hi-mlx`.  
      As soon as the text is present in the field, it'll filter the BROWSE MODELS section of
      the page down to 1 option.
   1. Click the "Download" button (which is to the right of nightmedia/Qwen3.5-9B-Claude-Deckard-Agent-Coder-Heretic-qx86-hi-mlx).
   1. Notes of Interest: 
      * oMLX Model Downloader webpage will have a Recommended model option with suggestions
        on what it thinks is best for your Mac. 
      * I last tested that with oMLX v0.8.0 and was unimpressed with the recommendations.
      * It'd suggest models that were slow and used so much ram that'd basic usage of
        things like Chrome and a VM would cause the model to fail due to lack of ram.
      * oMLX also offers VLM benchmarking (of performance & smarts):  
        http://127.0.0.1:8000/admin/dashboard?tab=bench&benchTab=throughput  
        * It's why I choose to use `Qwen3.5-9B-Claude-Deckard-Agent-Coder-Heretic-qx86-hi-mlx`
        * It only uses ~9GB ram, it's fast, and benchmark showed it's smart.
        * I've also learned from hands on experience that AI models frequently have
          regressions. The latest version of a model isn't automatically the best, so
          don't get hung up on the fact that this isn't bleeding edge. It's stable,
          performant, and lean; that's what actually matters.
        * If you're doing this for the first time I recommend using the model listed above.  
          You can tinker and switch to a different model later if you want.  
          Also if you do so you then you'll need to do a few follow up tasks:
          * edit ./kits/mixins/pi-config/models.json
          * Trigger a rebuild of the agent
            `cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm local --force ; sbx env run --force`
   1. Complete the next steps while you wait for the VLM to finish downloading.
6. Read the following useful background contextual information about docker's sbx tool:
   * "Rancher Desktop" exists because "Docker Desktop" has a licensing limitation where
     companys with over 250 employees or $10m in annual revenue need to use a paid license.
   * Docker sbx has no such licensing limitations and no dependency on Docker Desktop.  
     If you wanted to, you'd be fine to use docker sbx with Rancher Desktop.
   * Docker sbx has 2 modes of usage
     1. `sbx --cloud` ... runs sandboxes in the cloud and costs money.
     1. `sbx` without the --cloud flag, is 100% free, because the sandboxes run in a micro
        VM hosted on your local machine.
   * The only (negligible) downside of docker sbx, is that you need to create an account
     and login to it.
7. Manually install docker's sbx CLI tool, and login with it:
   * https://docs.docker.com/ai/sandboxes/install/#install-on-macos says to install using
     brew.
   * Open a Terminal and copy-paste the following commands one at a time.
     ```shell
     # [admin@Mac:~]
     brew trust docker/tap
     brew install docker/tap/sbx
     sbx login
     ```
   * (The sbx login command will trigger a pop up in the browser asking you to confirm)  
     In the sbx login web page:
     1. Click confirm
     1. Login to docker
     1. You should see:  
        "Congratulations, you're all set!  
        Your device is connected. Close this window and return to the app."
   * Run `sbx login` a second time. You should see:  
     `You are signed in`
8. In oMLX make a non-admin API key: (best practice)  
   * http://127.0.0.1:8000/admin/dashboard?tab=settings&settingsTab=global#settings-auth  
     cmd+f the page for "Additional API Keys" you'll see a button labeled [+ Add] 
     Under the [+ Add] button will be a wand icon, that can be clicked to genereate a
     randomized key.
   * Name it sbx and don't forget to click [Create] Button.
   * There is no need to store the non-admin API key in a password manager, because
     it ends up cleartext in your home dir.
   * You can use the following command to look it up:  
     `cat /Users/$USER/.omlx/settings.json | grep -A 5 sub_keys`
9. Verify the VLM download is complete or wait for it to complete  
   * If you go this page  
     http://127.0.0.1:8000/admin/dashboard?tab=models&modelsTab=downloader&source=hf
   * At the bottom of the page You should see confirmation that the download is Complete.  
10. Read some useful background contextual info about oMLX
    * A lack of https isn't too bad when navigating to localhost (127.0.0.1), as the
      traffic doesn't cross over the network.
    * This page can be used to manually load the model  
      http://127.0.0.1:8000/admin/dashboard?tab=settings&settingsTab=global#settings-auth  
      (It's fine to do so, but there's no need to do so, as it'll auto load upon initial
      API request.)
11. Use brew to install VS Codium
    ```shell
    brew install --cask vscodium
    ```
12. Clone this repo and open it in codium
    ```shell
    # [admin@Mac:~]
    git clone https://github.com/neoakris/docker_sandbox_sbx_schema_v3_example.git
    cd docker_sandbox_sbx_schema_v3_example
    
    # [admin@Mac:~/docker_sandbox_sbx_schema_v3_example]
    codium .
    ```  
    Note `codium .` opens codium with the context of your current directory.
13. Use sbx to store the non-admin API key in Mac's credentials keychain.
    ```shell
    # [admin@Mac:~]
    export REAL_API_KEY=$(cat /Users/$USER/.omlx/settings.json | grep -A 5 sub_keys | grep '"key":' | cut -d ':' -f 2 | tr -d '"|,| ')

    echo $REAL_API_KEY
    # ^-- verify that looks correct, based on comparing it to the following:
    cat /Users/$USER/.omlx/settings.json | grep -A 5 sub_keys

    printf '%s' $REAL_API_KEY | sbx secret set-custom --host localhost --env OMLX_API_KEY --value-stdin
    # ^-- this stores the secret in sbx
    ```
    * Run `sbx secret ls`  
      Which shows the first 6 and last 4 characters of the secret, which can be handy
      to verify correctness.
    * If you mess up or need to rotate the key, you can clear the secret by running  
      `sbx secret rm --host localhost`
14. The last command will return a message that you should temporarily store in a text
    file.  
    Your value will be different, but it'll look something like this:
    ```console
    Created custom secret sbx-cs-acrSgQoV2R4MBxxI for target localhost env OMLX_API_KEY ((global))

    Generated placeholder:  sbx-cs-acrSgQoV2R4MBxxI

    You may need to update environment variable OMLX_API_KEY inside existing sandboxes to "sbx-cs-acrSgQoV2R4MBxxI" (the placeholder value).
    ```
15. Update sbxenv.yaml's API KEY ENV var to use the placeholder value.  
    * Note: An AI Agent running in the sbx sandbox will never see the real non-admin key.  
      It'll only ever see this placeholder api key.  
      sbx will use a local host proxy that it manages to do a find and replace modification
      of outgoing network requests to replace the placeholder API key with the real value
      at the last minute.
    * ```shell
      # [admin@Mac:~/docker_sandbox_sbx_schema_v3_example]
      codium ~/docker_sandbox_sbx_schema_v3_example/sbxenv.yaml
      # ^-- update line 14 to use your placeholder API key.
      # Dont forget to save the file after editing.

      cat ~/docker_sandbox_sbx_schema_v3_example/sbxenv.yaml | grep OMLX_API_KEY:
      # ^-- Verify you see your placeholder value.
      ```
16. Finish configuring sbx
    * So far we installed sbx, logged into docker, and added a credential to keyring.
    * sbx needs to be initialized with a global network policy. 
      (builds will fail until this is done)
    * ```shell
      sbx policy init deny-all
      # ^-- This is the most restrictive policy, but it forces declarative whitelisting
      #     to get captured in code.
      # Possible Values: sbx policy init <allow-all|balanced|deny-all>
      ```
17. Use sbxenv.yaml to auto locally build and run pi using a fully sandboxed locally
    hosted AI model.
    ```shell
    # [admin@Mac:~/docker_sandbox_sbx_schema_v3_example]
    cd ~/docker_sandbox_sbx_schema_v3_example
    sbx env run --force
    # ^-- --force just avoids the need to confirm with y
    # The first run may take 5 minutes since it will locally build a custom sandbox kit image
    # Subsequent runs will start in 1 second.
    ```
18. Important Note: Anytime you update the declarative config, you'll need to rebuild the
    local image.
    * Using:  
      `cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm --force local ; sbx env run --force`
    * `sbx ls`
    * ```console
      SANDBOX           AGENT             STATUS                 PORTS   WORKSPACE   CREATED
      local             custom-pi-image   ● running (detached)           -           33s
      sbx-kit-builder   sbx-kit-builder   ● running (detached)           -           10m
      ```
19. Verify you updated oMLX to serve traffic on 0.0.0.0
    * Since sbx agents run in a sandboxed micro VM, they won't be able to access oMLX
      using the 127.0.0.1 localhost IP.
    * http://127.0.0.1:8000/admin/dashboard?tab=settings&settingsTab=global#settings-server  
      If you go to that page Verify Host shows Open to all (0.0.0.0)  
      Note: You may need to scroll to the bottom of the page and click  
      [Save Settings] & [Restart Server] for the change to take effect.  
      (The server should restart within 7 seconds.)
    * There's no need to worry about sending the API key unencrypted, because despite
      0.0.0.0, the traffic is still traveling over localhost. Also even if you mis-configure
      something it'd only be exposed on your LAN.
20. Basic Smoke Testing: 
    * `cd ~/docker_sandbox_sbx_schema_v3_example ; sbx env run --force`
    * ```shell
      # [agent@local:~]
      curl google.com
      # ^-- will tell you need to approve
      #     It will suggust an imperative CLI command you can use to quickly approve
      npm update
      # ^-- This will work, because of a declarative network policy.
      pi
      # ^-- will start the pi agent.
      test
      # ^-- test the pi agent responds to a prompt
      ```
    * The imperative network policy approval command would need to be run outside the sandbox
    * Alternatively you can declaratively approve by editing pi-config.yaml & rebuilding
      which would capture the network policy as code.  
      `codium ~/docker_sandbox_sbx_schema_v3_example/kits/mixins/pi-config/pi-config.yaml`
