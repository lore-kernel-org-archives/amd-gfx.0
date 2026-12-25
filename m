Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC3D606A320
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 00:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohs624fD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69A1E10E270;
	Fri, 25 Dec 2026 00:29:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B06910E270
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 00:29:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6460B4409D;
 Fri, 25 Dec 2026 00:29:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CBB1F000D9;
 Fri, 25 Dec 2026 00:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798158570;
 bh=ooDyQMakcATwofhvGIqIOvNyZMlcVjVGhijzzp+U1LI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ohs624fD+1RYHdnZq5PfW8CJSfkTImG0Gmz9g4h6H+AEnHj5z1c/CMwHBNzd7cvmJ
 XZybIWG1AZt7XBmRiOoUAxcgKZF/kVAa0z+Q35mt4d7QBipiJ0CnhGTEhSQXiZ1LO2
 zjKL8ltQX6sNyx8H9VVyEU8VRkl+CkSPikpcOxNEGLV56YJWPvpuLY5QhwPqzi2eBG
 hrhyKDB2NSmZTObquZvDx1fwxBvfUISQKVs5wNlAMy7FJrI7Kom1CmK4RdCxMz4srf
 vZqDdPP2nFUNvtGvDLI1ARU4Fqv1/P+mutcExbayI1GRdTMgE/9Gr/XBtbPFBFBB06
 Xk5CtTbjYSqdg==
Message-ID: <sashiko-outbox-287785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] PM: hibernate: Resume devices when the image cannot
 be saved
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261225001229.42119-1-8@tle.id.au>
References: <20261225001229.42119-1-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:29:29 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] PM: hibernate: duplicate restore() callbacks in
  hibernation_recover_devices()
- [High] PM: hibernate: hibernation_recover_devices() skips
  restore_early/noirq
- [Medium] PM: hibernate: synthetic poweroff/restore in
  hibernation_recover_devices()
- [Medium] PM: hibernate: missing platform_begin() in
  hibernation_recover_devices()
- [Medium] PM: hibernate: aborted poweroff leaves devices suspended in
  recovery
- [Medium] PM: hibernate: unsynchronized events_check_enabled write
  races with autosleep
- [Medium] PM: hibernate: unconditional poweroff/restore pass on failed
  swsusp_write()
- [Medium] PM: hibernate: recovery poweroff triggers irreversible wm831x
  PMIC shutdown
--

commit c05bfbf4253ef9605f62165093b37cf29ce1eb7f
Author: Trung L=C3=AA <8@tle.id.au>

PM: hibernate: Resume devices when the image cannot be saved

This commit adds hibernation_recover_devices() to run a PMSG_HIBERNATE
poweroff pass followed by PMSG_RESTORE when swsusp_write() fails in
hibernate(), so drivers that deferred resuming in ->thaw() are resumed
before tasks are thawed.

> diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
> index e365e440cd529..c8dcd25791a17 100644
> --- a/kernel/power/hibernate.c
> +++ b/kernel/power/hibernate.c
> @@ -762,6 +762,37 @@ static int load_image_and_restore(void)

[ ... ]

> +static void hibernation_recover_devices(void)
> +{
> +	int error;
> +
> +	pr_info("Image not saved, resuming devices\n");
> +
> +	/* Do not let a wakeup event recorded earlier abort the pass. */
> +	events_check_enabled =3D false;
> +	pm_wakeup_clear(0);

[Severity: Medium]
Can this unlocked write to events_check_enabled race with autosleep and
let a wakeup check abort the recovery pass?

When hibernate() is entered via reboot(LINUX_REBOOT_CMD_SW_SUSPEND),
autosleep_lock is not held, and autosleep_wq is not freezable.  While
hibernation_recover_devices() runs, try_to_suspend() can re-enable
events_check_enabled before blocking on system_transition_mutex:

CPU0 (reboot syscall)              CPU1 (autosleep_wq)
hibernate()
  hibernation_recover_devices()
    events_check_enabled =3D false;
                                   try_to_suspend()
                                     mutex_lock(&autosleep_lock)
                                     pm_save_wakeup_count()
                                       raw_spin_lock_irqsave(&events_lock)
                                       events_check_enabled =3D true;
                                       raw_spin_unlock_irqrestore(...)
    dpm_suspend_start(...)
      pm_wakeup_pending()          <-- sees wakeup, aborts with -EBUSY

This also creates a data race with wakeup_source_report_event() reading
events_check_enabled from interrupt context.  Similarly, pm_wakeup_clear(0)
resets pm_abort_suspend outside wakeup_irq_lock, racing with
pm_system_irq_wakeup() incrementing pm_abort_suspend after releasing that
lock.

> +
> +	console_suspend_all();
> +	error =3D dpm_suspend_start(PMSG_HIBERNATE);

[Severity: Medium]
Does calling dpm_suspend_start(PMSG_HIBERNATE) here expose inconsistent
platform state to drivers?

hibernation_snapshot() has already called platform_end(), which resets
acpi_target_sleep_state to ACPI_STATE_S0 on ACPI systems, and
entering_platform_hibernation is still false.  During ->poweroff(), i915
and xe check acpi_target_system_state() < ACPI_STATE_S3 and misclassify
the pass as suspend-to-idle (passing PCI_D1 instead of PCI_D3cold to
intel_opregion_suspend()), ACPI PCI/device PM skips runtime-resuming
bridges and _DSW devices, and libata ignores ATA_FLAG_NO_HIBERNATE_SPINDOWN
and spins down drives unnecessarily.

[Severity: Medium]
Can running ->poweroff() on an abort path physically power off systems
with a wm831x PMIC?

Both wm831x_pm_ops and wm831x_spi_pm implement .poweroff via
wm831x_device_shutdown() with no .restore callback.  When soft_shutdown is
enabled (as on mach-crag6410), wm831x_device_shutdown() clears
WM831X_CHIP_ON and cuts power to the running system when hibernation is
supposed to abort and resume.

> +	if (error)
> +		pr_err("Some devices may not have been resumed: %d\n", error);
> +	dpm_resume_end(PMSG_RESTORE);
> +	console_resume_all();
> +}

[Severity: High]
Does jumping directly from dpm_suspend_start(PMSG_HIBERNATE) to
dpm_resume_end(PMSG_RESTORE) leave devices that resume in ->restore_early()
or ->restore_noirq() permanently suspended?

For example, sp_pci_pm_ops in drivers/crypto/ccp/sp-pci.c sets
.poweroff =3D sp_pci_suspend and .restore_early =3D sp_pci_restore with
.restore =3D NULL.  dpm_suspend_start(PMSG_HIBERNATE) runs ccp_dev_suspend(=
),
which sets ccp->suspending =3D 1 and suspends all queue kthreads, and
skipping dpm_resume_start(PMSG_RESTORE) means ccp_dev_resume() never runs,
permanently hanging all subsequent ccp_enqueue_cmd() requests.

The same asymmetry leaves SA11x0 MCP disabled (mcp_sa11x0_pm_ops only
restores in .restore_noirq) and skips pciehp_resume_noirq() on
runtime-suspended SMART_SUSPEND PCIe hotplug ports.

[Severity: High]
Will running PMSG_HIBERNATE followed by PMSG_RESTORE after PMSG_THAW
invoke ->restore() a second time on already-thawed devices?

device_suspend() sets dev->power.is_suspended =3D true even when a driver
has no .poweroff callback, so dpm_resume_end(PMSG_RESTORE) calls
->restore() on devices that already resumed in ->thaw():

- vmwgfx has .poweroff =3D NULL and maps both .thaw and .restore to
  vmw_pm_restore(), double-incrementing num_fifo_resources (causing all
  future vmw_pm_freeze() calls to fail with -EBUSY) and re-initializing
  the device without teardown.
- imx-uart has .poweroff =3D NULL and maps both .thaw and .restore to
  imx_uart_thaw(), causing an unbalanced clk_disable_unprepare() on
  sport->clk_ipg.
- nouveau and radeon skip pci_disable_device() in .poweroff while
  unconditionally calling pci_enable_device() in .restore, leaking
  pci_dev->enable_cnt on every failed image write.

[Severity: Medium]
Can an error or wakeup IRQ during dpm_suspend_start(PMSG_HIBERNATE) still
leave deferred devices suspended when tasks thaw?

If dpm_prepare(PMSG_HIBERNATE) fails, any unrelated device fails
->poweroff(), or a wakeup IRQ arrives during dpm_suspend(), dpm_suspend()
aborts and splices unvisited devices onto dpm_suspended_list with
is_suspended still false.  device_resume() then skips ->restore() for
those devices, leaving amdgpu suspended when thaw_processes() runs.

[ ... ]

> @@ -851,6 +882,8 @@ int hibernate(void)
>  				snapshot_test =3D true;
>  			else
>  				power_down();
> +		} else {
> +			hibernation_recover_devices();
>  		}

[Severity: Medium]
Should hibernation_recover_devices() run a full-system poweroff/restore
pass unconditionally here, including in HIBERNATION_SUSPEND mode?

amdgpu_pmops_thaw() already resumes the GPU when
pm_hibernation_mode_is_suspend() is true, so running a synthetic
PMSG_HIBERNATE/PMSG_RESTORE cycle in HIBERNATION_SUSPEND mode is redundant
while still resetting unrelated devices.  At the same time, other
post-snapshot abandonment paths (HIBERNATION_TEST_RESUME failures,
power_down() rollbacks, and /dev/snapshot aborts) remain uncovered; a
targeted pre-thaw recovery hook or notifier before thaw_processes() would
cover all of them without touching unrelated devices.

[Severity: Medium]
Does calling hibernation_recover_devices() unconditionally on every
swsusp_write() failure introduce an avoidable multi-second O(N_devices)
latency regression even when no driver deferred ->thaw()?

In addition to the global console_suspend_all() SRCU/flush barriers,
device_prepare() disables direct_complete for PMSG_HIBERNATE, causing
pci_pm_poweroff() to actively wake runtime-suspended PCI devices via
pm_runtime_resume() only to power them off and restore them again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225001229.4211=
9-1-8@tle.id.au?part=3D1
