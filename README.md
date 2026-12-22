# nemo-agent-validation

Agent lifecycle and validation using Nemo

## Components

- nemo gym
- openshell
- hermes
- agent skills
- nemo autofa
- agent router


## High Level Flow

- agent skill is selected and an agent "persona" is created in Git
- once merged to a pre-prod condition, the agent is then run through the nemo-gym
- outputs and traces are then used in autofa to resolve issues