# WSLでarduinoを開発するためのテンプレート

windows環境でWSLを使用してArduinoを開発するためのテンプレートです。
windows環境で、特にM5系列をbuildする場合あまりにも遅いため、WSLを使用することで開発環境を改善します。

## dependencies
- WSL2
- Ubuntu
- Arduino CLI
- VSCode
- VSCodeのArduino拡張機能など(extensions.json)
- usbipd(auto attachを使うと便利、というより使わないと面倒)

## 環境構築
WSLにUbuntuをインストールし、Arduino CLIをインストールします。
また、使用したいボードが使用できる状態にしてください。

usbipdを使用して、WSLとWindowsの間でUSBデバイスを共有します。

```sh
usbipd list
```

でBUS IDを確認しアタッチします。管理者権限が必要です。(今回は例として4-2を使用します。)

```sh
usbipd bind --busid 4-2
usbipd attach --wsl --busid 4-2 --auto-attach
```