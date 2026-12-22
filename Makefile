.PHONY: auth
auth:
	@gcloud auth application-default login

.PHONY: lint
lint:
	@terraform fmt -check
	@terraform validate

.PHONY: fmt
fmt:
	@terraform fmt -recursive