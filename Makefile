.PHONY: precommit compile fmt-check test dialyzer

## Run before committing: formatting check, unit tests and dialyzer.
precommit: fmt-check test dialyzer

compile:
	rebar3 compile

fmt-check:
	rebar3 fmt --check

test:
	rebar3 eunit --cover

## providers and erlware_commons live in the dialyzer profile (see rebar.config).
dialyzer:
	rebar3 as dialyzer dialyzer
