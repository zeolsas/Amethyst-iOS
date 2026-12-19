Cadence 1.1.0-beta.6 for Minecraft 26.3
====================================

Native source and Java symbol inventory from zeolsas/Cadence f33089e49c0b2a662f2fa4cf73fada1d9400cc5c. Modified for iOS display timing, hardware reporting, and Metal formats. The desktop GL overlay is disabled.

renderer.jar comes from the installed Cadence 1.1.0-beta.6 Fabric distribution with nested mods, helper and desktop binaries removed. The package step embeds the iOS library. Set CADENCE_JAR to the absolute path of renderer.jar for local builds. The ARM64 Test builds workflow does this automatically. Requires iOS 26 and Fabric 26.3 with Java 25. Do not install another Cadence mod in the profile.
