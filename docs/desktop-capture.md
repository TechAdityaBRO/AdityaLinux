# Automated desktop capture

The **Boot Aditya Linux and capture desktop** GitHub Actions workflow downloads a published Aditya Linux ISO, boots it in QEMU using software emulation, and saves a screenshot from QEMU's virtual display framebuffer.

## When it runs

- Automatically after the **Build and publish Aditya Linux ISO** workflow completes successfully on `main`.
- Manually from **Actions → Boot Aditya Linux and capture desktop → Run workflow**. Optionally provide a release tag; leave it blank to use the latest release.

## Output

The run uploads an artifact named `aditya-linux-<tag>-vm-capture` containing:

- `aditya-linux-vm.png` — pixels captured from the running QEMU virtual machine, not generated concept art.
- `serial.log` and `qemu.log` — boot and emulator diagnostics, when available.
- `README.txt` — capture metadata and review note.

The workflow waits four minutes after QEMU starts to allow the live environment to autologin and start Hyprland, Waybar and the dock. It does not claim that the graphical session succeeded merely because QEMU produced an image: inspect the artifact and confirm that the desktop is visible before using it in the project README or website. If the image shows a boot menu, console, error, or blank screen, treat the run as a failed desktop test and fix the boot/session issue first.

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
