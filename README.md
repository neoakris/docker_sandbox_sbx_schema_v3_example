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
        `cat /Users/$USER/.omlx/settings.json | grep "\"api_key\":" | cut -d ":" -f 2 | tr -d "\"|,| "`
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
     1. `sbx --cloud` ... runs sandboxes in the cloud, which cost money.
     1. `sbx` without the --cloud flag, is 100% free, because the sandboxes run in a micro
        VM hosted on your local machine.
   * The only (negligible) downside of docker sbx, is that you need to create and login
     to a docker account.
7. Manually install docker's sbx CLI tool, and login with it:
   * https://docs.docker.com/ai/sandboxes/install/#install-on-macos says to install using
     brew.
   * Open a Terminal and copy-paste the following commands one at a time.
     ```shell
     # [admin@Mac:~]
     brew trust docker/tap
     brew install docker/tap/sbx
     sbx login
     sbx --version
     # As a side note sbx version v0.55.0 is what this is tested against
     # I moved away from experimental 'sbx secret set-custom' command syntax
     # (which is subject to change), in favor of stable syntax.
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
8. Verify the VLM download is complete or wait for it to complete  
   * If you go this page  
     http://127.0.0.1:8000/admin/dashboard?tab=models&modelsTab=downloader&source=hf
   * At the bottom of the page, you should see confirmation that the download is Complete.  
9. Read some useful background contextual info about oMLX
   * A lack of https isn't too bad when navigating to localhost (127.0.0.1), as the
     traffic doesn't cross over the network.
   * That said sbx's credential substitution proxy will refuse to work unless HTTPS is
     present, so we'll add it shortly.
   * This page can be used to manually load the model  
     http://127.0.0.1:8000/admin/dashboard?tab=settings&settingsTab=global#settings-auth  
     (It's fine to do so, but there's no need to do so, as it'll auto load upon initial
     API request.)
   * oMLX has the ability to generate "Additional API Keys" (sub_keys with non admin
     rights). That said I've tested that workflow and determined that pi.dev will refuse
     to work with non-admin oMLX api sub_keys. So we're intentionally not using that
     feature.
10. Use brew to install VS Codium
    ```shell
    brew install --cask vscodium
    ```
11. Clone this repo TO YOUR HOME DIR, so copy pasteable commands will work correct, and
    open it in codium (in case you need or want to modify anything)
    ```shell
    # [admin@Mac:~]
    git clone https://github.com/neoakris/docker_sandbox_sbx_schema_v3_example.git
    cd docker_sandbox_sbx_schema_v3_example
    
    # [admin@Mac:~/docker_sandbox_sbx_schema_v3_example]
    codium .
    ```  
    Note `codium .` opens VS Codium with the context of your current directory.
12. Verify you updated oMLX to serve traffic on 0.0.0.0
    * Since sbx agents run in a sandboxed micro VM, they won't be able to access oMLX
      using the 127.0.0.1 localhost IP.
    * http://127.0.0.1:8000/admin/dashboard?tab=settings&settingsTab=global#settings-server  
      If you go to that page Verify Host shows Open to all (0.0.0.0)  
      Note: You may need to scroll to the bottom of the page and click  
      [Save Settings] & [Restart Server] for the change to take effect.  
      (The server should restart within 7 seconds.)
    * There's no need to worry about sending the API key unencrypted, because despite
      0.0.0.0, the traffic is still traveling over localhost. Also even if you 
      mis-configure something it'd only be exposed on your LAN.
    * That said we'll be adding HTTPS shortly.  
13. Install and configure caddy to expose oMLX via HTTPS
    * oMLX doesn't have a native option to enable HTTPS, so we'll use Caddy Server
      to add an HTTPS listener to oMLX.
    * In terms of **why we're doing this**:
      * https://docs.docker.com/ai/sandboxes/configuration/credentials/#how-credential-injection-works  
        ^-- Explains how sbx injects credentials so an agent can use credentials
            despite not knowing their value.
      * There's basically 2 options, both of which use a sbx managed local proxy:
        1. Stable credential handling option:  
           Injects authentication headers to outbound for traffic destined for
           configured URLs.
        2. Experimental credential handling option:
           Accepts a configured placeholder value, and then does a substitution
           of the placeholder value for the real value on outbound traffic.
           (The experimental part is the syntax is subject to change.)
      * If you carefully read the doc linked above, it mentions that in both cases
        the sbx managed proxy will ONLY inject or substitute auth credential for
        outbound HTTPS traffic.
      * The proxy refuses to do credential injection/substitution for HTTP traffic
        even if it's going over localhost.
      * So Caddy allows oMLX to be exposed via HTTPS, and HTTPS is required for
        sbx's credential substitution to work.
    * Copy paste the following to configure Caddy
      ```shell
      [admin@Mac:~]
      brew install caddy
      # ^-- This installs caddy

      brew services start caddy
      # ^-- This makes sure caddy auto starts on bootup

      # v-- These next commands will configure caddy
      mkdir -p /opt/homebrew/etc
      
      # v-- copy paste this as a multi-line command (5 lines long) and it will generate the needed config file
      cat << EOF | tee /opt/homebrew/etc/Caddyfile
      localhost:8443, host.docker.internal:8443 {
        reverse_proxy localhost:8000
      }
      EOF
      
      # v-- verify the config file was created (if :8443 is taken adjust config as needed)
      cat /opt/homebrew/etc/Caddyfile

      brew services restart caddy
      # ^-- restart caddy, so it'll use the new config
      ```
    * The following commands are done to do a basic smoke test of Caddy
      ```shell
      [admin@Mac:~]
      export OMLX_API_KEY=$(cat /Users/$USER/.omlx/settings.json | grep "\"api_key\":" | cut -d ":" -f 2 | tr -d "\"|,| ")
      echo $OMLX_API_KEY
      curl http://localhost:8000/v1/models -H "Authorization: Bearer $OMLX_API_KEY"
      curl -k https://localhost:8443/v1/models -H "Authorization: Bearer $OMLX_API_KEY"
      # Both should return 
      # {"object":"list","data":[{"id":"Qwen3.5-9B-Claude-Deckard-Agent-Coder-Heretic-qx86-hi-mlx","object":"model","created":1796183514,"owned_by":"omlx","model_type":"vlm","max_model_len":262144}]}
      ```
    * Note per the following sources
      * https://caddyserver.com/docs/automatic-https#local-https
      * https://formulae.brew.sh/formula/caddy
    * Caddy uses golang libraries written by smallstep, to generate a unique root CA crt,
      that's used to sign auto provisioned certs that allow HTTPS on the domain names:  
      localhost & host.docker.internal  
    * `cat $HOMEBREW_PREFIX/var/lib/caddy/pki/authorities/local/root.crt`
      can be used to see the root CA cert.
    * The following command can be used to make Chrome and Safari Browsers trust the localhost HTTPS cert.  
      (Note after running the command the browsers will need be quit and restarted)
      `sudo security add-trusted-cert -d -r trustRoot -k /Library/Keychains/System.keychain $HOMEBREW_PREFIX/var/lib/caddy/pki/authorities/local/root.crt`
    * `sbx daemon restart` needs to be run so sbx proxy will trust Caddy's CA.crt
14. Use sbx to store the oMLX Admin API key in Mac's credentials keychain.  
    * Notes:
      * It's possible to scope a secret to a sandbox, but I don't recommend doing so.
        I'd recommen ALWAYS using global secrets, due to the following logic.
        * sbx isn't perfectly idempotent, so for certain config changes to take effect
          it's necessary to delete and recreate the sandbox.
        * BUT deleting a sandbox forces sandbox scoped secrets to be deleted.
        * So currently certain changes would require deleting sandbox,
          recreating sandbox scoped secrets, and then recreating secrets.
        * Using global secrets allows you to easily delete and create the sandbox
          without needing to recreate the secrets.
        * Thus the following flag is intentionally removed `--sandbox sbxenv-sandbox \`
      * There are 2 different credential methods, I'll demonstrate both
    * sbx's 1st credential method:
      * Stable Methodology
      * Works by injecting an auth header into outbound traffic destined for
        configured domain names.
      * Configuration of the 1st methodology involves 2 parts: 
        * 1st sbx credential method part 1 of 2: Imperative Config  
          Copy-Paste the following Commands to Configure this part  
          ```shell
          # [admin@Mac:~]
          sbx secret ls
          # ^-- returns No secrets found
      
          # v-- This is an example of the stable credential methodology
          sbx secret set locally-hosted-omlx \
            --command 'cat /Users/$USER/.omlx/settings.json | grep "\"api_key\":" | cut -d ":" -f 2 | tr -d "\"|,| "'
      
          sbx secret ls
          # ^-- now the above returns the following
          # SCOPE            TYPE      NAME                  SECRET
          # sbxenv-sandbox   service   locally-hosted-omlx   (stored)
          # "sbxenv-sandbox" refers to the name of the sandbox, defined in line 3 of sbxenv.yaml
          ```
        * 1st sbx credential method part 2 of 2: Declarative Config  
          (This has already been done for you, just an FYI, review the following to understand)
          * `codium ~/docker_sandbox_sbx_schema_v3_example/kits/mixins/pi-config/pi-config.yaml`
          * It mentions for domain "host.docker.internal" (which corresponds to Mac hosting oMLX).  
            It will inject an Authorization header of -H "Authorization: Bearer %s" for outbound
            traffic going to host.docker.internal, and the value of variable %s, came from the
            --command run during '1st sbx credential method part 1 of 2: Imperative Config'
    * sbx's 2nd credential method:
      * Experimental Methodology (works in sbx v0.55.0, but syntax may change in future versions)
      * Works by sbx managed locally hosted proxy, intercepting traffic for a configured
        domain, and substituting a declaratively configured placeholder value for an
        imperatively configured real value.
      * Configuration of the 1st methodology involves 2 parts: 
        * 2nd sbx credential method part 1 of 2: Imperative Config  
          Copy-Paste the following Commands to Configure this part  
          ```shell
          # [admin@Mac:~]
          export REAL_API_KEY=$(cat /Users/$USER/.omlx/settings.json | grep "\"api_key\":" | cut -d ":" -f 2 | tr -d "\"|,| ")
          
          echo $REAL_API_KEY

          # v-- This is a multi-line command
          printf '%s\n' $REAL_API_KEY | sbx secret set-custom \
            --host 'localhost' \
            --host 'host.docker.internal' \
            --placeholder 'sbx-proxy-substituted-credential' \
            --value-stdin

          # Notes:
          # * sbxenv-sandbox corresponds to line 3 of sbxenv.yaml
          # * sbx-managed-local-proxy will only do a find and replace substitution
          #   of outbound HTTPS traffic destined for localhost or host.docker.internal
          #   And the place holder value of 'sbx-proxy-substituted-credential'
          #   will be replaced with the value of $REAL_API_KEY

          sbx secret ls
          ```
        * 2nd sbx credential method part 2 of 2: Declarative Config  
          (This has already been done for you, just an FYI, review the following to understand)
          * `codium ~/docker_sandbox_sbx_schema_v3_example/kits/mixins/pi-config/models.json`
          * You'll notice the placeholder value has been declaratively configured.
          * The advantage of this 2nd approach is that you don't need to know the format of
            the auth header.
        * NOTE: The 2nd methodology isn't actually working correctly in step 19, that said
          the reason it's not working is related to a complication with the custom CA. I'll
          leave this here as most of the explanation should still be valid, and I suspect the
          logic would work with a HTTPS cert signed by lets encrypt. I'll also put in a bug/
          feature request to see if there's a good way to get this working.
         * There's a catch 22 where sbx proxy is needed for cred substitution, but it also
           breaks custom CA.
15. Finish configuring sbx
    * So far we installed sbx, logged into docker, and added a credential to keyring.
    * sbx needs to be initialized with a global network policy. 
      (builds will fail until this is done)
    * ```shell
      sbx policy init deny-all
      # ^-- This is the most restrictive policy, but it forces declarative whitelisting
      #     to get captured in code.
      # Possible Values: sbx policy init <allow-all|balanced|deny-all>
      ```
    * If you want to change the sbx network policy later you can use  
      `sbx policy reset`     
16. Finish configuring https based localhost & host.docker.internal
    * So far Caddy's smallstep.com golang library generated root CA cert, that was used to
      sign auto provisioned HTTPS certs for localhost & host.docker.internal. Is only
      recognized by as a trusted root CA by Mac.
    * Now we need the sandbox to recognize it.
      `cp $HOMEBREW_PREFIX/var/lib/caddy/pki/authorities/local/root.crt ~/docker_sandbox_sbx_schema_v3_example/kits/custom-pi-image/caddy_smallstep_generated_root_ca.crt`
    * This repo ships with a blank placeholder file, so that dockerx build can run
      successfully even with an empty file.
    * That said the command you ran should have updated the file, and then dockerx
      build process that gets triggered by sbx env run, will make the root ca cert
      trusted by the sandbox micro VM image.
17. Use sbxenv.yaml to auto locally build and run pi using a fully sandboxed locally
    hosted AI model.  
    * ```shell
      # [admin@Mac:~]
      cd ~/docker_sandbox_sbx_schema_v3_example
  
      # [admin@Mac:~/docker_sandbox_sbx_schema_v3_example]
      sbx env run --force
      # ^-- --force just avoids the need to confirm with y
      # (although 1st run will have an initial prompt to approve credentials)

      # v-- you're terminal will end up here
      # [agent@sbxenv-sandbox:~]
      # (close terminal or type exit to get out of the sandbox)
      ```
    * Some notes of interest:
      1. The first run will Prompt you to approve credentials associated with
         locally-hosted-omlx. (Press 1 to Approve.)
      2. The first run will take about 5 minutes to complete, since it's locally building
         a custom sandbox kit micro VM image. (Subsequent runs will start in ~1 second.)
      3. You'll notice it takes you into the sandbox [agent@sbxenv-sandbox].  
         Before tinkering with that as an FYI, open a new terminal with context [admin@mac:~]  
         `cat ~/.config/sbx/credentials.yaml` can be used to see confirmation of your approval.  
         `rm ~/.config/sbx/credentials.yaml` can be used to revoke your approval/reset state.
18. Important Note: Anytime you update the declarative config, you'll need to rebuild the
    local image.
    * sbx isn't perfectly idemopotent, so it's recommended to use the following command for improved idempotency:  
      * `cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm sbxenv-sandbox --force ; sbx env run --force`
      * If no changes are detected sbx will reuse cache, and the above command will complete within ~2 seconds.
      * If changes are detected it's better at forcing an image rebuild. (~5 minutes)
    * `sbx ls`
      ```console
      SANDBOX           AGENT             STATUS                 PORTS   WORKSPACE   CREATED
      local             custom-pi-image   ● running (detached)           -           33s
      sbx-kit-builder   sbx-kit-builder   ● running (detached)           -           10m
      ```
19. Smoke Test, Troubleshooting, and Usage Tips: 
    * Verify secrets look correct before moving on  
      `sbx secret ls`
    * `cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm sbxenv-sandbox --force ; sbx env run --force`
    * Open a 2nd terminal and paste the following:  
      `tail -f "/Users/$USER/Library/Application Support/com.docker.sandboxes/sandboxes/sandboxd/daemon.log"`  
      ^-- That shows you logs, which can be used to verify credential substitution proxy is working
    * Open a 3rd terminal and paste the following:  
      `brew install watch`  
      `watch sbx policy log`  
      ^-- That shows you logs of blocked and allowed requests + allowed request count. 
    * ```shell
      # [agent@local:~]
      curl google.com
      # ^-- will tell you need to approve
      #     It will suggust an imperative CLI command you can use to quickly approve
      #     (the imerative network policy approval command would need to be run outside the sandbox.)

      npm update
      # ^-- This will work, because of whitelisting in declarative network policy

      docker pull docker.io/curlimages/curl:latest
      # ^-- This also works, because of whitelisting in declarative network policy

      # [agent@local:~]
      curl http://host.docker.internal:8000/health
      # ^-- Confirms basic network access to oMLX hosted on Mac is working

      # There is an oddity that I had to workaround
      curl https://host.docker.internal:8443/health
      # ^-- this (unexpectedly) throws an SSL error due to a problem integrating caddy_ca.crt
      #     My understanding of the problem is that caddy_ca.crt is correctly trusted by the system
      #     because if you temporarily switch to root and try that it will work, based on the following
      sudo su -
      #^-- switches from agent to root
      curl https://host.docker.internal:8443/health
      #^-- works when run as root (because root has different env vars)
      exit
      #^-- switches from root back to agent
      no_proxy=host.docker.internal curl https://host.docker.internal:8443/health
      # ^-- returns successful, which further confirms caddy_ca.crt is trusted by the sandbox.
      #     Based on this I theorize that the unexpected CA cert error is related to the sbx-host-proxy
      #     not trusting caddy_ca.crt
      # This creates a bit of a problem...
      # sbx-host-proxy is responsible for injecting the auth header, so modifying the no_proxy env var
      # would fix the https error, but skip sbx-host-proxy(that injects credentials), which would result
      # in not having credentials.
      curl http://host.docker.internal:8000/v1/models
      # ^-- note /v1/models is an authenticated endpoint, this fails as expected, saying API key is required.
      curl -k https://host.docker.internal:8443/v1/models
      curl -k https://host.docker.internal:8443/v1/models -H "Authorization: Bearer sbx-proxy-substituted-credential"
      # ^-- Here both work, because traffic goes through sbx-host-proxy, which ends up injecting the auth header.
      #     Unfortunately it works by ignoring all Certificate Authorites.
      #     Which creates an unacceptable security posture.
      # This seems to be a limitation of sbx. I will create a GH issue for it.
      # In the mean time Im working around the issue.
      ```
      * If you need to whitelist more domains, you can do it imperatively using curl command's
      feedback suggestions, or alternatively declaratively approve by editing pi-config.yaml
      & rebuilding which would capture the network policy as code.  
      `codium ~/docker_sandbox_sbx_schema_v3_example/kits/mixins/pi-config/pi-config.yaml`  
      `cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm sbxenv-sandbox --force ; sbx env run --force`
20. Workaround internal_ca.cert limitation of v0.55.0
    * The previous troubleshooting step shows that sbx has issues integrating caddy_ca.crt
    * My theory of the problem is that
      * Architecture wise there are 2 Micro VMs https://docs.docker.com/ai/sandboxes/architecture/
        * The caddy_ca.crt is trusted by the sandbox microvm based on testing shown in step 19.
        * sbx's host-side proxy is a 2nd Micro VM, and I believe the issue / limitation I'm running into
          is that caddy_ca.crt isn't trusted by sbx's host-side proxy & there doesn't seem to be a way
          to configure this.
    * Disabling HTTPS cert validation entirely would be unacceptable, so the workaround I came up with
      is as follows.
    * Instead of having sbx's host-side proxy inject the Auth Header, I've configured Caddy to take on
      the role of injecting the Auth Header.
      ```shell
      [admin@Mac:~]
      export OMLX_API_KEY=$(cat /Users/$USER/.omlx/settings.json | grep "\"api_key\":" | cut -d ":" -f 2 | tr -d "\"|,| ")
      echo $OMLX_API_KEY
      
      # v-- copy paste the below as a 7 line multi line command.
      cat << EOF | tee /opt/homebrew/etc/Caddyfile
      localhost:8443, host.docker.internal:8443 {
        reverse_proxy localhost:8000 {
            header_up Authorization "Bearer $OMLX_API_KEY"
        }
      }
      EOF
      
      # v-- verify the config file was created (Note: the env vars value is added to the config.)
      cat /opt/homebrew/etc/Caddyfile
      
      brew services restart caddy
      # ^-- restart caddy, so it'll use the new config
      ```  
    * Now re-enter the sandbox:  
      ```shell
      [admin@Mac:~]
      cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm sbxenv-sandbox --force ; sbx env run --force
      [agent@sbxenv-sandbox:~]
      no_proxy=host.docker.internal curl https://host.docker.internal:8443/v1/models
      # ^-- The authenticated endpoint now works (only caddy is being used in place of sbx proxy for credentials)
      ```
21. To make the above a persistent, exit the above, or open a new terminal on your mac  
    * ```shell
      [admin@Mac:~]
      codium --new-window ~/docker_sandbox_sbx_schema_v3_example/sbxenv.yaml
      ```
    * Replace this:
      ```console
      env:
        TINI_SUBREAPER: true #<-- gets rid of a warning message
      #  no_proxy: "localhost,127.0.0.1,::1,gateway.docker.internal,host.docker.internal"
      ```
    * With this: (basically uncomment 1 line)
      ```console
      env:
        TINI_SUBREAPER: true #<-- gets rid of a warning message
        no_proxy: "localhost,127.0.0.1,::1,gateway.docker.internal,host.docker.internal"
      ```
    * Rebuild:  
      ```shell
      # [admin@Mac:~]
      cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm sbxenv-sandbox --force ; sbx env run --force
      ```
    * Now this will work:
      ```shell
      [agent@sbxenv-sandbox:~]
      echo $no_proxy
      # ^-- verify you see host.docker.internal

      curl https://host.docker.internal:8443/v1/models
      # ^-- works

      pi
      # [pi.dev agent prompt]
      test
      # ^-- pi.dev working in sandbox.
      !curl google.com
      # ^-- adding ! in front, tells pi prompt to run it as a shell command
      #     we get confirmation of approval required
      ```
22. Recap & Further Explanations:  
    pi.dev now works with a robust security posture / secure sandbox:  
    1. Using a local AI model that's basically free (My Mac Idles at 7 Watts)
    2. With file system & hypervisor sandbox isolation
    3. With no knowledge of oMLX (local AI model provider's) API Key
    4. In a highly customizable way
       * ./kits/mixins/pi-config/settings.json line 17 shows a custom npm package
    5. With network policy whitelisting
    6. There's enough defense in depth, that it's safe to use pi.dev in YOLO mode with well managed risk.
    7. The setup is also safer to experiment with since poisioned npm packages, skills, or zero days
       would be limited in terms of potential blast radius.
