package cmd

import "github.com/spf13/cobra"

var rootCmd = &cobra.Command{
	Use:           "kvmcli",
	Short:         "Declarative, kubectl-style CLI for KVM/libvirt",
	SilenceUsage:  true,
	SilenceErrors: true,
}

func init() {
	rootCmd.AddCommand(versionCmd)
}

func Execute() error {
	return rootCmd.Execute()
}
