# Recovering Lab B (pet-hotel-wing)

Your Cloud Shell session lost your files and your state. These files rebuild the wing.
Read every line of the .tf files: you will walk through them in your Gate 3 1:1.

## 1. Put the files in Cloud Shell

Cloud Shell toolbar: Manage files -> Upload -> choose pet-hotel-wing.zip

```bash
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
mkdir -p ~/pet-hotel-wing && cd ~/pet-hotel-wing
unzip -o ~/pet-hotel-wing.zip
ls -a
```

Open terraform.tfvars (`code terraform.tfvars`) and put back YOUR wing name and guests.

## 2. Remove the old wing (its state is lost, so Terraform can't manage it)

Everything in it was made by Terraform, so nothing of value is lost.

```bash
az group list -o table
az group delete -n rg-<your-wing> --yes     # only your OLD wing group, not rg-annex-...
```

## 3. Build it again

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply          # type yes  -> Screenshot 1 (end of apply with outputs)
terraform output website_url   # open it -> Screenshot 2 (website)
```

If the page says 404, wait a minute and refresh.

## 4. Screenshot 3

Add one more guest in terraform.tfvars, then:

```bash
terraform plan           # -> Screenshot 3, and write one sentence about the symbol
```

## 5. GitHub

```bash
git init -b main
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git add .
git status               # no .tfstate, no .terraform/, no terraform.tfvars
git commit -m "Pet Hotel wing blueprint"
gh auth login            # GitHub.com, HTTPS, log in with a web browser
gh repo create pet-hotel-wing --private --source=. --remote=origin --push
```

Do the GitHub step straight away: Cloud Shell closes after 20 minutes idle.
Then `terraform destroy`.
