![kvmcli: a declarative, kubectl-style CLI for KVM/libvirt](docs/images/banner.png)

# kvmcli

Describe your networks, storage pools and virtual machines in HCL files, then create them
on KVM/libvirt with one command. If you know `kubectl`, the commands will feel familiar.

> **Early development.** Only `kvmcli version` works today. The banner and the example
> below show where the project is going. See the [roadmap](#roadmap).

## The idea

```hcl
network "lab" {
  mode = "nat"
  cidr = "10.30.30.0/24"

  dhcp {
    start = "10.30.30.100"
    end   = "10.30.30.254"
  }
}

vm "web" {
  image   = "rocky-9.5"
  pool    = "homelab"
  network = "lab"
  cpu     = 2
  memory  = "2GiB"
  disk    = "20GiB"
}
```

```console
$ kvmcli apply -f lab/
network/lab created
vm/web created
```

The syntax may still change before it ships.

## Safe on a machine you already use

kvmcli is designed to share a hypervisor with VMs it didn't create:

- **It only changes what it owns.** Every VM and network it creates carries a marker in its
  libvirt metadata. It refuses to change or delete anything without one.
- **It never deletes your data.** Base images and pool directories stay on disk. Each VM
  gets its own copy-on-write disk on top of the image.

## Build

You need Go 1.27.2 or newer. The libvirt client is pure Go, so no C headers are needed.

```sh
make build        # builds ./kvmcli
./kvmcli version
```

| Command | Does |
| --- | --- |
| `make build` | Build `./kvmcli` |
| `make install` | Build, then copy it to `~/.local/bin` |
| `make test` | Run `go vet` and the unit tests (no libvirt needed) |
| `make clean` | Remove the binary |

## Roadmap

- [x] Command skeleton and `version`
- [ ] `get vms`: list the VMs in libvirt
- [ ] `start`, `stop` and `reboot`
- [ ] `apply` and `delete` for networks
- [ ] Storage pools and base images
- [ ] VMs created from an image
- [ ] Namespaces and labels
- [ ] References between resources, created in the right order
- [ ] `plan`: see what will change before applying it

The code that generates libvirt XML for networks and VMs is written and tested, but no
command uses it yet.

## Layout

| Folder | What it holds |
| --- | --- |
| `cmd/` | The commands |
| `internal/hypervisor/` | The libvirt connection and the ownership marker |
| `internal/resource/` | One package per resource: its spec and its libvirt XML |
| `docs/images/` | The banner. Edit `banner.svg`, then run `rsvg-convert banner.svg -o banner.png` |
