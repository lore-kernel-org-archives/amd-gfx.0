Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02C8606A684
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txkMpW/7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DDD410EAF9;
	Mon, 28 Dec 2026 08:25:42 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FAD010E209
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 13:46:02 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so4997717c88.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 05:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798206362; x=1798811162; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yWyjm7+1Fz1z75W9J99Hktk9THW1RH3HWWpsSPhI7dc=;
 b=txkMpW/7esVXx/Fl/N3GMHzzPyUhnVqAGrbg2GZfnWyUANogA9DXDYYYDY+QvtM5P4
 U44LbyEnhE9WYB5HEzTJBbPG9b/txxw3X8zZUae4gXl7fuX+FTJAFKg4umLaKBt78Y/4
 XiI0q1bkItxHbT7FkjSBDgJHddlxAqUbw1gCoCmaNB7cznjn/Dh4zzc5757ALcv+l9GG
 Bin3hsqMi8yP/U37qydhn7UKiOOeCXm7PfaJynjlxWn5b7GYDmtQ2Ry9td6OBH8X4e1S
 +yurnMUzDKGCwHv0GNbVgssuDtU+wkQfEW/mTBZC2JUmufaf/HZBjzgOjWiMx7QclXqW
 6YIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798206362; x=1798811162;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yWyjm7+1Fz1z75W9J99Hktk9THW1RH3HWWpsSPhI7dc=;
 b=akLqVLJukINokJtwFTprptX6glzEF/j24cuZcnbDXSYOH3yacsrubvxi2JtEhN5NH2
 w8dTBqWBCNv8RAgxKa+bo6uDzxXUaIVeze4TV1Sz9NaoEY2Q+AG8jBoc0/YpWJmo+r6V
 8PXJv6wjdY4uPs8GSTRInJlY495Tz8JzgUIuvsNxbqP1BqwhRvkl28XZZcsfCqaz28Ll
 2QlT5bjtGZUZG4kQi1vUBAMPVip2EQGlZTU+KSkwJYzTXw+RwsMPiWg8MorfTv3NAIV2
 dX7C2NnwM6JHQur+PtsGLuzlZTOXokDaUKPmGbwVZobwvh9s8LKzJVHy/rmlLV2e6jXx
 XEeg==
X-Forwarded-Encrypted: i=1;
 AL+hErGGwSLrOHLoGJ7ScPIiB9tMi/WUaJIigw7L3m6gIjEnRGwrrUxRMDFo+t+NjtpB/oBrgTcSrby0@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEpr87cHsJdBQPUA4Er7ARQAJ7iqgYWgW3bohYzPMVM/Nx2IyCl
 uvuc7dBTTy4kFjU8xqePU+5dK/oUg1KyqVEsEANUTX0Y4wn3XGk7nsPa
X-Gm-Gg: AZFdTZdSCwC3bx1Ehu17De+oOeducDKPDQWmVeoocBKRmyavGofFhTK+ppDurhK3diC
 h2bx1Z64THqXhFQ6YaTAFIUpyrPFs7nLWF5JdgYfsMCFQg1KUyDdlxX5LciQQRbFQjgoC9uaTFx
 1IkzTqmdvatXt7zN9CHEcgMQKqB7dTkBnuKXSaND711QzzG6W7KdbglzmRNaYXbuRp67k+V9hxH
 mh0YUrqc/navffLjTvHpD0IKI5TpjWAOMddCCkizFwajdExce9abSU9PBGrsw1Gx2vBjhTxHp2u
 YepuQIG3xqzhl+fNhQ2JJvkyiqTwImGdYCU1M6aL5dWtsD0cN2l352393f4pq6TjXA9PevHXe9R
 wQK4ihJMjT1ys0+Pn44UKZTraGjt54M152ynaIdn5xf5AmWXvuAwPnOWrGyX5uRGnJ5KCqHNPKN
 96tGMnC0nFE8Xa+6mh87MT2D+VvUFxQh2N/ZQn5xwWqlT07QPrLScWQRALc/qxr1plFMKNuIbe1
 tmuvr+l/FQycSKGZnju5zONLX85APblpYxzPH6Do0na+uUsZwQLBNGeem5Zf4iIqMgZS3C/CK7n
 CfpTZDQbAaV3OfOw2GTDHfyrH4aj1Xw0OTGXXcJjMfODbUdfezFEOFxzriEG5CB3ANCKvY4NX+/
 VXhc=
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id
 a92af1059eb24-1c9b26d2bf3mr10978301c88.1.1798206361411; 
 Fri, 25 Dec 2026 05:46:01 -0800 (PST)
Received: from braia-desktop.tail4f0134.ts.net
 ([2804:30c:2737:df00:5f52:bfca:4498:c227])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c49572fea9sm48368865c88.4.2026.12.25.05.45.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:46:01 -0800 (PST)
From: Gunnar Peiter Batschauer <gunnarpb@gmail.com>
To: stable@vger.kernel.org
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Roman Li <roman.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Sasha Levin <sashal@kernel.org>,
 amd-gfx@lists.freedesktop.org
Subject: Please apply d19964f7f912 ("drm/amd/display: reject invalid per-mode
 FreeSync timing") to 7.4.y and 7.3.y
Date: Fri, 25 Dec 2026 10:44:18 -0300
Message-ID: <20261225134418.7632-1-gunnarpb@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

(Resending as plain text, the stable list rejected my first mail.)

Please consider this mainline commit for 7.4.y and 7.3.y:

  d19964f7f9128c3df499c8ce603991ee23163468
  ("drm/amd/display: reject invalid per-mode FreeSync timing")

It fixes a regression from e4dca268eea6 ("drm/amd/display: Restore
FreeSync VCP code check for HDMI/PCON sinks"), which is in v7.4 and was
backported to 7.3.y as 69c40b908412 (first released in 7.3.6). The fix
has a Fixes: tag for that commit, but it is not in 7.3.11.

The regression: FreeSync/VRR is no longer available on HDMI displays
whose EDID has no FreeSync VCP code. My TV (Samsung QN90C, AMD VSDB
version 2, 48-144 Hz) is affected on an RX 5600 XT (Navi 10) over native
HDMI.

HDMI connector vrr_capable property on the same system:

  6.18.68 (CachyOS LTS)              1
  7.3.10  (Arch)                     0
  7.4     (kernel.org, unpatched)    0
  7.4     + d19964f7f912             1

The commit applies to v7.4 and v7.3.11 with offsets and some fuzz in
amdgpu_dm_freesync.c. I compiled and tested it on 7.4 only. With it, VRR
turns on in a fullscreen game and the refresh rate varies again (60 to
75 Hz measured from the vblank counter, in a 144 Hz mode).

More details: https://github.com/CachyOS/linux-cachyos/issues/1267

Thanks,
Gunnar Peiter Batschauer
