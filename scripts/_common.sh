#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_redmine_ruby_install() {
    pushd "$install_dir"
        ynh_hide_warnings ynh_exec_as_app gem update --system --no-document
        ynh_hide_warnings ynh_exec_as_app gem install bundler --no-document
        ynh_hide_warnings ynh_exec_as_app bundle config set --local without 'development test rmagick'
        ynh_hide_warnings ynh_exec_as_app bundle install
    popd
}
