Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D47606A332
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtzJ3bR1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D8D4112596;
	Wed,  2 Dec 2026 22:36:28 +0000 (UTC)
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com
 [74.125.224.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7B1811259C
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:22 +0000 (UTC)
Received: by mail-yx1-f49.google.com with SMTP id
 956f58d0204a3-67c6a0abc2eso14651065d50.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250982; x=1796855782; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yY/+ZfodAWExZ/sWCVGNtWV8segqNk86fDk+Hgaxs/E=;
 b=NtzJ3bR1wr0epL6cSuWCWAdewocLZ1ppHTRqZO6AmPviqbQGOa+9fD0ukWLUBw0lPG
 wsaf6r2qHyiVpE1+9pQDCerP7zocRWv96jwhlgJdQNcXc0oeApQnDTTfwfXqGKLSh3Mz
 wrLIe3pmlaYcPFzrr9BTgBjNW43E7fG8TJhhoGwUrI3stHN4UrDOKjSnJj+dU9cB90VD
 Y7AKreOH36vAiB/ojlZA9FAuio1pmVDgrPyT4qr7DdQ+y79AECUMuoxURIbT0hjjudwv
 6UBCqXitm2JPntg/LvcpTh3e6RKOtRr38bkoTsUf4OOB30LNHyv0wWMOegLci6TPD0YG
 HR1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250982; x=1796855782;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yY/+ZfodAWExZ/sWCVGNtWV8segqNk86fDk+Hgaxs/E=;
 b=yXGgBYgDVqpJGNGEKqcXoccQjjlVJYODpENT+d6cCcGle6FeaOap8g4ViWyvUmZP8b
 omu7uqwnuM5lnXHyQ7lOxGGYfM8GKhVR7pmRg/LH/UJjv9lhQZttpWcaOC7RuSMCn67i
 k5aLeKMUrJrG688jteMTOFA3XWrdOunyeRiVg8qQlNWf7kaT/ZXFr/+F6hDJ+0XNXCGU
 uvKTfcV3NXHyA37KRtGgw4xG/fNlGI6ZGo3iZgBF7ezYrLagBTU3qL72Gn5fmyPWcpm0
 Ic805TOwas+11mKwFspUX1FlEmvR0FPOARvgJGsrp3b8VFwTwQbp1Jqc9vXsEC3qml8h
 UVuA==
X-Gm-Message-State: APuU4Z+JSjj4KfwLFig15nW/7XEtkPcswohqcVLT4VaYP0vjn4C75R0Z
 r879vDMmSL7kttJ9L/oZQXHvdbhnnzBoJSPrBIL9poDf+U/1Vbw7YO6M5u3KaiiZ
X-Gm-Gg: AZFdTZeQjUeivELzG0jRBaGpXCi68ICRdB5gVQoN5cZytXMay0PeBAZs91aMV7yUfIw
 K4JvN1l8Q6DIQCGwFcAhh7G5AiBmAAXtwkNoK2wXSMOUXT0HyXRx3gnbssOVe3KN8lo5niT4gYq
 orYLxBF9Znvf368r7B1+/o4qpYkv1nMjieoI7Jdzoou6ro2vfDq+xN4uZKGlyWxazxkRZn2SeU6
 +aeDPwpWVwh/ClCaP0R2QM70NOg+png4FV35ERea0K+uKqr/xMPW6kaavJw+Rs4WjcJcUFwFJXV
 NnNu+p8Crec27aChx31UkBZVE2QvOBaQqtZFPJDLSscagpTXIEerq8rtsJn2eaj+eBL/dWg4AAk
 WcBk/6ADhHg8u8Otl+4yY1A8IzJbwPEVJfq+bTrxv4A2E3M+IQlsHnWDEqJqC4LYFmnUinqxj2Z
 t2PReM1ZXgjn25opG8jFTvJczFu+8DQEAD6rzTUYM3MnQXvZil1llZE+GDAJx36GJeNaFjhjh4P
 4xLJ/HXjag0IDWi8iCIZNTmK4paRkos7sLykLy41qeMAgIa6HXYd29sgtRPCAnICJcROHFnyOcs
 rWpK+aRPJgrZsD00EeTg+ud1p0GobmRIAVw9WD6yLkQ1+lLvILiz9kvfYKt3FW1x3sIvF9efLB1
 VT44dB29X0mMSTuuKgQevkptzmJELTlP8U1hDO64eIPf8TdKkC19hupCZEE0KAXknXl8eRvgaFj
 1ertBayjBXNTpP0FX4Lg==
X-Received: by 2002:a05:690e:1907:b0:67e:8104:6765 with SMTP id
 956f58d0204a3-67e8104693fmr6545111d50.89.1796250981449; 
 Wed, 02 Dec 2026 14:36:21 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df337bfd7sm19366494d50.15.2026.12.02.14.36.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:19 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:11 -0500
Subject: [PATCH 05/14] drm/amdgpu: copy the VM fault info when the hang is
 detected
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-5-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4412; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=M+M9AhLPTcGAO4OhQtSjcIky3xf6wWvAFjmT9jX0jLU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kY86dnWnC68x5ChdRJj/QbeX79ypG24VdfPmRTP8
 0vLxuFXx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzjw8/wP2/xo4Sq5v
 tPdGandGRN/MFdd4nl9f2tDyd0cdgLH2Rn8mb4yXj2JJ8Pw4t6t73Luyz3c0vsjV14k59ZYetql
 8NTNrcUMQIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The devcoredump prints adev->vm_manager.fault_info from the coredump
worker, which runs concurrently with recovery. A fault taken after the
hang was detected, for example by the next job after a queue reset,
replaces the cached fault, so the dump can report a fault that has
nothing to do with the hang.

Copy it in amdgpu_coredump_dump_ip_state() instead, under the PASID
lock that amdgpu_vm_update_fault_cache() holds while updating it, so
the copy is not torn either, and have amdgpu_coredump() take the copy
into the dump. Every amdgpu_coredump() call is preceded by
amdgpu_coredump_dump_ip_state(), and for a full reset that runs before
the IP blocks are suspended, rather than after the reset and resume
where the coredump is taken.

Fixes: 583681d4a417 ("drm/amdgpu: add vm fault information to devcoredump")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 13 +++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  3 +++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 7eff62f4cdda..c8ca96ce5bdc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -932,6 +932,8 @@ struct amdgpu_device {
 	struct work_struct		coredump_work;
 	/* the IP state was dumped for the next coredump */
 	bool				coredump_ip_state_valid;
+	/* the last VM fault when the IP state was dumped */
+	struct amdgpu_vm_fault_info	coredump_fault_info;
 #endif
 
 	struct mutex			benchmark_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 0e235096977b..4d1b89527545 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -446,7 +446,7 @@ amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_inf
 	}
 
 	/* Add page fault information */
-	fault_info = &coredump->adev->vm_manager.fault_info;
+	fault_info = &coredump->fault_info;
 	drm_printf(&p, "\n[%s] Page fault observed\n",
 		   fault_info->vmhub ? "mmhub" : "gfxhub");
 	drm_printf(&p, "Faulty page starting at address: 0x%016llx\n", fault_info->addr);
@@ -579,7 +579,9 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
  * @adev: amdgpu device pointer
  *
  * Run each IP block's dump_ip_state() so that the following amdgpu_coredump()
- * can include the register state at the time of the hang.
+ * can include the register state at the time of the hang. Also copy the last
+ * VM fault, which a fault taken during recovery could replace before
+ * amdgpu_coredump() runs after a full reset.
  *
  * The coredump worker reads the saved registers while it formats a dump, so
  * skip this while the worker is busy. Callers run on the reset domain's
@@ -587,8 +589,14 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
  */
 void amdgpu_coredump_dump_ip_state(struct amdgpu_device *adev)
 {
+	unsigned long flags;
 	int i;
 
+	/* amdgpu_vm_update_fault_cache() updates it under the PASID lock. */
+	amdgpu_pasid_lock(&flags);
+	adev->coredump_fault_info = adev->vm_manager.fault_info;
+	amdgpu_pasid_unlock(flags);
+
 	adev->coredump_ip_state_valid = false;
 
 	if (work_busy(&adev->coredump_work))
@@ -634,6 +642,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
 	coredump->ip_state_valid = ip_state_valid;
+	coredump->fault_info = adev->coredump_fault_info;
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 54b323b007db..6836f312b3f8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -54,6 +54,9 @@ struct amdgpu_coredump_info {
 	/* the IP blocks' dump_ip_state() was run for this hang */
 	bool				ip_state_valid;
 
+	/* the last VM fault when the hang was detected */
+	struct amdgpu_vm_fault_info	fault_info;
+
 	struct amdgpu_coredump_ring	*rings;
 	u32				num_rings;
 

-- 
2.56.1

