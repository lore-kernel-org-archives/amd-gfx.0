Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991AE606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNemvmS0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA80C1134DD;
	Fri, 18 Dec 2026 09:09:12 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22901113188
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:18:19 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-384d59d1ee1so86164eec.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797520698; x=1798125498; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CiSeVnfWx2l5C7HU4p9T4ecsn8AwS9QMgGlEEMaLoDY=;
 b=TNemvmS0hqpZbORYcYRasvFGfVnlSm+FURTR/wn+TUvUBWCXsGGFHvWgdlN+N/jemk
 FYOH0p/aIHmC5M5MDx1AuGAZeT9g3/PFaN6V7cn509rFg+qI0vi/31w//IXg2lys94Rj
 yMow2BpqT2x1AT04TKaDRuQs6SUnZXW1deA+txUi3/edcwu2gmvwH1Q/E9COJpb6+NjT
 fVjQeEXyEy9UXjkv7Fa3nTyXSEnwnETT/gNt2L3Soh1bgmddXHZmZq/jAjJq379ym616
 cbKKFWRbLnENelgqvkgoo4cUDczN7HASeKNFrrzKrpfTV0TZ5tA0WLrZiaXx0wRKRpAP
 a5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797520698; x=1798125498;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CiSeVnfWx2l5C7HU4p9T4ecsn8AwS9QMgGlEEMaLoDY=;
 b=aeqR3oiRSNBEFLdNXC+0FzC4AuuqEKtXUjT7VyQqJkK5etDANjMJJv15I2Ek2w+sqW
 F1s9oh1ZG1a/Gshg+llTIlxLidqOMEw2OneN6rCZAFNPiZMhCkQ6oXmsVnL4sr8hg5B9
 yhXRS/di1OmJRK70yYi82KJxFRDkoadPFpBYhC+M8/Lt+x21mAlH4lyC9DwLTz/q03bh
 0htJOj26axamffxS8FNPvQGZaewtO7/bRR3ZNaGYijSGRfHKGy3YJfJ8+nys5Cf6mpR8
 RmSy6d9YzjWTXGcytOGJFbitkW7d8JGJIjTQTtd8770e6rHtlDDvAsx2g30pX4QNDX4Y
 Z54g==
X-Gm-Message-State: AB4q+uFrnF76tllSzCR5ia2waVoJd18obdADQq8nZqZO7ej7FOgzJfd8
 KHC5y/FGItuW+Kz4rRBnkkCB39OlZuygymGyvpaw6Ze6Nd1IehBPiQpp
X-Gm-Gg: AZFdTZeQJ/+/oUtg0+BHRKIcCvnrnwtpxxeW95S9pew9Rw46aV/FuVs0kLKl1dbXKIE
 2UjpodVciPhPsKxMzgPehJqw2PFSOyf0L+OhhXSKQbu3cQ8voClpsJSs5/R9p+IozfxBC3BEGHD
 mn9MtS4pLQsZYvAMyu2LKBDzccz1iFZ+pvDksuskNh5ThxG0o/qaM1Xu/NesttK7RB6t3S87QdQ
 1JqbsAqEaXVWzXRiDqo8JadX/bGr/uABIMofI5OTRHuXF3nh52eZiBMFgVHryZ2SFPE3Iis4Y1E
 bpsqTv8oiidgAePhbvW6tACZlWlKOIzNW4Ih738+UIYKHMRXW+0U0Ll8GD4khi8IcjsWbZw6T59
 TnO+g4vdek6GXWvUC7B3ZeCR8cIXcHVJ2MzuLudwj6c+MYRB9WfVvJz6H/gLAk5lnXQtpQLwv76
 FWlmvf3gB/c5C1ZWIF7ZkbpVnxEN5n1U5sWe8IIW86oC1R6qAQ1ar3sh/lSQx0pYRhcalAlCpz7
 Zfm0wWZxpTMjgePPqqMrzlq1AgWxlylmtd+zEouGOQn8LJ1ErFfrsC6KBeDu+qCCqYw7vm8LQMt
 2h1JtW/gXOi8SQUENeLZtxQG+mYk6SWXay1xhBEMrOp19sQkj7r/Ki+GPF4IdoDfMts=
X-Received: by 2002:a05:7300:d810:b0:384:cea9:a109 with SMTP id
 5a478bee46e88-38a71e57aa6mr2294104eec.0.1797520698214; 
 Thu, 17 Dec 2026 07:18:18 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm13386488eec.2.2026.12.17.07.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:18:17 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: =?UTF-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
In-Reply-To: <ff592797-0167-4773-8823-9701d38e2f56@amd.com>
References: <20261217144831.848999-1-wirsbf@gmail.com>
 <ff592797-0167-4773-8823-9701d38e2f56@amd.com>
Date: Thu, 17 Dec 2026 23:18:07 +0800
Message-ID: <179752068724.884251.15696415319960384185@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 15:54, Christian König wrote:
> No it can't. That is the whole point of the algorithm used here.
>
> Prev either points to the unchangeable list head or a buffer which is locked.
>
> We still need to better handle userptrs, but that is WIP.

Agreed, prev itself is safe for non-userptr BOs, and my commit message
was misleading by mixing that in.

The problem is prev->next: after re-taking individual_lock the loop
assumes prev->next is still the bo_va we just locked. But between
spin_unlock() and drm_exec_prepare_obj() actually acquiring A's resv,
anybody holding A's resv (another VM validating the shared BO, or an
eviction) can move A off the idle list without the root PD:

  idle = [A, B, C], prev = &vm->individual.idle

  CPU0 (lock_individual)          CPU1
  bo_va = A
  spin_unlock(individual_lock)
                                  dma_resv_lock(A->resv)
                                  amdgpu_bo_move_notify(A)
                                    amdgpu_vm_bo_invalidate()
                                      list_move(A, &individual.needs_update)
                                  dma_resv_unlock(A->resv)
  drm_exec_prepare_obj(A)
  spin_lock(individual_lock)
  prev = prev->next               /* == B, not locked */

So B is skipped (never locked, no eviction fence), and prev now points
to an unlocked BO which can itself be moved onto needs_update later.

Minimal fix keeping your cursor approach:

-		prev = prev->next;
+		if (prev->next == &bo_va->base.vm_status)
+			prev = prev->next;

If that looks fine to you I'll send it as v2.

Regards,
Li Sheng
