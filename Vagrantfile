# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  # Choisis une box Ubuntu LTS. Si 'bento/ubuntu-22.04' n'est pas disponible, remplace par 'generic/ubuntu2204' ou 'ubuntu/jammy64'
  config.vm.box = "bento/ubuntu-22.04"

  # Nom de VM
  config.vm.hostname = "jenkins-cicd"

  # Synced folder : le dossier courant (projet) sera monté dans /home/vagrant/projet
  config.vm.synced_folder ".", "/home/vagrant/projet", type: "virtualbox"

  # Forward ports : host:guest
  config.vm.network "forwarded_port", guest: 8080, host: 8080  # Jenkins UI
  config.vm.network "forwarded_port", guest: 8081, host: 8081  # site web (container)
  config.vm.network "forwarded_port", guest: 50000, host: 50000 # Jenkins agent

  # Plus de RAM/CPU si tu veux
  config.vm.provider "virtualbox" do |vb|
    vb.memory = "4096"
    vb.cpus = 2
  end

  # Provisioning via script shell (on crée provision.sh)
  config.vm.provision "shell", path: "provision.sh", privileged: true
end
