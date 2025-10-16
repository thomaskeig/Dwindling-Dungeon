# Version Control

## Git Flow

Git flow is the process of seperating branches into purposes. The primary branch is main which could only contain major milestones and should not be developed on. For development the dev branch should be used. Any mistakes on the dev branch have no risk of impacting release versions. Minor branches can be used from dev to prototype and abandon if needed to avoid cluttering dev.

## Working in a Team

It's pretty easy to see how everyone commiting to dev is a big problem in a large enough team so typically minor branches will be utilized. Each person will get their own named branch (e.g. johns_branch) which John will work on. At major milestones of John's development (and when his code is stable) he should commit to his branch and merge it into dev. To pick up other's changes and update the rest of his project to reflect other's changes John should merge the dev branch into his named branch.

## General Best Practice for Commits

Blindly commiting all changes you've made since the last commit is one of the easiest ways to create clutter in the codebase. A best practice for avoiding this is to review all affected files before staging and commiting the changes. If something doesnt look right then it probably isn't. As a quick rule of thumb any directories beginning with a "." will usually be files for local use only like:

- .obsidian/  (A directory that hold local data about the user's obsidian session)
- .vs/ (A drectory that holds details of the current visual studio session)

These folders do not need to be added to version control. If you have a piece of software that you use regularly that creates folders like this it would be wise to add the folders to the project's .gitignore so they do not need to be manually excluded each time.

It is a very standard thing to unstage indiviual files to avoid this and reviewing all affected files in a commit can avoid accidentaly making catestrophic changes to the repository.

## Merge Conflicts

It is important to note that when branching teams should still communicate about what files they are working on since merge conflicts in more complicated filetypes can be complicated to resolve. A best practice to avoid this is to not have any two members of the team working on the same file in seperate branches. In the event that both need to work on a central file like main or edit a central data file like a main menu or map one should do their work first and merge to dev then the other merge those changes to their own branch to begin working.

## Merging to dev

To merge your personal branch to dev just follow these simple steps:

- Make a final commit to his own named branch
- Push to origin
- Switch to the dev branch
- Pull the most recent version of the dev branch
- Merge personal branch into dev
- Push to origin
- Switch back to personal branch
- Continue working

## Merging to named Branch

To merge dev to your personal branch just follow these simple steps:

- Commit all changes to you personal branch
- Swicth to dev branch
- Pull the most recent version of the dev branch
- Switch back to your personal branch
- Merge dev into personal
- Push to origin
- Continue working
