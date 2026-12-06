OPTS_simplemq-cli = -asset simplemq-cli

update/%.rb:
	maltmill $(OPTS_$*) -w $*.rb

create/%:
	maltmill new -w fujiwara/$*

update-all:
	for file in $(shell grep -l linux *.rb); do \
		echo "Updating $$file"; \
		$(MAKE) update/$${file}; \
	done

# Homebrew no longer installs formulae from file paths, so copy the formula
# into a temporary local tap and install it from there. The tap and the trust
# entry added by the install are removed afterwards.
TEST_TAP = fujiwara/tap-test
TEST_TAP_DIR = $(shell brew --repository)/Library/Taps/fujiwara/homebrew-tap-test

test/%.rb:
	mkdir -p $(TEST_TAP_DIR)
	cp $*.rb $(TEST_TAP_DIR)/
	HOMEBREW_DEVELOPER=true brew install --formula --build-from-source $(TEST_TAP)/$*; \
		rc=$$?; rm -rf $(TEST_TAP_DIR); brew untrust --formula $(TEST_TAP)/$* >/dev/null 2>&1; exit $$rc
