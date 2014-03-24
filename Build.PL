#!/usr/bin/perl -w
#
# Gnatsweb - web front-end to GNATS
#
# Copyright 1998, 1999, 2001, 2003, 2010, 2014
# - The Free Software Foundation Inc.
#
# GNU Gnatsweb is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3, or (at your option)
# any later version.
#
# GNU Gnatsweb is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
# General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with Gnatsweb; see the file COPYING. If not, write to the Free
# Software Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA
# 02111-1307, USA.
#
# $Id: Build.PL,v 1.1 2014/03/24 09:49:52 relberger Exp $
#

use strict;
use warnings;
use Module::Build;
use File::Basename 'dirname';
use Cwd 'abs_path';
use Env;

my $dist = abs_path( dirname( __FILE__ ) . '/dist' );

my $build = Module::Build->new(
    module_name   => 'gnatsweb',
    dist_name     => 'GNU Gnatsweb',
    dist_version  => '4.1',
    dist_author   => 'GNU Gnatsweb Project',
    dist_abstract => 'GNU Gnatsweb Project',
    dest_dir      => $dist,
    install_base  => $dist,
    install_path  => { script => "$dist/app",
                       public => "$dist/app",
                       app    => "$dist/app"
    },
    script_files  => { 'script/gnatsweb.pl'   =>
                           'app/gnatsweb.pl',
                       'script/gnatsweb-site.pl' =>
                           'app/gnatsweb-site.pl',
                       'script/gnatsweb-site-example.pl' => 
                           'app/gnatzsweb-site-example.pl'
    },
    public_files  => { 'public/gnatsweb.html' => 'app/gnatsweb.html'
    },

# may need this later
#    etc_files     => { 'etc/gnatsweb.conf'        => 'etc/gnatsweb.conf'
#    }
);

# may need this later
#$build->add_build_element('etc');
$build->add_build_element('public');
$build->create_build_script();
