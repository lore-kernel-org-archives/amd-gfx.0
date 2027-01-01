Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4EA606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8p74r46
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECD7D10EC6A;
	Sat,  2 Jan 2027 10:51:48 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF17710E90C
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:14:57 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so7261551f8f.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762496; x=1799367296; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NaBJhlhALBZ3ZJ5UYh5CsCKHmX4/LKDN2KMNdXMPDek=;
 b=i8p74r46H8Su1rZEOTaj3ZtecnpJ27HQPL4nk8vhYLushCjM6i053O6KXVmZgaqc3B
 mXBa6l9pC+4CR0mYlM/3KH6/ox0E08Bnsx7NvFq2UzcoqjLVqI1jvn4GM7UXLE82Ui4I
 5iLxRAx12tOFS9FxF8jqXJLhDbDsbnVbuFN7IK34hpg6qJZbutSnBnjkebA5WNl1h4V4
 kGgk4vdhBoEI/1OZ8ZstgxVuqLcue4cJd0+6Iv0QiqoPFIQp4JkEIGTpl2J1Pfpt2vqu
 20iEZFquZAmUIvTpJY0gibNFeGweIQ5j9mXaZKrtNWsBtKn4ACxQbqtTNM6MK8ZBCntA
 CXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762496; x=1799367296;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NaBJhlhALBZ3ZJ5UYh5CsCKHmX4/LKDN2KMNdXMPDek=;
 b=l3vjfIrNAj6Uqodmly9yUw4qvjvqdvNo3+8t4xqUMex3jK0EdmfjAIDmD+2s0AfRyw
 cNyVCZNbGnmbmHMsGrl0MSmoBgWQIsKJLDuxYVfTzC0v/l20fUcCgUSLqhxSR/qGiI3v
 5VXl034x2ftGHU0QAhfAgdSbSsDVzcDb838Wi0Z7FFut0LON4XyDu/GtiuxAXvW8KZgc
 410XBNTf90797KW9zPndToOErd1ad+BP+q6fASP9ZfQblc/nMhssb45pnqnCjyw8sV38
 969I2LDpmxmhuOuGK4L3HGGJJFx1dCu9rwOD1PEgVl86YX98L75qEGCZSG/yQWSS7qFf
 O8kQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHH9WvX6ttJyyY/L89SHWCpKiXGtnk0nDXJ9yYCH+1aD0V+xLCOTmu3hzD/J9uAn/zbMAqy3ctJ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE05FebbKWS8No7162OM6xjKJrj9HwhYAHid9dweuJ5hdloW7bK
 aa/o8GSPlLgu5fkQ579Zbao/BZqFyiN6HmWT8SI2APyGAmDsih6OUuX9
X-Gm-Gg: AZFdTZemEnJKjJd4fuOSoFC+YXNxS86mWsTUTiLlumR3+xjwuE1BAsPI5weGXf0+eBZ
 dk021P40MZCGoBaWcQOCdInNbHZhW0vtxIbHbIY/kiPqU09Ktgc2GWjtuk83PgWYsUcYzx9b3i5
 NYQRuF4EKnBDyD+R08EK6tFG6Xfc1gsx83fI4iT4gScscJu+pFxb+weupZWl1Pm2YqEsOKTsajQ
 vgNQNuUJWbhyrrFkb4elwHVOjWwcD0uND8HYbKS2OB2TQctwfYT5JCJC047cvvH/AHGV2fRw4TI
 Ci86u12p/HDwdZlclVOvyjNdfx8c6w40vS/ZRqYlmK4n7BBGMeQI3jTCCfw/crPc4S6SYIV78Uu
 1al5JsMbla5ytDLP4zS6sMgFUHAsoaQwLbRDSzPjnnLyB41sH8qSG9zLwakP0jjaBgc3FPv9Q+v
 6FsD8S+TzJoJ6vjt+LsZE7wo0AxDsGDsc3uGz5++Ce8HOSu4+C3uCSqZApxfNlwtjSra8D3jZPu
 DXB4es6+0obLannZ+eofyJAQ0vyCsNSvJPAPj45U1RrolnClPGDpq5kmouHQo0D+h+Ux9JSwa3B
 RxYiB354eVgJsg75JLjSwvJfSWg/5VqbfppyGXjJSgltIcLwCDOWvZWEQw==
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id
 ffacd0b85a97d-4f00e1d850fmr46436694f8f.55.1798762496260; 
 Thu, 31 Dec 2026 16:14:56 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm72194126f8f.25.2026.12.31.16.14.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:14:55 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:14:49 +0300
Subject: [PATCH] drm/amdgpu: drop the runtime PM reference on fault reserve
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-amdgpu-fault-pm-leak-v1-1-806137e13113@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTsJVCzRqxgX0zLgIGDTH0JCu
 DtFl9/ivQ0Ce+EAj2IDz4sE+c4Z1aUA+6a5Z5Q2G1SpdKWuJdLU9i5hR2mM6CYcmT6ojTX61tT
 3WhHk1HnuZP1tn6+/QzID23i+YN8PuzqUpngAAAA=
X-Change-ID: 20261230-amdgpu-fault-pm-leak-6bcb6574942a
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762495; l=1506;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RmtPlrqo0WW1U4jOpv+fScdcgL1R14qytamysMZJR2g=;
 b=yIUvsUI5wMOSr4pz9lqctxWWyIFrRmQoN1BGUVgmw0gPuvQx2fiJ95VJ/QeKz3naVTfYyQMuX
 YZRylRUAvXJA0znZ+KF/i74CIrOJPIAFJHWV4h8HHNFE/TKJ/Jqs/1Q
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_gem_fault() takes a runtime PM usage reference before calling
amdgpu_bo_fault_reserve_notify(), but returns without dropping it when
that call fails. The call returns VM_FAULT_NOPAGE when moving the BO to
CPU visible memory is interrupted or busy, and VM_FAULT_SIGBUS for a
pinned BO in invisible VRAM. A NOPAGE fault is retried, so every retry
leaks another reference and the GPU can no longer runtime suspend.

Drop the reference on that path too.

Fixes: 0bef0a6c2cb3 ("drm/amdgpu: prevent suspend in fault handler")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
No reproducer was run. Build-tested with LLVM=1 W=1 and DRM_AMDGPU=m.
The code is unchanged in mainline and amd-staging-drm-next (15.12).
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 3962b9f08d..b3c607a58a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -133,6 +133,7 @@ static vm_fault_t amdgpu_gem_fault(struct vm_fault *vmf)
 
 		ret = amdgpu_bo_fault_reserve_notify(bo);
 		if (ret) {
+			pm_runtime_put_noidle(ddev->dev);
 			drm_dev_exit(idx);
 			goto unlock;
 		}

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-amdgpu-fault-pm-leak-6bcb6574942a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

