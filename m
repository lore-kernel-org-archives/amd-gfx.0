Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673DF606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUJY+AOh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 011951122C1;
	Wed,  9 Dec 2026 13:56:40 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04A4B112237
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 11:38:12 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so5037065e9.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 03:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796816290; x=1797421090; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
 b=fUJY+AOh5cs2V5Zecl38qFdemis6T+hEPi3ZiOoD2raivw/S8QqXBIeaqSiJqCLPd7
 gEULPLEtLLmsSxrqTrikkfwrLJWMW+pOrhYJgXruIOkFchZ9S981Q6Ikz0OTLeg6cllT
 xfbaGsLSnCWmOo0Awx5YOSmHTWYPGRCdqB5n2stPk5/PMYK3IoPXgicAixRg7AILHGGZ
 hy96pouusGgtfI3wvY9LYT0Bk97pPuPyKloWBzBhX6igRFApUnlMipJk1N52fsLDiLk1
 pIKDMwb1pVcsUART1Gj96cAGJAYjrJRzXFMqnU1OWCQeIT14rXgV7zqnZ15PTNM6SkuB
 hVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796816290; x=1797421090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
 b=qZq0MeQD98Tb/q++IQXdEoB5BBbfUHMwgfQ8YatKgZoOq9u09A8wGnU9j6+cO4SxtO
 WFfgJJRNFkkpKADuXA9WZSVU4mSkPZH3x7B1DWbzKfdJ9i09RUz7DPTzbb9cTzRpygt8
 MZSVqKoSW0QjuS0vOtX7MfgaT+IR3MnjVD5cUA5kqbNsrZMXOm5RE2DK6OfTh1NLLn2+
 xVjjC75WmvW8lCyaijWs7nBUhlIkvglfBPCQ+TRh12WuUgpHCzXflEN4/tY0yrJ2mb4I
 i+EhYGKluOc9HK6hnVI8CHFR7I5biY/nTiqrYqGW9NKUm30QdWc31hqOlTMxjya+pKBj
 V+sg==
X-Forwarded-Encrypted: i=1;
 AL+hErFiHnxJ6PEmdjCUGlRTXD36cEMqlL+yaZbc1VDQ5bb+0Rnfe5HXT3f6UpRRl7EoVXrunmtgDPG+@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+O34OPNelHhOsoyvMk4Ls372BuwbBdDJ6Tu9ED+Nb1mI7pl+hC
 yqqh0GGwC5Vn+MbpJFRJuC6PMHVymxkuGUOocae+mLYTKwnwlLhaZlY6
X-Gm-Gg: AZFdTZf2q/41SvtF7af2OfG2o1KgCcKzDGKRvRaAzZg8j7thifM0VX0wUCI1+wyoeJq
 +5uWTPqkLchDBH/rpuauuSQhDQp2AGcaIHZCibEbyERJ88je9Pwxtb1PvlFQSli5pXEXzw2gUYE
 fVjZXiSlRsWF+r6lhtw2aFYIW8ylNGN7RRlq7X7AtSZUS7QcEJAPiXbaVXcbXJ6zac7b90JikwS
 RQxIYIPmrcHrkgpEhrxGuwpnjFgDJmsEOKNLDXmv7+eRn7stJrRBjWpxKoFVq7OzM8YrWqLMC1X
 hDyabQdQ1rWC0qYF0aG0hSyEa//ODnduoEUr7WExWGOFoHNJyEsk4xyLH9NxzDivTCdz5VnmDaQ
 QZVNN84oA2RBSrVTjHExiEuqrOPSzuOEavd+KsByBSGZBewUWDeuQfoa4bP9hxUfqr/b9Z+Re+s
 Bbig6QNGNr1jF41PCntUpAW9GO527oksGgcGAYdm3gg6l0pXFxsF2mK2fF2+mEdCAxT6oyPvBYS
 ZUNKtKCe/BuuA2bxSHvc/7yfe5u245eGKjMjA5OWb7A4+hIDI1DqFejCboW3i9Meh8EJ+NscGR7
 4/29pIUPPvbvqMJ1uX7KaKl6wRs=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bc0ecc557dmr39210505e9.2.1796816290087; 
 Wed, 09 Dec 2026 03:38:10 -0800 (PST)
Received: from Fedora ([2a03:32c0:f001:923d:922b:1921:2b81:8045])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11dad090sm25950545e9.14.2026.12.09.03.38.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:38:09 -0800 (PST)
From: Yuri <urad3010@gmail.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: Arun R Murthy <arun.r.murthy@intel.com>, amd-gfx@lists.freedesktop.org,
 andrealmeid@igalia.com, aot.lerwin@gmail.com, bbrezillon@kernel.org,
 chenhuacai@kernel.org, chris@kode54.net, contact@emersion.fr,
 dave.stevenson@raspberrypi.com, dharma.b@microchip.com,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 gustavo.padovan@collabora.com, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, jeffbai@aosc.io,
 kernel-list@raspberrypi.com, linux-arm-msm@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-tegra@vger.kernel.org, liviu.dudau@arm.com, lumag@kernel.org,
 lvjianmin@loongson.cn, manikandan.m@microchip.com, mcanal@igalia.com,
 mripard@kernel.org, nouveau@lists.freedesktop.org,
 wayland-devel@lists.freedesktop.org, wuqianhai@loongson.cn,
 xaver.hugl@kde.org, xry111@xry111.site, zhengxingda@iscas.ac.cn
Subject: Re: [PATCH 00/12] drm/atomic: Try to make atomic+async usable,
 and clear up the "async update" helper confusion
Date: Wed,  9 Dec 2026 16:36:51 +0500
Message-ID: <20261209113651.30246-1-urad3010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
References: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:56:33 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 11:11:18AM +0200, Ville Syrjala wrote:
> The weird uapi semantics of the atomic async flip support make it
> really hard for drivers to implement. Try to fix that by filtering
> out the no-op junk from the commit that userspace likes to put there.

Tested the whole series on top of 7.3.8 (a linux-tkg build: Fedora config,
BORE scheduler and tkg's misc patches; in drm those only touch amdgpu and
add an eDP sink wake-up in intel_dp.c, nothing in the atomic/async paths)
with KWin 6.8.4 on Tiger Lake-H (i5-11400H), eDP 1920x1080@144. This is
the KWin case from
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13834 (KWin puts
already disabled overlay/cursor planes into the async commit, i915 rejected
it, KWin fell back to vsync). Arun pointed me to this series there.

Result: tearing works. Async flips from KWin are accepted (1809 async flips
in an 8 s fullscreen mpv test; 0 with the stock Fedora 7.3.7 kernel, where
every frame fell back to vsync). No problems in normal desktop use.

Backport notes, the series did not apply cleanly on 7.3.8 in 2 places:
- 02/12: the amdgpu_dm_plane.c/.h and tests/amdgpu_dm_plane_test.c hunks
  failed, in 7.3.8 amdgpu_dm_plane_atomic_async_update() is still static
  and has no KUnit test. Did the same rename by hand (no AMD hw here).
- 11/12: the hunk adding __drm_atomic_get_current_plane_state() to
  drm_atomic.c failed on context only, inserted it unchanged after
  drm_atomic_get_plane_state().
The rest applied cleanly, full build without warnings.

Not caused by this series, but noticed while testing: with VRR enabled
(KWin adaptive sync "Automatic") the panel drops to ~48 Hz during async
flips (vblank counter, panel VRR range 48-144 Hz), with VRR off it stays
at 143.7 Hz. Reported separately: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18051

Tested-by: Yuri <urad3010@gmail.com>
