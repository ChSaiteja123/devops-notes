# Terraform example catalog

This catalog contains 50 standalone Terraform roots. Each numbered folder contains one `main.tf` and is intended to be run independently. The examples require Terraform 1.4 or newer and use only Terraform's built-in `terraform_data` resource: they do not configure cloud providers, create cloud infrastructure, or need cloud credentials.

Run an example from its own directory:

```powershell
Set-Location .\01-basic-resource
terraform init
terraform validate
terraform plan
```

Applying an example writes Terraform state in that example's directory. Keep state and saved plans private; do not commit generated state files. Remove local example state only after reviewing the directory and confirming it belongs to the practice exercise. These examples intentionally avoid provisioners and external side effects.

| Example folder | Concept |
|---|---|
| `01-basic-resource` | Built-in `terraform_data` resource and output |
| `02-input-variable` | String variable with a default |
| `03-typed-variable` | Typed number variable |
| `04-variable-validation` | Input validation |
| `05-local-values` | Reusable local values |
| `06-output-value` | Expose a resource result |
| `07-map-value` | Map input and lookup |
| `08-list-value` | List input |
| `09-set-value` | Set input and uniqueness |
| `10-list-for-expression` | Transform a list with a for expression |
| `11-map-for-expression` | Transform a map with a for expression |
| `12-conditional-expression` | Conditional expressions |
| `13-merge-maps` | Merge maps |
| `14-lookup-default` | Lookup with a fallback |
| `15-coalesce-values` | Select the first non-empty value |
| `16-string-interpolation` | Interpolate strings |
| `17-resource-input` | Pass structured input to a resource |
| `18-sensitive-variable` | Mark a throwaway input sensitive |
| `19-null-value` | Use null as an optional value |
| `20-object-type` | Object variable type |
| `21-tuple-type` | Tuple variable type |
| `22-count-meta-argument` | Create a fixed number of local resources |
| `23-for-each-meta-argument` | Create keyed local resources |
| `24-resource-reference` | Reference one resource from another |
| `25-explicit-dependency` | Declare an explicit dependency |
| `26-replace-triggers` | Replace local data when an input changes |
| `27-lifecycle-precondition` | Check a resource precondition |
| `28-lifecycle-postcondition` | Check a resource postcondition |
| `29-output-description` | Document outputs |
| `30-sensitive-output` | Mark a demonstration output sensitive |
| `31-function-length` | Use the length function |
| `32-function-join` | Join list values |
| `33-function-split` | Split a string |
| `34-function-upper` | Normalize text |
| `35-function-tostring` | Convert a value to a string |
| `36-function-tolist` | Convert a value to a list |
| `37-function-toset` | Convert a value to a set |
| `38-function-keys-values` | Read map keys and values |
| `39-function-flatten` | Flatten nested lists |
| `40-function-concat` | Concatenate lists |
| `41-function-contains` | Test list membership |
| `42-function-try` | Safely select a present object attribute |
| `43-function-can` | Check whether an expression is valid |
| `44-dynamic-block-alternative` | Build nested values with a for expression |
| `45-locals-composition` | Compose values from multiple locals |
| `46-resource-map-output` | Build an output map from keyed resources |
| `47-resource-list-output` | Build an output list from counted resources |
| `48-variable-null-default` | Optional variable with a null default |
| `49-validation-and-normalization` | Validate input and normalize with a local |
| `50-combined-review` | Combine variables, locals, resource, and output |

Use `terraform fmt -recursive` from the examples directory to format these files. Each catalog folder has its own state; initializing or applying one does not operate on the root example or any AWS example.
