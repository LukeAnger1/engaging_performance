This repo is to share tools for faster testing for 6.1060 performance engineering

Currently the telerun servers are quite slow especially when close to deadlines

It doesnt help that not all architectures support intrensics causing more traffic on the telerun servers

It also doesnt help when there are time limits and file size limits for testing things like memory leaks and race conditions

To fix this, we have bash scripts to make testing on engaging ([here](https://engaging-ood.mit.edu/pun/sys/dashboard)) which has a compatible architecture