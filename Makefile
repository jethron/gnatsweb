# Makefile for gnatsweb
#
# $Id: Makefile,v 1.4 2001/09/08 23:54:16 yngves Exp $

INSTALL_CGI =	gnatsweb.pl \
		gnatsweb-site.pl
OTHER_FILES =	ChangeLog INSTALL Makefile README TODO \
		test.pl gnatsweb.html gnatsweb-site-sente.pl
INSTALL_ALL =	$(INSTALL_CGI) $(OTHER_FILES)
PERL =		perl

default:
	@echo "usage:"
	@echo
	@echo '    make test'
	@echo '    make install CGI_DIR=/home/httpd/cgi-bin'
	@echo
	@false

test:
	$(PERL) test.pl

install:
	if [ -z "$(CGI_DIR)" ]; then \
		echo 'The CGI_DIR macro is required:'; \
		echo ''; \
		echo '    make install CGI_DIR=/home/httpd/cgi-bin'; \
		echo ''; \
		exit 1; \
	else \
		tar -cf - $(INSTALL_CGI) \
			| (cd $(CGI_DIR); tar xvf -); \
	fi

#-----------------------------------------------------------------------------
# targets I use for development

# Extract the revision string from gnatsweb.pl into VERSION.
VERSION := $(shell $(PERL) -e '$$suppress_main=1; do "gnatsweb.pl"; print $$VERSION;')

# Hide certain site specific code from others.
REMOVE_PRIVATE_STUFF = $(PERL) -p -i -e 'undef $$_ if /EXCLUDE THIS LINE/;'

no-debug-statements:
	if egrep -s 'debug = 1' gnatsweb.pl; then \
		echo '*** get rid of those debugging stmts, bonehead ***'; \
		exit 1; \
	else :; \
	fi

tarball: no-debug-statements
	rm -rf gnatsweb-$(VERSION)
	mkdir gnatsweb-$(VERSION)
	tar -cvf - $(INSTALL_CGI) $(OTHER_FILES) \
		| (cd gnatsweb-$(VERSION); tar xf -)
	$(REMOVE_PRIVATE_STUFF) gnatsweb-$(VERSION)/gnatsweb-site-sente.pl
	tar -czf $$HOME/gnatsweb-$(VERSION).tar.gz gnatsweb-$(VERSION)
	rm -rf gnatsweb-$(VERSION)
	ncftpput -f ~/.ncftp/ftp.senteinc.com /public_ftp/gnatsweb \
		$$HOME/gnatsweb-$(VERSION).tar.gz
	@echo
	@echo release is at:
	@echo "  ftp://ftp.senteinc.com/gnatsweb/gnatsweb-$(VERSION).tar.gz"
	@echo

contrib: no-debug-statements test
	tar -cvf - $(INSTALL_CGI) $(OTHER_FILES) \
		| (cd $$HOME/src/gnats/contrib/gnatsweb; tar xf -)
	$(REMOVE_PRIVATE_STUFF) $$HOME/src/gnats/contrib/gnatsweb/gnatsweb-site-sente.pl

TAGS: $(INSTALL_CGI)
	etags $(INSTALL_CGI)

install-snapshot: TAGS no-debug-statements test
	# save old tag so we know what last worked
	cvs rcs -Npreviously_installed_at_sente:installed_at_sente .
	$(MAKE) install CGI_DIR=..
	# create new tag so we know what's installed locally
	cvs tag -F installed_at_sente

install-tarball: TAGS tarball
	zcat gnatsweb-$(VERSION).tar.gz | (cd ..; tar xvf -)

link:
	rm -f gnatsweb-site.pl
	ln -s gnatsweb-site-sente.pl gnatsweb-site.pl

.PHONY: t
t:
	$(MAKE) test USERNAME=$(LOGNAME) DATABASE=test



