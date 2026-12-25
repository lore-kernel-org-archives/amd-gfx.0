Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DF9606A684
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 11:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIsOuWPN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB6CC10E079;
	Fri, 25 Dec 2026 11:19:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43E6410E079;
 Fri, 25 Dec 2026 11:19:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4704960D33;
 Fri, 25 Dec 2026 11:19:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28CF1F000DB;
 Fri, 25 Dec 2026 11:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798197570;
 bh=u90lkj/Hv3hKAma+wn/xn3x6qm5C64Cv5UNYQrc3314=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RIsOuWPNZ/TndXNYSH1CqrzHS0GFl1vyEBxh5GFUARzXERK4OO/F00aCCB5NJAnLw
 piuF2Fbs/MVRcBwlUh/HG28yP6Vzy3xT6aGfqKix12LTt9wBdPGgSDNMSvoJZ6N0FB
 Qu2dQMkzC23Ww9vsxIx+BXi11Hvodry028/C2t0cERF6V3rHEQPVUosEuDKt0IU3Re
 +w/8SGNWSPJIixJOar3YWGCluQnCKmWTmbBO3D5mA6zFlNtP/xMORTuVPKe7bZleRO
 iRnUUXWZsB1CLkDgrc/3SYudmpp2t/skQ32FEtYFkglFTPvsi0t2ORywNS4JLioQSR
 CIsbCfTIzvNqA==
Message-ID: <sashiko-outbox-288187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: Make the freeze-time reset decision
 independent of ACPI
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225110847.37243-3-8@tle.id.au>
References: <20261225110847.37243-1-8@tle.id.au>
 <20261225110847.37243-3-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 11:19:29 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amdgpu: commit message misattributes
  amdgpu_acpi_should_gpu_reset() origin
- [Low] drm/amdgpu: missing Fixes trailer for freeze-time reset
  regression
--

commit bee3ffa27623f0f26929bd4499f30ef3308863ec
Author: Trung L=C3=AA <8@tle.id.au>

> drm/amdgpu: Make the freeze-time reset decision independent of ACPI
>
> amdgpu_pmops_freeze() suspends the device and then resets it if
> amdgpu_acpi_should_gpu_reset() returns true. Without CONFIG_ACPI that
> function is a stub returning false, so the device is never reset there,
> although nothing in the function uses ACPI: the one ACPI helper it
> calls, amdgpu_acpi_is_s3_active(), has a stub of its own.
>
> On a POWER9 PowerNV machine (no ACPI) with a Radeon RX 6600 XT (Navi 23)
> the restore of a pm_test "devices" hibernation cycle then fails:
>
>   amdgpu 0000:03:00.0: SMU is resuming...
>   [...]
>   amdgpu 0000:03:00.0: SMU: No response msg_reg: 36 resp_reg: 0
>   in params:00000000
>   amdgpu 0000:03:00.0: RunDcBtc failed!
>   amdgpu 0000:03:00.0: Failed to setup smc hw!
>   amdgpu 0000:03:00.0: resume of IP block <smu> failed -62
>   amdgpu 0000:03:00.0: amdgpu_device_ip_resume failed (-62).
>   amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_restore returns -62
>
> After that EEH freezes the PHB, the driver reports "device lost from
> bus!" and GPU recovery fails with -19.
>
> Move the function next to its two callers in amdgpu_drv.c, name it
> amdgpu_should_gpu_reset() and drop the stub. With CONFIG_ACPI the code
> is the same as before.
>
> Without CONFIG_ACPI:
>
>  - Everything that uses the freeze callback (hibernation, including the
>    kernel that loads the image, kexec jump and Xen suspend) now resets
>    the device after suspending it, except for APUs with IMU and SR-IOV
>    VFs, as with ACPI. This applies to every discrete GPU the driver
>    supports, and a reset that fails makes the freeze fail.
>  - System suspend: no change, given the previous patch. in_s0ix and
>    in_s3 are never set, so amdgpu_pmops_suspend_noirq() returns before
>    the reset decision.
>
> The freeze callback reset the device unconditionally until commit
> b589626674de ("drm/amdgpu: skip ASIC reset for APUs when go to S4"),
> which introduced the helper and its stub, so for discrete GPUs this
> restores what kernels without CONFIG_ACPI did before that commit. The
> ASIC reset code itself (si.c, cik.c, vi.c, soc15.c, nv.c, soc21.c,
> soc24.c, amdgpu_reset.c) makes no ACPI calls.

[Severity: Low]
Is this attribution accurate?  Commit b589626674de ("drm/amdgpu: skip
ASIC reset for APUs when go to S4") only started calling
amdgpu_acpi_should_gpu_reset() from amdgpu_pmops_freeze().

The helper and its !CONFIG_ACPI stub were introduced earlier in commit
0223e516470a ("drm/amd: Don't reset dGPUs if the system is going to
s2idle") and moved out of CONFIG_SUSPEND in commit aaee0ce460b9
("drm/amdgpu: reposition the gpu reset checking for reuse").

> This patch must not be applied without the previous one. On its own it
> would make system suspend on a kernel without CONFIG_ACPI reset a
> device that was not suspended and will not be resumed. For that reason
> it carries no Fixes: tag.
>
> Since commit 530694f54dd5 ("drm/amdgpu: do not resume device in thaw
> for normal hibernation") the device is not resumed in ->thaw() once a
> hibernation image has been created, and if the image then cannot be
> saved nothing resumes it. That problem exists on these systems already;
> after this patch the device has additionally been reset. It is being
> discussed separately:
> https://lore.kernel.org/r/20261225001229.42119-1-8@tle.id.au
>
> Tested on one machine, a Raptor Blackbird (POWER9, PowerNV) with v7.4.
> Hibernation on PowerNV is not in mainline; the test kernel carries
> work-in-progress patches for it.
>
> With both patches applied, five of five pm_test "devices" cycles and one
> hibernate, power off and resume cycle passed, with a working display
> afterwards. Without them, on the same kernel and machine, the first
> pm_test "devices" cycle failed as shown above.
>
> Not tested: any machine with ACPI, system suspend, APUs, kexec jump,
> Xen, or any GPU other than Navi 23.
>
> Signed-off-by: Trung L=C3=AA <8@tle.id.au>

[Severity: Low]
Since this fixes a regression, should it keep the Fixes: tag and use
Cc: <stable+noautosel@kernel.org> (per
Documentation/process/stable-kernel-rules.rst) to block standalone
automated backports without the previous patch?

  Fixes: b589626674de ("drm/amdgpu: skip ASIC reset for APUs when go to S4")
  Cc: <stable+noautosel@kernel.org> # depends on previous patch

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225110847.3724=
3-1-8@tle.id.au?part=3D2
