# Switch Bedrock Friend-Bot Setup

A small Android/Termux setup helper for running [MCXboxBroadcast](https://github.com/MCXboxBroadcast/Broadcaster), so a Bedrock server can appear as a joinable Xbox Live friend session. This is intended for Nintendo Switch players using Minecraft Bedrock.

**This repository is a setup helper, not a replacement implementation of MCXboxBroadcast.** The broadcaster is downloaded from its official release page.

## What this does

MCXboxBroadcast advertises an already-running Bedrock/Geyser server as a joinable session to friends of the Microsoft/Xbox account you authenticate. On Switch, add that account as an Xbox friend, then look for it in Minecraft's Friends tab.

It does **not** host the Minecraft world, create a public IP, or open router ports.

## Before starting

You need:

- An already-working Bedrock server reachable from the internet.
- A public hostname or IP and the Bedrock UDP port players normally use.
- If your server is Java Edition, Geyser must already be installed and working so Bedrock clients can join.
- An Android device with Termux and a Java 21 runtime.

FreeDNS only maps a hostname to an IP address. It does not provide hosting, port forwarding, or a public IP. Your router/network must allow the Bedrock UDP port through. Some mobile networks use carrier-grade NAT, which can prevent direct inbound connections.

## Android setup

1. Install Termux from its official F-Droid or GitHub distribution. Open it.
2. Install Java and curl:

   ```sh
   pkg update
   pkg install openjdk-21 curl
   ```

3. Download this repository's `setup-termux.sh` and run it from the folder where you saved it:

   ```sh
   chmod +x setup-termux.sh
   ./setup-termux.sh
   ```

4. The script downloads the official standalone JAR into `~/mcxboxbroadcast` and starts it.
5. On first launch, follow the Microsoft device-login prompt shown in Termux. Enter the displayed code only on Microsoft's official device login page. Never paste passwords, recovery codes, or tokens into chat.
6. After the first launch, edit the generated `config.yml` in `~/mcxboxbroadcast`. Set the advertised server address and port to the same public hostname/IP and Bedrock port that players use. Keep the other generated settings unless you know why they need changing.
7. Restart the broadcaster after saving the config.

The exact config layout can change between broadcaster releases. Let the official program generate its own config rather than copying an old template.

## Nintendo Switch

1. Add the broadcaster account's Xbox gamertag as a friend.
2. Open Minecraft on Switch and sign in to the Microsoft account you use for multiplayer.
3. Open **Play → Friends** and look for the broadcaster's joinable session.
4. Select it to join.

The broadcaster must be running, the Minecraft server must be online, and your Microsoft/Xbox privacy settings must allow multiplayer and joining friends. Switch online/multiplayer requirements still apply.

## Important notes

- The upstream MCXboxBroadcast project warns that it emulates some client behavior and may be against Xbox/Microsoft terms. Use is at your own risk. Consider using a separate account that has no purchases or personal information attached.
- Do not share the Microsoft device code, authentication cache, or generated config folder. Those may grant access to the broadcaster account.
- Android may stop Termux in the background. Keep Termux allowed to run without battery restrictions if you want the broadcaster to stay online.
- This method is not guaranteed to work on every network or console setup. Test ordinary Bedrock connectivity first.

## Official project

- [MCXboxBroadcast/Broadcaster](https://github.com/MCXboxBroadcast/Broadcaster)
- [Official releases](https://github.com/MCXboxBroadcast/Broadcaster/releases)
