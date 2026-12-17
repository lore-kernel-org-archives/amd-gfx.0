Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF90606A320
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFoQ+iuQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34B3510E3AA;
	Thu, 17 Dec 2026 05:47:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D597710E39A;
 Thu, 17 Dec 2026 05:47:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E4D60612AF;
 Thu, 17 Dec 2026 05:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74DCF1F0156F;
 Thu, 17 Dec 2026 05:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486431;
 bh=5mEpAhD53oxVNiNW3QDJZn28WmQGvW0r38ID8DGN0+g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NFoQ+iuQ9xqvA71qD0tdS0P66Jp+rzsGNJvdU7O7mMeYzVeVKJewfDGiT37KYJ+O2
 Wud85eHJWleGXFxI4Avn4V5H4rgq3K9SWQUqP7XxUrLO2yKrNuD+lAFutaH/qk8Q2O
 5WkFfXelCNzTQUdS7mtZOq41MGT8rQrvLIllQbS0pE3BKEHdyhBLkv3JcycPwK6I0x
 EqBfI2h762gi8FKBvyh8Hr1MP3RWBztX3rzDctbxZkdXONsMieXGxsQyTOtvBMRYb8
 3lRM+ymW9lSnMijMmuSwtggCrhFPbtxmqRwiupGagK0pNwSSIRFT3/yE7w/cIw/B2d
 LqrIc0pdk5qMw==
Message-ID: <sashiko-outbox-274527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217052602.85177-1-8@tle.id.au>
References: <3cd7bef0-4ad2-4283-b4fa-a5277e476511@amd.com>
 <20261217052602.85177-1-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:10 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amdgpu: missing Signed-off-by trailer in commit message
- [High] drm/amdgpu: AB-BA PCI lock deadlock in
  amdgpu_device_bus_reset_on_init()
- [High] drm/amdgpu: unlocked bus list walk UAF in
  amdgpu_device_bus_reset_on_init()
- [High] drm/amdgpu: raw SBR bypasses PCIe and PowerNV hotplug slot
  reset masking
- [High] drm/amdgpu: SBR resets active sibling drivers without lock or
  quiescing
- [High] drm/amdgpu: SBR skips NO_BUS_RESET, CXL, and APU checks causing
  probe stalls
- [High] drm/amdgpu: SBR omits IOMMU/ATS prep, PCI_COMMAND disable, and
  child restore
- [High] drm/amdgpu: bus reset on init corrupts active sibling PCI
  functions
- [High] drm/amdgpu: failed SBR falls through to dead-link MMIO reset
  and skips post
- [Medium] drm/amdgpu: commit subject and body contradict the diff
- [Medium] drm/amdgpu: unchecked PM/PCI state errors in
  amdgpu_device_bus_reset_on_init()
- [Medium] drm/amdgpu: vi_reset_quirks GPUs always double-reset on boot
  after SBR
- [Medium] drm/amdgpu: unconditional SBR in amdgpu_device_init() breaks
  reset/post paths
--

commit 767968b022247486395993573dcc9dbcf3384f94
Author: Trung L=C3=AA <8@tle.id.au>

> drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
>
> On 12/16/26 23:25, Christian K=C3=B6nig wrote:
> > What the driver should do on re-load is to cleanly reset the ASIC before
> > doing anything else.
> >
> > If that doesn't work we can look into it, but not apply a hack like not
> > telling the HW to stop processing things.
>
> Hi Christian,
>
> Thanks for the review. Fair enough, please drop this patch.
>
> I went and looked at the reset on re-load. The driver already does one
> on my machine, and that is the part that fails. After a warm reboot
> nv_need_reset_on_init() returns true, so amdgpu_device_init() calls
> amdgpu_asic_reset(), and I get this:
>
>   amdgpu 0000:03:00.0: MODE1 reset
>   amdgpu 0000:03:00.0: GPU mode1 reset
>   amdgpu 0000:03:00.0: SMU: No response msg_reg: 2 resp_reg: 0
>   amdgpu 0000:03:00.0: GPU psp mode1 reset
>   amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, =
read: 30000 exp: 80000000
>   amdgpu 0000:03:00.0: [drm] psp is not working correctly before mode1 re=
set!
>   amdgpu 0000:03:00.0: GPU mode1 reset failed
>   amdgpu 0000:03:00.0: asic reset on init failed
>
> MODE1 needs either the SMU or the PSP to answer, and neither does once
> the previous kernel has sent PrepareMp1ForUnload at shutdown.
>
> So I tried a reset that does not need anything from the GPU: a secondary
> bus reset from the bridge above it, done before amdgpu_asic_reset(). If
> the GPU no longer says it needs a reset afterwards, I just let it post
> like on a cold boot. Otherwise the existing reset runs as before.
>
> That works here. Same machine as before (Raptor Blackbird, POWER9,
> OPAL/skiboot, RX 6600 XT, Fedora kernel 7.3.9-300.fc45), driver bound at
> shutdown every time:
>
>   amdgpu 0000:03:00.0: resetting the GPU through bridge 0000:02:00.0
>   amdgpu 0000:03:00.0: GPU posting now...
>   amdgpu 0000:03:00.0: SMU is initialized successfully!
>   [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1
>
>   - warm reboot, driver loaded from the initramfs as normal:  5 out of 5
>   - warm reboot, module loaded by hand after boot:            5 out of 5
>   - unbind then bind again, no reboot, HDA bound:             1 out of 1
>   - cold boot: no reset happens, nothing changes
>
> The diff is at the bottom, against 7.3.9. It is a prototype to show the
> idea, not something I am asking you to merge.
>
> A few things I ran into, which explain why it looks the way it does:
>
> 1. I could not use pci_reset_bus(). From probe it returns -EAGAIN,
>    because it wants the device lock and probe already has it. And
>    pci_reset_function() will not do a bus reset, since the GPU shares
>    the bus with its HDMI audio function. So I call
>    pci_bridge_secondary_bus_reset() on the upstream bridge directly and
>    save/restore the config space of both functions myself.
>
> 2. The audio function has to be kept quiet during the reset. My first
>    attempt did not do that and failed one time out of two:
>    snd_hda_intel runtime-resumed 03:00.1 in the middle of the reset,
>    found the device inaccessible, and EEH froze the slot. Holding a
>    runtime PM reference and the config access lock fixed it.
>
> 3. The bus reset has to go first. I also tried it as a fallback only
>    (amdgpu_asic_reset() first, bus reset if that fails). That time
>    amdgpu_asic_reset() returned 0, so the fallback never ran, and init
>    died a bit later:
>
>      amdgpu 0000:03:00.0: MODE1 reset
>      amdgpu 0000:03:00.0: GPU mode1 reset
>      amdgpu 0000:03:00.0: GPU psp mode1 reset
>      amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000fff=
f, read: 70000 exp: 80000000
>      amdgpu 0000:03:00.0: PSP create ring failed!
>      amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
>
>    After that, a bus reset does not bring the GPU back any more. The
>    link stays down ("Data Link Layer Link Active not set in 100 msec")
>    and I have to power cycle the machine. So on a GPU in this state the
>    MODE1 attempt makes things worse, whether it reports an error or not.
>
> Two questions before I clean this up into a real patch:
>
> - Is it OK for the driver to call pci_bridge_secondary_bus_reset()
>   itself, or is there a helper you would rather I use?
>
> - Right now it tries the bus reset whenever a reset on init is needed,
>   on any platform. I only have this one machine to test on. Would you
>   want it limited, e.g. only when the SMU does not respond, or only
>   where the firmware does not reset the slot on reboot?
>
> Thanks,
> Trung

[Severity: High]
The commit message is missing a Signed-off-by trailer, which is required
for merging under Documentation/process/submitting-patches.rst.

[Severity: Medium]
The commit subject and body contradict the diff: the subject describes
skipping MP1 unload at shutdown on PowerNV before SMU 13, and the body
is a mailing-list reply asking to drop that patch and describing the
diff as a prototype, whereas the diff adds an unconditional init-time
PCI secondary bus reset across all platforms.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 0195815776038..6ff1897235955 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -1175,6 +1175,67 @@ int amdgpu_device_resize_fb_bar(struct amdgpu_devi=
ce *adev)

[ ... ]

> +static int amdgpu_device_bus_reset_on_init(struct amdgpu_device *adev)
> +{
> +	struct pci_dev *pdev =3D adev->pdev;
> +	struct pci_dev *bridge =3D pci_upstream_bridge(pdev);
> +	struct pci_dev *dev;
> +	int r;
> +
> +	if (!bridge)
> +		return -ENOTTY;

[Severity: High]
Does checking only !bridge skip mandatory bus-reset safety checks?

Calling pci_bridge_secondary_bus_reset() directly bypasses
pci_bus_resettable(pdev->bus), so PCI_DEV_FLAGS_NO_BUS_RESET quirks on
the bridge or bus devices and cxl_sbr_masked() are ignored.  It also
omits checking AMD_IS_APU (reachable via soc15_need_reset_on_init()
before its AMD_IS_APU check) and does not verify that all devices on
pdev->bus share PCI_SLOT(pdev->devfn).

On bridges where secondary bus reset breaks link retraining or config
space access, pci_bridge_wait_for_secondary_bus() can also stall
synchronous PCI probe for up to 60 seconds (PCIE_RESET_READY_POLL_MS)
while holding pci_cfg_access_lock.

[ ... ]

> +	list_for_each_entry(dev, &pdev->bus->devices, bus_list) {
> +		if (dev !=3D pdev)
> +			pm_runtime_get_sync(&dev->dev);
> +		pci_cfg_access_lock(dev);
> +		pci_save_state(dev);
> +	}
> +	pci_cfg_access_lock(bridge);

[Severity: High]
Can this locking order cause an ABBA deadlock with PCI core resets or
AER error recovery?

amdgpu_device_bus_reset_on_init() runs during amdgpu_pci_probe() with
device_lock(&pdev->dev) already held, takes pci_cfg_access_lock(dev) on
the bus children, and then takes pci_cfg_access_lock(bridge).  PCI core
enforces top-down bridge-before-child locking in pci_reset_function()
and __pci_bus_lock():

CPU0                                    CPU1
----                                    ----
device_lock(&pdev->dev)  (probe)
                                        pci_dev_lock(bridge)
                                          pci_cfg_access_lock(bridge)
pci_cfg_access_lock(dev)
pci_cfg_access_lock(bridge)
                                        pci_dev_lock(dev)
                                          device_lock(&dev->dev)

 *** DEADLOCK ***

CPU0: amdgpu_pci_probe() -> amdgpu_device_init() ->
      amdgpu_device_bus_reset_on_init()
CPU1: pci_bus_error_reset() -> __pci_bus_lock()

Because pci_cfg_access_lock() uses a wait queue rather than a lockdep
class, both tasks hang uninterruptibly with no lockdep warning.  The
probe-held device_lock(&pdev->dev) cycle against pci_reset_function() or
pci_bus_error_reset() remains even if bridge locking is moved before the
child loop.

[Severity: High]
Can walking pdev->bus->devices here without pci_bus_sem,
pci_lock_rescan_remove(), or pci_dev_get() trigger a use-after-free?

Both loops traverse pdev->bus->devices across sleeping calls without
holding any bus list lock or pinning sibling devices, while PCI removal
unlinks and frees siblings under pci_bus_sem:

CPU0                                    CPU1
amdgpu_device_bus_reset_on_init()
  list_for_each_entry(dev, ...)
    pm_runtime_get_sync(&dev->dev)
                                        remove_store()
                                          pci_destroy_dev(dev)
                                            down_write(&pci_bus_sem)
                                            list_del(&dev->bus_list)
                                            up_write(&pci_bus_sem)
                                            put_device(&dev->dev)
  pci_cfg_access_lock(dev)  <-- use-after-free

Removing a sibling between the two loops also leaves its runtime PM
usage_count and dev->block_cfg_access permanently leaked, while adding a
device between the loops causes pci_restore_state() to write zeroed
saved_config_space[] into BARs and PCI_COMMAND, hit
WARN_ON(!dev->block_cfg_access), and underflow runtime PM usage_count.

[Severity: High]
Does this reset active sibling PCI drivers without holding their device
lock or notifying them?

Unlike pci_dev_save_and_disable(), this never acquires
device_lock(&dev->dev) on siblings and never calls
dev->driver->err_handler->reset_prepare() or reset_done().  Saving and
restoring config space without device_lock() races with sibling probe,
remove, and PM transitions over dev->saved_config_space and
dev->state_saved, and the secondary bus reset wipes internal hardware
state (such as HDA CORB/RIRB, xHCI rings, or MSI-X tables) that
pci_restore_state() cannot restore while bound drivers remain active.

[Severity: High]
Does this omit IOMMU/ATS preparation, PCI_COMMAND disabling, and
subordinate-bus restoration required around a secondary bus reset?

Unlike pci_reset_bus_function() and pci_dev_save_and_disable(), this
never calls pci_dev_reset_iommu_prepare() or pci_dev_reset_iommu_done(),
which violates PCIe ATS reset ordering when devices are attached to an
IOMMU with ATS enabled.  It also never writes PCI_COMMAND_INTX_DISABLE
to PCI_COMMAND before asserting the reset, leaving Bus Master DMA,
MMIO/IO decode, and interrupts active across the reset, and it does not
recurse into dev->subordinate, leaving any peer bridge's downstream
subtree with wiped BARs and disabled PCIe ACS.

[Severity: High]
Can calling pm_runtime_get_sync(&dev->dev) on a suspended snd_hda_intel
sibling trigger the same link-down fault this comment tries to prevent?

__azx_runtime_resume() re-initializes the HDA controller and queues
asynchronous pm_request_resume(hda_codec_dev(codec)) work, which can
issue MMIO or DMA during the secondary bus reset because
pci_cfg_access_lock() does not block in-kernel MMIO, DMA, or driver
callbacks.  For comparison, amdgpu_device_suspend_display_audio()
runtime-suspends and disables runtime PM on the audio sibling across
resets instead of waking it into D0.

[Severity: Medium]
What happens if pm_runtime_get_sync() or pci_save_state() fails, or a
driverless sibling is in D3?

Because pci_set_power_state(dev, PCI_D0) is never called before
pci_save_state(dev), a sibling in D3cold saves 0xffffffff into
saved_config_space[] and pci_restore_state() writes 0xffffffff back into
BARs and PCI_COMMAND, while a sibling in D3hot is left with
dev->current_state out of sync with hardware D0.  If pci_save_state()
fails with -ENOMEM after setting dev->state_saved =3D true, the error is
ignored and pci_restore_state() still runs on incomplete capability
state.

> +
> +	r =3D pci_bridge_secondary_bus_reset(bridge);
> +
> +	pci_cfg_access_unlock(bridge);
> +	list_for_each_entry(dev, &pdev->bus->devices, bus_list) {
> +		pci_restore_state(dev);
> +		pci_cfg_access_unlock(dev);
> +		if (dev !=3D pdev)
> +			pm_runtime_put(&dev->dev);
> +	}

[Severity: High]
Does calling pci_bridge_secondary_bus_reset() directly bypass PCIe and
PowerNV hotplug slot link-change masking?

Asserting a secondary bus reset drops Data Link Layer Link Active;
without going through pciehp_reset_slot() (pci_hp_ignore_link_change())
or pnv_php_reset_slot() (disable_irq() and clearing
PCI_EXP_SLTSTA_PDC | PCI_EXP_SLTSTA_DLLSC), a hotplug-capable port
interprets the link-down interrupt as a surprise removal and tears down
the GPU and sibling devices mid-probe.

[ ... ]

> @@ -4048,6 +4109,15 @@ int amdgpu_device_init(struct amdgpu_device *adev,
>  			amdgpu_set_init_level(adev,
>  					      AMDGPU_INIT_LEVEL_MINIMAL_XGMI);
>  		} else {
> +			/*
> +			 * Try a reset that does not depend on the SMU or the
> +			 * PSP first. If the GPU no longer reports itself as
> +			 * initialised afterwards, it only needs posting.
> +			 */
> +			r =3D amdgpu_device_bus_reset_on_init(adev);
> +			if (!r && !amdgpu_asic_need_reset_on_init(adev)) {
> +				adev->has_hw_reset =3D true;
> +			} else {
>  				tmp =3D amdgpu_reset_method;
>  				/* It should do a default reset when loading or reloading the driver,
>  				 * regardless of the module parameter reset_method.
> @@ -4055,6 +4125,7 @@ int amdgpu_device_init(struct amdgpu_device *adev,
>  				amdgpu_reset_method =3D AMD_RESET_METHOD_NONE;
>  				r =3D amdgpu_asic_reset(adev);
>  				amdgpu_reset_method =3D tmp;
> +			}
>  		}

[Severity: High]
Does a failed secondary bus reset fall through to MMIO-based
amdgpu_asic_reset() on a dead link, and is MMIO guaranteed ready
immediately after a successful bus reset?

pci_bridge_wait_for_secondary_bus() returns -ENOTTY when the link fails
to train (the same error returned for !bridge), yet
amdgpu_device_bus_reset_on_init() still runs pci_restore_state() on
unreachable devices and this branch falls through into
amdgpu_asic_reset() on an offline link, masking the reset failure.  Even
when the bus reset succeeds, amdgpu_asic_need_reset_on_init() reads MMIO
immediately without waiting for amdgpu_psp_wait_for_bootloader() or
get_memsize() !=3D 0xffffffff as amdgpu_device_mode1_reset() does, so a
transient 0xffffffff read in nv_need_reset_on_init() spuriously falls
back to amdgpu_asic_reset().  On AMDGPU_VBIOS_SKIP or
AMDGPU_VBIOS_OPTIONAL GPUs without adev->bios, amdgpu_device_need_post()
also returns false before consuming adev->has_hw_reset, skipping
amdgpu_device_asic_init() and its bootloader wait.

[Severity: Medium]
Will GPUs matched by vi_reset_quirks always reset twice on every boot?

vi_need_reset_on_init() returns true unconditionally by PCI ID for Apple
Radeon Pro 555X and 560X GPUs regardless of register state, so
!amdgpu_asic_need_reset_on_init(adev) is always false after the bus
reset and this falls through to run amdgpu_asic_reset() as well.

[Severity: Medium]
Does running a secondary bus reset unconditionally here break
initialization on single-GPU passthrough GC 9.4.3/9.4.4/9.5.0 GPUs
without VBIOS and single-GPU NPS-switch resets?

On AMDGPU_VBIOS_OPTIONAL passthrough GPUs with adev->bios =3D=3D NULL,
amdgpu_device_need_post() returns false before checking
adev->has_hw_reset, so amdgpu_device_asic_init() and its
amdgpu_psp_wait_for_bootloader() (psp_v13_0_wait_for_vmbx_ready()) wait
are skipped while adev->has_hw_reset remains stale.  On single-GPU dGPUs
requesting an NPS memory partition switch via
gmc_v9_0_need_reset_on_init(), the bus reset also runs before the
firmware-coordinated Mode1 reset and re-reads partition status before
PSP bootloader readiness.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217052602.8517=
7-1-8@tle.id.au?part=3D1
