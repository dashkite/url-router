# Testing

## Testing Approach

The url-router library employs a data-driven testing approach. 
The test suite utilizes the `@dashkite/amen` testing framework alongside `@dashkite/assert` for verifications.
Test scenarios are defined externally in a YAML file (`scenarios.yaml`), which separates the test data from the test logic.
The suite programmatically iterates over these defined scenarios, covering both passing and failing matches, ensuring that the router correctly handles path segments, query parameters, and invalid routes.

## Running Tests

To invoke the test suite, run the following command:

```bash
npx genie test
```
