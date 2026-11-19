.PHONY: init serve build test update clean

init:
	bundle install

serve:
	bundle exec jekyll serve --livereload

build:
	JEKYLL_ENV=production bundle exec jekyll build

# Needs `gem install html-proofer`; CI runs the same check on every push and PR.
test: build
	htmlproofer ./_site --disable-external

update:
	bundle update

clean:
	bundle exec jekyll clean
