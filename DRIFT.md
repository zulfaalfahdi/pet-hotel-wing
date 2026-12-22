| What changed | How the plan showed it | Fix | Why |
| Turned off HTTPS-only on the wing storage account | Revert | I kept HTTPS required in the code so Terraform turns it back on. |
| Added cleaned_by tag to the wing resource group | Accept | I added the tag to main.tf because it is a harmless label I want to keep. |
| Created rg-parrot-palace-shed  manually | not shown | Adopt | I imported it with an import block so Terraform tracks it instead of leaving it outside. |
