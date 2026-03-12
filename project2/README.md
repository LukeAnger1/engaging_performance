We didnt try using engaging until the due date for the beta so our current strategy was to commit our binaries to the repo

This got around having to install the student tools on the engaging cluster by pushing the binaries to our git repo and pulling within the cluster

This setup to be versitile to run with minimal setup on different machines/clusters is something I want to maintain

We used this setup for correctness testing. 

This method with ASAN and CILKSAN did not work because there was libraries that were needed. There is a git issue for this