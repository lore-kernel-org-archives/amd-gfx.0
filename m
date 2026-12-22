Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F5F606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 23:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=malachi.au header.i=@malachi.au header.a=rsa-sha256 header.s=sig1 header.b=YQGeBJ6v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38E0510E62D;
	Tue, 22 Dec 2026 23:24:12 +0000 (UTC)
X-Greylist: delayed 379 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 23:24:05 UTC
Received: from outbound.st.icloud.com (st-2002d-snip4-11.eps.apple.com
 [57.103.78.123])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8C7C10F0EE
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 23:24:05 +0000 (UTC)
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-60-percent-6 (Postfix) with ESMTPS id
 AE1501800EF3; Tue, 22 Dec 2026 23:17:44 +0000 (UTC)
X-ICL-RepId: 01a2a00b-e817-7408-ade3-d32c12234e9f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=malachi.au; s=sig1;
 t=1797981465; x=1829517465; bh=SlyLYMs4X7RYaw1Fz4F6raRSxubyg9Bh/QTmPtFU8Hk=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=YQGeBJ6vj9p0SUZTpsNsdckKxf5v4NYis3l4hEVo5BxJ9htEt140DsdQFtqeJXIuefl+XPf9IMf6hXM7nm++keq+MuUUfAkkJh3Zz1k2ATf6th2R7ayKna/H3GWLXxO0W9ZL6JGLJKaaWhn+B//aepKee67Pa0Z97A7VFDuhIOSLs7c7ILg3Vd48/smWL+E9ffgfc30BPbUNjYY40KaaHombmDefvWpDvNyu3FGNpWlOK2coLfLCdbk0OCqMbrivLttHY5MdezZ+gDRfs1gQ+0kOOYjwyLzpe+XeDByBMWsS9Iq7gLlrfRAiIwpPzUF7LpQVYB2JelbtR5HZakCplg==
mail-alias-created-date: 1774139523779
Received: from cobalt.tail99c3e3.ts.net (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-60-percent-6 (Postfix) with ESMTPSA id
 AF2F81800BCC; Tue, 22 Dec 2026 23:17:43 +0000 (UTC)
From: Malachi Capela <dev@malachi.au>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
 Mario Limonciello <mario.limonciello@amd.com>,
 Yang Wang <kevinyang.wang@amd.com>, Malachi Capela <dev@malachi.au>,
 stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu/nv: reset dGPU on resume if it is still running
Date: Tue, 22 Dec 2026 18:17:08 -0500
Message-ID: <20261222231708.11941-1-dev@malachi.au>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: abr-UoHfYR67gNCC0grYCsKZY80z37Pk
X-Authority-Info-Out: v=2.4 cv=TbgDJhQh c=1 sm=1 tr=0 ts=6b2b0519
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=Vpj2fpR8UjNFLVzWsg5h:22 a=e5mUnYsNAAAA:8
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=Pxb5gYlSkRmNJSRH4p4A:9
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: abr-UoHfYR67gNCC0grYCsKZY80z37Pk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA3NiBTYWx0ZWRfX//6lrnj24s1P
 fu1UdUDfjVmU5t1xOm4vOXhQedpCH+UyyHPpZ0JHrj78WMAvtKDYgKSnuxbhL3TXcruSXKU3aWO
 5JdkdDFmZMuubrTi5UGgkNRVtALGA9I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA3NiBTYWx0ZWRfX4Z9ST/ZzddiT
 FfLcqrpKFJfGf7jeGlI0rVsTHRhcn2KTEdDcybAVa8N0huJ+/9FWfqAn+zD6y8/cHXtN5KmHPKD
 ClV0MZ3Hp3pN1SFtnKRUCObEVhIFPsl7mV+LrX4IwvGE9OWZXzr83iBrW+FnY0J3QbGX+b30RIC
 6BV5cP6Io1dKnZGF/OdLpdOGimGFsq0AkJbp+XWPs3tXqdGIwNWpCbjasFedCs+EBhcDiL0fEst
 D3vAnDxTLotJ6LI2MkaoLjkwBAquyYBKxMq5V2eRLFTsplKn0b6G/Q7dUzkRU1indIXNDcGmbmc
 h3x0W3LmjSJ6UL88OpEVIet41g95bmrsekwxfw8/EzWOoJhAsALc83j/G6WTNU=
X-JNJ: AAAAAAABGNhh9NK3z51j/p6V7a1NP3O5MUptDNhRCpKtjaehlQAWwdZIU5EW3RJv8ihol1
 2j1Ar7obJ9I/a1ddmzNH3cvZSXPalQCRzlsKvVLL5XRLbUwYv37FrRytBu5+lbja2W8tGR
 W1UaubkQPPFklSRR4tldnw3RR65JX2da1iZqmqSZ9ZLlR5iDqmDLe4md2Y3wyshI9qrHfy
 r7a3rsaahuac0O+yponpK/HahMhkHDC+mTGS2jPgvopRT2S5QScERyjSYVBAx3GR6Ogo6A
 h6YmO1l1RyeWrYhnDB7qdOjqVwm+Q4PmgcckUQS5aqlD6dgKDjSsaI5jwttSyeNCVrjfMn
 OQ9jOCa/ibedu30DcjCm77zAPi8rNVhZKbq0TkiE6sNmKJopw2CwxS6Yp2loPYdMEYpQb5
 sO6vUnfRHULcuEBriBFqfSgEjAUxBfEU/NkNjALTyKyVUV0XDSsONYuZi4gYRyw86Fpdt0
 /b0IwRP3LXn6vd5rms1/mdz5TNa/jobwaHGjgevPf6+96RnYZPGhBe+JJ/VNIouuzK7hRm
 wGhLfdjLbQjmDMQ0iahXK89cGElyF1u+jEhLT2PwlHsPnBdsdQjIbyHYCG5e8omWcafa/6
 kd48sfaMY9rUJ7F4COlT5hkSbLwWqHcrXzJ6Ylz3taPsJb4RbEs5x6m9jsyvBvGSW6MjwX
 Be3iM7KaT9b1hoUdGAX5Ede7WPSQN2B5cdVTirMTwy5lMgOKmRWvvBGB8385eWQzxTRQMV
 gftRzIm7rgp+Tc7gOWz760nk9n7gHl1zZLxwzMtVfg9/dh+WkaXyVnu4bg3fgAsGpqKl+b
 5REnDFeS0KpyFcBmKrh9sZeSzNKUwTBDCUP2ej6r4l5nyJTyBm3l0JfmBGPGeGbuIe7m9k
 50ty2B5HLoyfbJw7Lr7wSgJ/s0z4JS/xMGRPYVZi/gZ+phSiK35xgaQDNvDceSkbSoVs0d
 D4fE0NWXzQnut97qhFWMGUCHHUQFFev/k+kJ1kC1AXnyNUugIgVdWb7c+8a3GBlV/UVwfJ
 AqC1rALcucgyBqXacac6heHcwulZqPezBQJJOUXjVSrmYVZsJakULDkCzC2tqjI5cfXLmS
 dvrB5laJztlBL1jqm4oMr9jI0Fsl9vK/8zSCya+yzbwbP17Z3EMunTbVREJ381abwsMbjq
 DKlQV1NqavUqqTz/CyjOzwyavShv43fWzOJ1DSjyCSZCYdOQ/jYHrwj9kNhS3Ir3Tm6YQ7
 vSY=
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Navi 21 fails to resume when S3 entry is aborted by a key press. The
SMU stops responding, the rings time out and the display hangs until
the machine is powered off. Resume from s2idle fails with the same
errors:

  amdgpu: SMU: No response msg_reg: 36 resp_reg: 0
  amdgpu: RunDcBtc failed!
  amdgpu: resume of IP block <smu> failed -62

A dGPU is normally reset on S3 entry by amdgpu_pmops_suspend_noirq().
That reset is missed when S3 is aborted before the noirq phase. It is
also skipped for s2idle because amdgpu_acpi_should_gpu_reset() returns
false. If the card kept power, its firmware is still running when
resume sets up the SMU.

soc15, soc21 and soc24 already reset a dGPU on resume in this
situation. See commit 8b2be55f4d6c ("drm/amdgpu: Reset dGPU if suspend
got aborted") and commit aff079bdce65 ("drm/amdgpu/soc24: reset dGPU if
suspend got aborted"). nv does not.

Do the same in nv_common_resume() when the PSP sign of life register
shows that sOS is still alive. A resume after a completed noirq reset
or after a full S3 is unchanged.

On the tested card the reset clears ATOM_S7_ASIC_INIT_COMPLETE in BIOS
scratch register 7. Run asic_init after the reset to post the card
again. Without it the next aborted or s2idle resume stalled for about
10 seconds in testing.

Tested on a Navi 21. Navi 1x shares this code and is untested.

Claude Code was used to trace the origin of the errors and generate the
original patch, which was then cleaned up by hand.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6309
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6148
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/5620
Fixes: 887f75cfd0da ("drm/amdgpu: Ensure HDA function is suspended before ASIC reset")
Cc: stable@vger.kernel.org
Signed-off-by: Malachi Capela <dev@malachi.au>
---
Tested on one Navi 21, 1002:73bf, SMU firmware 58.91.0, in an Intel
Z690 desktop. The kernels were 7.3.9 and 7.4-rc7, both built with
clang. The 7.4-rc7 tree was a distribution kernel with its copy of the
unmerged smu 11.0.x patch described below removed and the
pci_set_master() change to the mode1 reset from 7.4 added. Overdrive
was enabled with ppfeaturemask=0xfff7ffff.

                                            7.3.9    7.4-rc7
  S3 aborted before noirq, pm_test=devices  7 of 7   5 of 5   reset
  S3 aborted by a real key press            1 of 1   not run  reset
  S3 aborted after noirq, pm_test=platform  4 of 4   4 of 4   no reset
    and pm_test=core
  s2idle with an RTC wake                   3 of 3   3 of 3   reset
  Full S3                                   4 of 4   3 of 3   no reset

Without the patch pm_test=devices failed on the only attempt on each
kernel. s2idle and a key press during S3 entry each failed on the only
attempt on 7.3.9 and were not tried on 7.4-rc7.

Not tested: Navi 1x, other Navi 2x cards, laptops, SR-IOV, XGMI,
hibernation, runtime suspend, a GPU under load, the default
ppfeaturemask, gcc builds.

amdgpu_dpm_is_baco_supported() returns 0 while in_s3 is set. Navi 1x
should therefore get a MODE1 reset here, as it does in suspend_noirq.

Issue 6148 is a report of the same s2idle failure on Navi 24. Issue
5620 has a report of the same errors with pm_test=devices on Navi 22,
where amdgpu.runpm=0 did not help.

Commit e6d737e50a16 ("drm/amd: Apply the suspend state guard to dGPUs")
blocks the s2idle attempt that follows an aborted S3. It does not help
when S3 is aborted before the noirq reset, because that resume already
fails. It does not help on systems that only use s2idle. 7.4-rc7
includes it and the failure above is with it applied. It still refused
s2idle after S3 with this patch.

The unmerged "drm/amd/pm: Fix SMU messages after system resume for smu
11.0.x" for issue 5620 takes another approach and tells the SMU to
unload on suspend. With only that patch the aborted S3 also recovered
here, 1 of 1. Users of a distribution kernel that carried it reported
that the noirq MODE1 reset then failed with "bad prerequisites" and S3
entry was aborted. A newer version posted in issue 6289 was reported to
fail the same way. This patch does not change the suspend path. The two
patches have not been tested together.
Link: https://github.com/CachyOS/linux-cachyos/issues/1195
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6289

Claude Code also wrote and ran the automated suspend and resume tests
above on the affected hardware, and aided in drafting the changelog. I
rewrote parts of the code by hand and have read all of it.

 drivers/gpu/drm/amd/amdgpu/nv.c | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/nv.c b/drivers/gpu/drm/amd/amdgpu/nv.c
index e9a1bd3f0..ea9ab13db 100644
--- a/drivers/gpu/drm/amd/amdgpu/nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/nv.c
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/suspend.h>
 
 #include <drm/amdgpu_drm.h>
 
@@ -987,8 +988,41 @@ static int nv_common_suspend(struct amdgpu_ip_block *ip_block)
 	return nv_common_hw_fini(ip_block);
 }
 
+/*
+ * A normal S3 entry resets the ASIC in the noirq phase. That reset is skipped
+ * if suspend is aborted earlier, and on suspend-to-idle. If the ASIC also kept
+ * power, the old firmware is still running and the SMU stops responding while
+ * it is set up again.
+ */
+static bool nv_need_reset_on_resume(struct amdgpu_device *adev)
+{
+	if (amdgpu_sriov_vf(adev))
+		return false;
+
+	/* in_s3 is also set for dGPUs on suspend-to-idle */
+	if (!adev->in_s3 || pm_resume_via_firmware())
+		return false;
+
+	return nv_need_reset_on_init(adev);
+}
+
 static int nv_common_resume(struct amdgpu_ip_block *ip_block)
 {
+	struct amdgpu_device *adev = ip_block->adev;
+	int r;
+
+	if (nv_need_reset_on_resume(adev)) {
+		dev_info(adev->dev, "ASIC still running after suspend, resetting\n");
+		r = nv_asic_reset(adev);
+		if (r)
+			return r;
+
+		/* The reset clears the posted state, so post the ASIC again */
+		r = amdgpu_atom_asic_init(adev->mode_info.atom_context);
+		if (r)
+			return r;
+	}
+
 	return nv_common_hw_init(ip_block);
 }
 

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

