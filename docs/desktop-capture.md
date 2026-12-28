# Automated desktop capture

The **Boot Aditya Linux and capture desktop** workflow downloads the newest published Aditya Linux release that actually contains an ISO, boots it in QEMU using software emulation, and saves a screenshot from QEMU's virtual framebuffer.

## When it runs

- Automatically after the **Build and publish Aditya Linux ISO** workflow completes successfully on `main`.
- Manually from **Actions → Boot Aditya Linux and capture desktop → Run workflow**. No inputs are required.

## Release selection

The workflow does not construct a release tag from an Actions run number and does not accept a free-form tag input. It checks up to the latest 30 non-draft, non-prerelease releases and selects the newest one with an attached `.iso` asset. This avoids guessed tags and incorrect text being treated as a release tag.

## Output

The run uploads an artifact named `aditya-linux-<tag>-vm-capture` containing:

- `aditya-linux-vm.png` — pixels captured from the running QEMU virtual machine, not generated concept art.
- `serial.log` and `qemu.log` — boot and emulator diagnostics, when available.
- `README.txt` — capture metadata and review note.

The workflow waits four minutes after QEMU starts. A screenshot being generated is not proof that Hyprland reached the desktop: inspect the image and logs. If it shows a boot menu, console, error, or blank screen, treat that as a failed desktop test and fix the guest boot/session separately before publishing the image.

## Local reproduction

On an x86_64 Linux host with QEMU, `socat`, and ImageMagick installed:

```sh
qemu-system-x86_64 \
  -machine q35 -accel tcg,thread=multi -cpu max -smp 4 -m 5G \
  -vga virtio -display vnc=127.0.0.1:1 \
  -cdrom AdityaLinux.iso -boot order=d \
  -monitor unix:/tmp/aditya-qemu-monitor.sock,server,nowait \
  -no-reboot -no-shutdown
```

After the live desktop has had time to start, capture the VM framebuffer:

```sh
printf 'screendump /tmp/aditya-linux-live.ppm\\n' | socat -T 10 - UNIX-CONNECT:/tmp/aditya-qemu-monitor.sock
convert /tmp/aditya-linux-live.ppm /tmp/aditya-linux-live.png
```

This is a virtual hardware smoke test, not a substitute for testing on physical GPUs, laptops, or other hardware.
