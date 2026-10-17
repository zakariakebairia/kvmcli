package cmd

import (
	"fmt"

	"github.com/spf13/cobra"
)

// Set by the Makefile with -ldflags.
var (
	Version   = "dev"
	Commit    = "none"
	BuildDate = "unknown"
)

var versionCmd = &cobra.Command{
	Use:   "version",
	Short: "Print the kvmcli version",
	Args:  cobra.NoArgs,
	Run: func(cmd *cobra.Command, _ []string) {
		fmt.Fprintf(cmd.OutOrStdout(), "kvmcli %s (%s, %s)\n", Version, Commit, BuildDate)
	},
}
