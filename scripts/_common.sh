#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_redmine_ruby_install() {
    pushd "$install_dir"
        ynh_exec_as_app RAILS_ENV=production bundle config set --local path 'bin/bundle'
        ynh_hide_warnings ynh_exec_as_app RAILS_ENV=production bundle config set --local without 'development test rmagick'
        ynh_hide_warnings ynh_exec_as_app RAILS_ENV=production bundle install
    popd
}
