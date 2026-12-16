Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BEF606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhwRLUK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49AE5112D94;
	Thu, 17 Dec 2026 08:06:01 +0000 (UTC)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com
 [209.85.215.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78DC610E1FC
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:18:10 +0000 (UTC)
Received: by mail-pg1-f173.google.com with SMTP id
 41be03b00d2f7-ccca948203aso1030285a12.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797434290; x=1798039090; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
 b=GhwRLUK5endX2aeulnnnaBmL58wcYxeFJxf/AnuaQMvbC/RaLIR33R94lGnMUi75uu
 xIYmepUu4dcwcNKFYdMnBUu4ztB5rOofJqjlJTo+ROP3UMoCnyKBHbMfS2FlklICeND0
 vZu57cgRdaRMk220s5AskxqL8W2JLp4q3moatuqvpHGnv6W3+Q/aOgptLpCYVAK75A7Z
 8EKk8MA7L2BNSC9jwJJT2H0dJ0ppCsM6QbwsoEwynlITFde+sSSrkIbPVsYCLpHDBBTy
 Bim06zxFa0mw9IHgnEDGWjA6bHtZmS9vn4XCDAFODtmeA/u3d1MyNlyHVrjeaegIXLHj
 HN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434290; x=1798039090;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
 b=o0/FvcoqxLJmMRE19cYRGGcrQmrrvtiS//bR3Wkhevenv6vbwepGSigg+DHRVmnOWY
 2g74OPsj3mX4YV8l2XlLpJq3PHtAN68CAZtxgQZWp/EEa+pqHWo1r2tI1y96QDgkORDu
 /eYdlnp0P8lJKXPpoU40SixeLT7fX+Jw6eraghk1aPNgaAFfqaxn5njeNyDpBJM26mKN
 GIIc8gmU6eE4L3N//EeNtViCGS3PESvxzyYaGrVgXYeJS51gH3FyNx8NQYs2PqPQaUAx
 FHMShySWmzcUnvO+mWehX2vY83vQTQr9F04AE+sHgiSw4g16D2NaofLs3tY1CLO1CHLN
 /vuw==
X-Gm-Message-State: AB4q+uF4+HdJZ1z/gr2yFGXJFuav+1+j1FOtae/u143DIo44tgHyulVv
 ceH3jUmBaJO1WLFWAZRehwOQFnhvxvEO2mnxsoRirNTsrp9gnxSCNCuh
X-Gm-Gg: AZFdTZdzO158ux60+jg76VG4Llw9o+yo5X/8GS+CTPwzjylZrLBJ7u07m8zUIAVSA2G
 jhgECNoFF1QFA+TtjjhsRMF3dB9QX7uodG9tllgaDZu+zE0KhGUifuHOt6v4MbJpTBG2PjB74OE
 0/DHGYogmxhL11vGMFjrcjKZvBFg2Ripc4tixG2A+3NNqIWER1usnxryWoryOGH6oi0pBqXC9QJ
 Hew70yfdjPZuHFMKSWPx9ELfk6Hp9XN+9vi/Hkugp/W7v+RA2XSqRO8iS/tGYB1d97dcTvr3T93
 N4oxUhOJoDQrnOPyfnNgq0bekofLkgdlqb0qk+QIcfHwLvS7hHZxv98xeLpC9Yz+N/MHZaxvnpl
 1g8HKE6L7HsdkiVFD9WpJQPk+IutGYop54t40140hErn9KHJ377jr5OZ12vPPfmjYuNr4a9JVuB
 /8GjmF5NkOg7LaZaBAH51IcLtWKBbzlTaVrgpDtqSQHrNd1Cfm2/PDPskoz+1RXdVuleoE1Yerx
 Avn9RJpycqxMEMSWAxgMZZWB1WdN8APkFa8LIMuJ5h2ySiZPtWSdvMWnBIbmN8MGQRd/A3TT/h0
 95lSFwJ29FTtNQq+eJS9we1TjmUDJejGP0G8ueSACq47MkEpssjX80XSL7Lfvgp642unXjbjaaD
 ss8R3lLkpCB5LDvFW5SSSqRpVenFNzi6Cdw==
X-Received: by 2002:a05:6a20:2449:b0:423:116b:9e70 with SMTP id
 adf61e73a8af0-428307ed81dmr3213099637.33.1797434289872; 
 Wed, 16 Dec 2026 07:18:09 -0800 (PST)
Received: from ubuntu ([110.9.142.4]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:18:09 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/amdgpu: remove unused doorbell_ida and queue_id_lock
Date: Thu, 17 Dec 2026 00:17:56 +0900
Message-ID: <20261216151801.418652-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

While reading the amdgpu driver code, I found some unused struct members.

Patch 1 removes the unused doorbell_ida and max_doorbell_slices.
Patch 2 removes the unused queue_id_lock.

No funtional change.

Sang-Heon Jeon (2):
  drm/amdgpu: remove unused doorbell_ida
  drm/amdgpu/mes: remove unused queue_id_lock

 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 4 ----
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 5 -----
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
 4 files changed, 14 deletions(-)


base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.53.0

