pdocs.args=--no-search -d markdown 
# pdocs.args=-d markdown --no-show-source
pdocs.theme_dir=docs/theme/pdoc/
pdocs.output_dir=docs/api
pdoc/%:
	@#
	@#
	set -x \
	&& ls ${pdocs.theme_dir} \
	&& export SITE_RELATIVE_URL=/${mkdocs.site_name} \
	&& pdoc ${*} ${pdocs.args} \
		-t ${pdocs.theme_dir} \
		-o ${pdocs.output_dir} \
		--logo "$${PDOCS_LOGO:-$${SITE_RELATIVE_URL}/img/logo.png}"
