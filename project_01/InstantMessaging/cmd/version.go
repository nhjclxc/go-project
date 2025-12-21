package cmd

import (
	"fmt"

	"InstantMessaging/pkg/version"
	"github.com/spf13/cobra"
)

// versionCmd 版本命令
var versionCmd = &cobra.Command{
	Use:   "version",
	Short: "显示版本信息",
	Long:  `显示 InstantMessaging 的版本信息，包括版本号、构建时间、Git 提交哈希等`,
	Run: func(cmd *cobra.Command, args []string) {
		versionInfo := version.GetVersion()
		fmt.Println(versionInfo.String())
	},
}

func init() {
	rootCmd.AddCommand(versionCmd)
}
