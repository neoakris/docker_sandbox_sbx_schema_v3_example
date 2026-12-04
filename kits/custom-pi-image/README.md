FYI: 
* If you cd to sbxenv.yaml & sbx env run, then changes to the docker file will be ignored.
* If you want the pi-agent.docekrfile to be rebuilt, then you'll need to 
  sbx rm sbxenv-sandbox & rebuild it, but that deletes sbxenv-sandbox scoped secrets.
* mixins developer user experience isn't as good as updating dockerfile, and often still
  have the same limitation of requiring forced deletion of sbx to trigger rebuild for
  certain changes to take effect.
* Since rebuilding is useful, I opted to switch to globally scoped secrets, as globally
  scoped secrets get persisted when the sandbox is rebuilt.
* Example of rebuild command:  
  cd ~/docker_sandbox_sbx_schema_v3_example ; sbx rm sbxenv-sandbox --force ; sbx env run --force