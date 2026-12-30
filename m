Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B666D606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 17:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCAxtMDz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51E6F10E1D8;
	Wed, 30 Dec 2026 17:07:40 +0000 (UTC)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com
 [209.85.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78CCB10E1D8
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 17:07:34 +0000 (UTC)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso9888958a12.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798650453; x=1799255253; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jyVYkHtDgerHVHJGcuhRMwjZnVYCMVnniAbJtKwhRw8=;
 b=CCAxtMDzeIpb0+JBP80Fa8tTjUnh+FFMjOm9ZSm58Sz3TdKIFDGixEIxmKUnsqkITT
 EqQ6JumD25aHNgDod1Jm+VbI+nfBdHxMNo98ndcp+pNMM1h16fvW4pNjK9e7Hw+9cWtd
 BE9Y635aO+5pRq61H6f+oCp7ZLLG0p+LwJ7vW6beV34LzzZpzOXU+koL6MHbNcooN0tG
 J6PCbGDkw/C4MVT601TUgxwnRgQ0OvaJjjbLAldz0J08Aw1NzI6jX4wFf/FQ+OMG6q7l
 EDRkS+E2QX3RCCQ+j7i3Fb2+p9uZZCGmYppKBsegSRNoiwSBiU3A20z0IqiFrhZDxwVr
 8XFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650453; x=1799255253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jyVYkHtDgerHVHJGcuhRMwjZnVYCMVnniAbJtKwhRw8=;
 b=nkcYhojSvR37j/6LsmtVSYT1to4trtSfAeW2jf4chGfXpm5mUT1wFkmous4MUTObo4
 clh+CskJoOnhQftlHYQ4cO3+l/8kc5ViXQnVnr63Bzom2jewpz6uYE/6DX2Mg7nM6RgW
 LpLG4OWyaH3ytUATE2k3nw0k51Yy5k62CtQB789Q88ROrRCguqlEiT9FhmY1ZSZbblTn
 KvuSrG9I0pnSDTSZgLfcYwhbZokN79lAGwPKWgw6Zwakcp+LFtfDUPh4rtGL8/FWq6LP
 aitYLuMcJDl8OFRLWQOko5Bw93W50p9yUXdrYFDpv8pvNKiaeHBJHHg6aCNxywvJI9Ci
 Icrw==
X-Forwarded-Encrypted: i=1;
 AL+hErHh7xr36qu5h4wQAAJBebhRVsg4zu4XGZkI0C23WBwUVIYs3iL/Cx+kOTK0H0cDWZDVVFcQIzZP@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAlceC8nAUvKOlFSpdnXs2DuihKGELumwjv+ya7ZDFX1ZyrvfJ
 6mEf3R+085Mxo/HYxHDk1dqHuYE8sZ6SIUlEQIrb9EwpkUy7nxUQsURf
X-Gm-Gg: AZFdTZfdgH0/oDFVZoE9TZ8CX4LV39Vn6Uc+2NzjaCTf+urdNfDPZTW1CY8MTpkqhph
 rPFJE4+o32cEk5XG6JAFu++fZGXOfRkN8DGgPrPGXMn9dchJLAZVoXFqjiphCzsg9CarqZOkurE
 zz078Do1TUKDPVPho+l9asp01844OgG1pCg3UHCN0bLvGudid4Nbnj/sm/NGpJbrJEBk7QJjEVK
 TnZSHUvPmv48ub6jl+t/SXToiwKAc6qsGhuCsKBhKEAJHJJmseKopkpxJSTUFCn7x2ZQOiz5Hx5
 EHL7e5Y3yDKvMEoasiIpaxjL5/0Ezm4OGo77coxoBpN8pg2xYDzaWjK/UU2v0em+xfSegtB6WPY
 pUAwd6AN/ilVEg+K+ePsKQFznkv9+Uqr5ZRVNFX4AAZfZJv08TSBBmMHEwRAudNr3Naxzfxj/94
 vGhKQ6qqUv5CrC/JO/sV44mZqcKoSmwOBcNI6218R9G6Yzc7FD6wWyEJsJk6luvdcDqhZ3re6td
 qDKqCfApmkkTiUQzEbirRCpUzkVFaxnO4RSGSXJ+wcQ3s94UybGPo1SW/EyiP1fTXr1GGRHsD1Q
 rGYEAT3CgWEDtuTEeLQ4CvbOWr7F5/+ET+99B/2wL+5uzhVcVXfeKo72oKfOIxXs/algjyt8ht/
 2WRhaoNvWVJl26ZXjXUPW6hGMKwZhGCRDMFGvOs7UgN8J1vs=
X-Received: by 2002:a05:6402:44c6:b0:6ba:a799:d9bb with SMTP id
 4fb4d7f45d1cf-6d26460e261mr11172646a12.9.1798650452326; 
 Wed, 30 Dec 2026 09:07:32 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d1b2e7dc0asm8513417a12.27.2026.12.30.09.07.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:07:31 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: Martin Schaaf <martin@mascha.me>
Cc: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
 amd-gfx@lists.freedesktop.org, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: Re: [PATCH v3 0/2] drm/amd/display: Don't keep interrupts off during
 the DMUB wait
Date: Wed, 30 Dec 2026 22:07:24 +0500
Message-ID: <20261230170725.124316-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798447476.git.martin@mascha.me>
References: <cover.1798447476.git.martin@mascha.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Martin,

I can also see a long IRQ-off interval on a Radeon RX 7900 XTX
(DCN 3.2). In my case the vblank worker was disabling CAB through
the single-command path, dm_execute_dmub_cmd().

On EXIT_IDLE_REQUESTED, CRTC 0 went from OPTIMIZED_IDLE_SSO to
FULL_POWER_RUNNING. dcn32_apply_idle_power_optimizations(dc, false)
sent DMUB_CMD__CAB_FOR_SS / DMUB_CMD__CAB_NO_IDLE_OPTIMIZATION
with DM_DMUB_WAIT_TYPE_WAIT.

I traced the following events on CPU 11 in the same kworker.
Times are relative to entry into dm_execute_dmub_cmd().

     0 us  dm_execute_dmub_cmd
     3 us  dc_dmub_srv_cmd_run
     5 us  dmub_srv_fb_cmd_execute
    20 us  dmub_srv_wait_for_idle
  6115 us  lock:lock_release for &adev->dm.dmub_lock

The entry probe on dc_dmub_srv_cmd_run() fires after taking the
lock. The lockdep release event fires before unlocking and restoring
local IRQs. That puts at least 6112 us inside the critical section,
including 6095 us from entry into dmub_srv_wait_for_idle() to the
release event.

In a separate trace, a PipeWire timerfd on CPU 29 expired 13.44 ms
late. The local timer interrupt hit __raw_spin_unlock_irqrestore()
in dm_execute_dmub_cmd(), again under
dcn32_apply_idle_power_optimizations(). PipeWire ran 24 us after
sched_wakeup. I didn't capture the command subtype in that trace.

Both traces are from a debug kernel based on a79543c10b20 with
KASAN, lockdep and local patches. Instrumentation may affect the
timings. I haven't applied your series.

Could you Cc me on the next revision? I'd be happy to test the
CAB disable path on this card.

-- 
Thanks,
Mikhail
