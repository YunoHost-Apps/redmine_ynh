#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_redmine_ruby_install() {
    pushd "$install_dir"
      #  ynh_hide_warnings ynh_exec_as_app gem update --system 3.4.22 --no-document
      #  ynh_hide_warnings ynh_exec_as_app gem install bundler passenger --no-document
        ynh_hide_warnings ynh_exec_as_app bundle config set --local without 'development test rmagick'
        ynh_hide_warnings ynh_exec_as_app bundle install
    popd
}
