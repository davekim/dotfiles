#!/usr/bin/env ruby
require 'fileutils'

working_dir = File.expand_path(File.dirname(__FILE__))
home_dir = File.expand_path("~")

DOTFILES = %w[gitconfig tmux.conf zshrc].freeze

DOTFILES.each do |name|
  filename = File.join(working_dir, name)
  sym_link = File.join(home_dir, ".#{name}")

  FileUtils.rm sym_link if File.symlink?(sym_link) || File.exist?(sym_link)
  FileUtils.ln_s filename, sym_link
end

# Rex reads its config from ~/.config/rex/init.lua rather than a home dotfile
rex_link = File.join(home_dir, ".config", "rex", "init.lua")
FileUtils.mkdir_p File.dirname(rex_link)
FileUtils.rm rex_link if File.symlink?(rex_link) || File.exist?(rex_link)
FileUtils.ln_s File.join(working_dir, "rex", "init.lua"), rex_link

# Use the tracked git hooks in hooks/ (this repo only)
system("git", "-C", working_dir, "config", "core.hooksPath", "hooks")
