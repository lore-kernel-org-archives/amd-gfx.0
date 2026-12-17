Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C907606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw9S1qMp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB5A21134DE;
	Fri, 18 Dec 2026 09:09:12 +0000 (UTC)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C7591131BC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:29:43 +0000 (UTC)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce13ae177a4so83810a12.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797521382; x=1798126182; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=85J1XqeFotCXqmWllZp6SmQket8KFHuzbuk7lPWWqEs=;
 b=Bw9S1qMpO0B8ncDnygoMmLRuD6h949MWIbekA24isrhUfJC9ArOeX729SK//K32sBe
 wKLNAOMEeMt49I0DKsiisObGO4qaetFrm3yveouyL15WMid6k0Z6G30W1rL3sOgW9cvl
 NVOSVDO+5MATLOyWe9Q0eKlPs2XI329mhw4/BG+7R748MLEqhRER83Un64/s0cOvxo7K
 OO1gPNVS0FdYqfowk9Lr/IRqj+2qYRwwO44rBE9qGIkHNnL0ULMX5ei4q7+qfYgf/WEp
 Mf/daqS01eau/gvv3fHUwj2/uhkOX++zX6bdPmw1iamouwr7wbP0NtgSdU32RnUd2Boj
 BphQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521382; x=1798126182;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=85J1XqeFotCXqmWllZp6SmQket8KFHuzbuk7lPWWqEs=;
 b=tws6z/zrMYDtS2bqmtjv2KD3kG35AA5HfhDRMEEeLeVIx1VOmyHGa4DRCzlKK1V6Ym
 HV/bsUzP0kIbFjzJIsYCp+0VznBJ67RQ2bE8V9KfVbNGatTpMAAPJFqibXZ1e194tzMz
 rTIO4J5GEZ2WGmGxXE/y8cYqtN+zhccJsF6vMQMp5bB+zNQy+mv/VqWia0mxKg6Wa3sS
 IcUjAmgzhb78+gydqQLYf7siovNkHCfVxzYcVme+zMOPAhvroFVYrZkY93cVkVpd+CNU
 Y8eyQvPPXIt0ltVBFnC08ZcRPen03fXD8Th06UM5EhmEsXHrialEzWXkviMX4RPIz6hd
 XDIA==
X-Gm-Message-State: AB4q+uGWeV9KhTptntY93YyQoYD8wQgUsiiETDWVbGF2AklasT7KfPhH
 TVVXG9hkVg/Qoa+q5wXKeXKfG0q1Qw/QtP0Jy8ecjnYxgKaO9zMnt0kq
X-Gm-Gg: AZFdTZfFZzKw/hUCf/Qy4gawnHJVZQz3ak/1OPgwZOKlWCE6e3+dgtc3qVvr7VQqNd8
 maeCAdDgkKOfYmKyEod7KgxVUJDUBHG9QToDVxBaZy7nThZxxD4hBKOcynUefZiQCUzkkofvsDg
 lip1R9UJ5BzqiZtQRaLRlSp9F2Ho8gtXNBTXFCtZeCWJE8rqgTzMe/lZI6RuC7i/exG2uoEGpaN
 eEl510as41LfSHAnCZDjJBS8tAIXjxt4b3tXiQjtz6XfYcJaOInHF5rFKmX7zSzALYPelUbkFS2
 u90RSJAEKc+P5KhrsMja2KEsX4AA+fqqPKHeUP91RkbHmwfKJKAuxzCwhwdm90rNCM6eCLIfEnp
 zo7nvhlkTZ45R6/hF0xqbmOh0yxRk0HUpKO3/QwtCKmk5p5vLzPfhfxh2MbpgAmiqg10sAkd7Si
 gvq+92hDPFMaJFFRsHjoujKFgxvX2yPu5g+GqcWfHpgvNSFvuckXCF22+2xM4D7rwKDtnwtIKJi
 IoiBPV6+bLxii6lsPHYEteyJDiDirhVL1nG5040lbkveKdHK39Ylx6RRqc7hoNEwXRy0j+T6bBw
 QdYK5u64700/nJd9jEfV7SF0SKpK7zoTH9AJd525f4qbee4=
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id
 98e67ed59e1d1-3b96f5b0d0amr3305436a91.2.1797521382390; 
 Thu, 17 Dec 2026 07:29:42 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957abb34esm9140944a91.4.2026.12.17.07.29.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:29:42 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
Date: Thu, 17 Dec 2026 23:29:35 +0800
Message-ID: <20261217152935.901203-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While vm->individual_lock is dropped to lock a BO, the BO can be moved
from the individual idle list to the needs_update list. Advancing prev
unconditionally then skips the next BO and leaves prev pointing to a BO
which is not locked.

Only advance prev if the BO is still the next entry on the list.

Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v2: keep the prev cursor and only advance it if the BO is still on the
    idle list (Christian)

 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index a99c2ef14..0a2c6aa47 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -500,7 +500,8 @@ int amdgpu_vm_lock_individual(struct amdgpu_vm *vm, struct drm_exec *exec,
 
 			spin_lock(&vm->individual_lock);
 		}
-		prev = prev->next;
+		if (prev->next == &bo_va->base.vm_status)
+			prev = prev->next;
 	}
 	spin_unlock(&vm->individual_lock);
 
-- 
2.56.1

