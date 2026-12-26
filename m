Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6A0606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 17:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=malachi.au header.i=@malachi.au header.a=rsa-sha256 header.s=sig1 header.b=WqwiJj9x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E53210E5E8;
	Sat, 26 Dec 2026 17:33:26 +0000 (UTC)
Received: from outbound.st.icloud.com (st-2002e-snip4-10.eps.apple.com
 [57.103.78.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F70810E5C2
 for <amd-gfx@lists.freedesktop.org>; Sat, 26 Dec 2026 17:33:19 +0000 (UTC)
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-100-percent-5 (Postfix) with ESMTPS id
 24DBE18026F8; Sat, 26 Dec 2026 17:33:14 +0000 (UTC)
X-ICL-RepId: 01a2b369-f37a-7423-ac6b-a17b3b8a78d2
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=malachi.au; s=sig1;
 t=1798306398; x=1829842398; bh=etbrVbHjZHbAs2fs7Zr6JJ40iopHJl4iXoYwmwHDJJg=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=WqwiJj9xU5+nnMkxiNTioyk4pwcVE2ePKwXlKAoQ4APGJHgjoQ7jWgzB1cfMi//nemGlSTNAAgW5zYSqlW3Z/+2ZHiwCGHLXue2u32MMzk3EvdWZmimRtWbmJzgM27y6SkM7XeJQRQ/3to+SbT0XnYerHPuquXc8uiIk/SJv2IJIGKbyXRpfCzaueAWnuJatzo1kDUo8BD7EYKdr6AedAwr3rqMvRtsS8HAegUL9b3mVdmvh3RRmUCyu64LWSFzJm8s2we/LSgYraf+v8JmtzwMYBe2R1dzMNbZVkFjcgnILH4gFrUAcMlaMpnChO8V+DcagtwXSzGU78OupP7LePg==
mail-alias-created-date: 1774139523779
Received: from cobalt.tail99c3e3.ts.net (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-100-percent-5 (Postfix) with ESMTPSA id
 D8B5518000B2; Sat, 26 Dec 2026 17:33:13 +0000 (UTC)
From: Malachi Capela <dev@malachi.au>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
 Mario Limonciello <mario.limonciello@amd.com>,
 Yang Wang <kevinyang.wang@amd.com>, Malachi Capela <dev@malachi.au>,
 stable@vger.kernel.org
Subject: [PATCH v2] drm/amdgpu/nv: reset dGPU on resume if it is still running
Date: Sat, 26 Dec 2026 12:32:51 -0500
Message-ID: <20261226173251.24188-1-dev@malachi.au>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA2OSBTYWx0ZWRfX3lgI+nTdRoI9
 op7+JIG+pQFrwBT3zuiJ94ldiMoKpcRAeGMp0Vd6mvYZDdDtU+zc8eZ0rbzo9F0gHxXLmeUBpdp
 QHq0zAboI94EuQBPktrZ8DIlduLcJOk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA2OSBTYWx0ZWRfX8lm/IPl6YusX
 PWgW5rX870O80AggVATMlBMeDNIVTxKR1VRF91vg0j4zBazwhTYX/1CD6uBsdb6DU0A8r8AHfbJ
 fySttBrIPqou50JxmpSn+FFQWc+ZGoCumgcIpA9agO61C/Pjl0miXSVOeRtJ+X4bsOMVtx9SOiU
 jrJYpsVJAG12W1puqE3ZmNB4nS7jej47IhrzkALEoU+eD+1ifU89mTXfwMlzpUgZsHhLx1IVDIg
 CGpGXKP9azeziv14s+WuS1qbsbKONcCq6NM3s6zKM5hHkU4t1M5aBhyGJJIJRSTvS3eUyp7S+LJ
 R8mFscONoQbq6MLL8V4XTuM8ALzkqm8exCfk0GEOR94IRTIqM34bQtQHaFiM6A=
X-Authority-Info-Out: v=2.4 cv=T6MZ3PKQ c=1 sm=1 tr=0 ts=6b2ffa5c
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=yaxh6YJ_awPas7vOTcGR:22 a=e5mUnYsNAAAA:8
 a=VwQbUJbxAAAA:8 a=NEAV23lmAAAA:8 a=jCcl3_ZLbwHsAmXa3bEA:9
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: oEMUjuLVQaW7Yv4tNcLaHOxSV2KeGFiE
X-Proofpoint-ORIG-GUID: oEMUjuLVQaW7Yv4tNcLaHOxSV2KeGFiE
X-JNJ: AAAAAAAB/wd+v7K2xmu1J3hQhmznni+rH4fzZTPHeewwdU4HDMOFHyhUgcbuV005mqte1i
 R5PoxOrcyne0bny1frSeCB0+B8Y9uhcS7B4ioyQnKilxBu6yghEi1DJ7klc0cR9sBjVOjN
 EIUvGq7FGPjxxzftRp2lyNDkL8E13bmiuJfZ75Mix81xlFTdWaA40H3C3W5eAIx0DJ4QgK
 m1iBZ+p1wO8sLEqP0mpt51WxKQq84IfJu7qNUJesykNiJVjPPMRh37oMgD5cEvgTWcd4BJ
 cMw+OdTsPHXPZFnLVlegJi5dWHLDPRyMfF6ZKhvVOea8ocm5oui1/ufjOzBPkf2gw2o/I0
 a3P1GNnXOTWV8cegk0C+zFd1lo79t6c01sWSrtw/IxziEGwQTDaZpICgCtTqBcJMjwUTcC
 2opDyp9KogsxFMvMOi5HkrJXZH+PRYJ8kHXcz6YmTEE1RVB6EVYY4dANHMxcGXEYntzLqZ
 eAbZjGLqyp1JOQ0PL2pQsQonDCMW26nXPcEWob5FtWvihvOqVh+es/mqYK+EEr9p3NLfGw
 j9obHglo9lkiRtcId/ahR2VnzfrBbMtrvJqlpw0Mu74ByCLb2lXpcq6y5PCD4s768QteQe
 4nohovVZoMikY5RW/1uP5JDBvDJ/sOAULH9F2t643jndCRYK6W3TjDYYy+DwuhSSnEWtn/
 oqj8VLraRaO0mqLRZCjoMvOxU1dUXKd6XYJ6Re3+LmjuFp2VQT8OQzmD/S+0Q96PkIIx7E
 mLzZAjVLvpxIt/29d4Wn5j1EyKRToqkbdvzwEaOT3GNGuZp7hSInqKBPiU+30rp01SS1tN
 vp+CLT1uiK3VbZUnTw4IjxfeZGz2GmHKoqgPc5HiE9bSFLrVTDTjedj+GxZADXs7zIyH/X
 8t1eSa4edtAnTmDCsYWbRNaBglfqCxLO/sBYlwECh6OFHxIbp6XdG1Iqo5YMop0JufGiuS
 S3/4iFu+MdLhip+DRRVDgUS5trrI9L233S5H8TonR+wY5QCgaM3hPLER3/oEmmFMcI/gEU
 n45XAT/VPQxzz75F37oPrMYyIQxZnndGesR7y8q6WaxH5AS5GZ3u2SZAzivCWCtEV0L6CG
 05/kDEv139iQh28f6iPYfSaXXSTnXAsw6UTQfUxWjo+IKPUD7us9mNBHz5kXNDfHe7TH1p
 A5MgMbxQI0WRxfzGKKbtOWS1fHL9GGiQbM40F+BoW3lLHwilKjYktGphSJJsCKPZEQqGDR
 9mT69AMrivFLg890VEQigGs8sWaa1137xGtTLQ==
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
Changes since v1:
- Take the reset domain lock around the reset.
- Call amdgpu_device_mode1_reset() directly so that amdgpu.reset_method
  cannot select another reset here.
- Skip the reset during GPU recovery.
- Skip posting without a VBIOS and return -EINVAL if posting fails.
v1: https://lore.kernel.org/amd-gfx/20261222231708.11941-1-dev@malachi.au/

Tested on one Navi 21, 1002:73bf, SMU firmware 58.91.0, in an Intel
Z690 desktop. The kernel was a distribution build of 7.4.0, built with
clang. It does not carry the unmerged smu 11.0.x patch described below.
Overdrive was enabled with ppfeaturemask=0xfff7ffff.

                                            7.4.0
  S3 aborted before noirq, pm_test=devices  5 of 5   reset
  S3 aborted after noirq, pm_test=platform  4 of 4   no reset
    and pm_test=core
  s2idle with an RTC wake                   3 of 3   reset
  Full S3                                   3 of 3   no reset

Audio through the GPU to a monitor came back after the reset in 3 of 3
s2idle rounds and 1 of 1 pm_test=devices rounds.

v1 was tested the same way on 7.3.9 and 7.4-rc7 and passed every round.
It also recovered from an S3 entry aborted by a real key press, 1 of 1
on 7.3.9. The key press was not repeated with v2.

Without the patch pm_test=devices failed on the only attempt on 7.3.9
and on 7.4-rc7. s2idle and a key press during S3 entry each failed on
the only attempt on 7.3.9 and were not tried on 7.4.

Not tested: Navi 1x, other Navi 2x cards, laptops, SR-IOV, XGMI,
hibernation, runtime suspend, GPU recovery, a GPU under load, the
default ppfeaturemask, gcc builds.

Issue 6148 is a report of the same s2idle failure on Navi 24. Issue
5620 has a report of the same errors with pm_test=devices on Navi 22,
where amdgpu.runpm=0 did not help.

Commit e6d737e50a16 ("drm/amd: Apply the suspend state guard to dGPUs")
blocks the s2idle attempt that follows an aborted S3. It does not help
when S3 is aborted before the noirq reset, because that resume already
fails. It does not help on systems that only use s2idle. 7.4-rc7
includes it and the failure above is with it applied. It still refuses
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

 drivers/gpu/drm/amd/amdgpu/nv.c | 39 +++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/nv.c b/drivers/gpu/drm/amd/amdgpu/nv.c
index e9a1bd3f0..43f923b68 100644
--- a/drivers/gpu/drm/amd/amdgpu/nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/nv.c
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/suspend.h>
 
 #include <drm/amdgpu_drm.h>
 
@@ -987,8 +988,46 @@ static int nv_common_suspend(struct amdgpu_ip_block *ip_block)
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
+	/* GPU recovery does its own reset and holds the reset domain lock */
+	if (amdgpu_sriov_vf(adev) || amdgpu_in_reset(adev))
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
+		amdgpu_device_lock_reset_domain(adev->reset_domain);
+		r = amdgpu_device_mode1_reset(adev);
+		amdgpu_device_unlock_reset_domain(adev->reset_domain);
+		if (r)
+			return r;
+
+		/* The reset clears the posted state, so post the ASIC again */
+		if (adev->bios &&
+		    amdgpu_atom_asic_init(adev->mode_info.atom_context)) {
+			dev_err(adev->dev, "gpu post error!\n");
+			return -EINVAL;
+		}
+	}
+
 	return nv_common_hw_init(ip_block);
 }
 

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.98.0

