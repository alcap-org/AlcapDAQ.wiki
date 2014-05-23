## Git and Git Flow
### Introduction 
For AlCap we are going to follow the git flow branching model. A couple of useful links to read are the explanation [here](http://nvie.com/posts/a-successful-git-branching-model/) and a cheat sheet [here](http://danielkummer.github.io/git-flow-cheatsheet/) but this page will outline the main steps and also a couple of important additions we've learned.

### First Steps
Once you have initially cloned the AlcapDAQ repository, git flow needs to be set up separately.

First, check that you have git flow installed on your machine:  
`> which git-flow`  
If nothing appears, then you need to install it. (For Ubuntu, I think it was a simple `sudo apt-get` command but you should look it up)

If you do have git flow installed, do the following:  
```  
> cd AlcapDAQ  
> git flow init -d  
```
(The `-d` option tells git flow to use the default prefixes for the different branch types).

### Feature Branches