package hypervisor

import (
	"context"
	"fmt"
	"net/url"

	"github.com/digitalocean/go-libvirt"
)

// TODO: honour ctx (cancellation + 5s default timeout). go-libvirt's
// ConnectToURI takes no context, so this needs a goroutine + select on ctx.Done().
func Connect(ctx context.Context, uri string) (*libvirt.Libvirt, error) {
	u, err := url.Parse(uri)
	if err != nil {
		return nil, fmt.Errorf("invalid connection URI %q: %w", uri, err)
	}

	l, err := libvirt.ConnectToURI(u)
	if err != nil {
		// go-libvirt already says "failed to connect to libvirt".
		return nil, fmt.Errorf("%s: %w", uri, err)
	}
	return l, nil
}
