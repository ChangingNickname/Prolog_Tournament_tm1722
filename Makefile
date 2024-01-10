# Provides targets to make skeleton repository

repo       = .git
ignore     = .gitignore
ignore_src = ignore_patterns.txt
skeleton   = tournament.pl
support    = support.pl
addfiles   = $(ignore) $(skeleton) $(support)

.PHONY: clean

repo: clean $(repo)

$(repo): $(ignore_src) $(skeleton) $(support)
	if [ -f $(ignore) ]; then \
	  cp --preserve=all $(ignore) $(ignore)-old; \
	fi
	cp $(ignore_src) $(ignore)
	git init
	git add $(addfiles)
	git commit -m "Initial commit."
	if [ -f $(ignore)-old ]; then \
	  cp --preserve=all $(ignore)-old $(ignore); \
	  rm -f $(ignore)-old; \
	else \
	  rm $(ignore); \
	fi


clean:
	rm -rf $(repo)

