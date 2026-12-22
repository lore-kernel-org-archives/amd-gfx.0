Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D7A606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVy5xBw3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73C9310FC79;
	Tue, 22 Dec 2026 20:21:10 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4288610FC58
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:21:04 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-681efff34e1so1139102d50.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970863; x=1798575663; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gd9l3gHCeWwDiz/QHWRMT34Hejx3H5f7SLoVEeLbLl8=;
 b=zVy5xBw3T+pQDhVIhnW4xYIVaLKAIWKAheYRykvVKZyABsmX41rpJNesnLFDulcTca
 X/esB7ypuop9664yd4ycvy++kfL6a5dR3LAZVTP8p6LKafwNcowoaYrkxbP6u/98k6yD
 p09LheuHHW2eBIIVPaLzq596+rOOPbmlk0rq+Rw5ypTvgve9jb6IdSmU50AJFT+8JGoB
 uYsWhgylylPIP5HwFlhqqa+fpEW6a0blwDaB/sGMxB/SCtXXHT+pbDqxrY457gcGG7NQ
 TWH2qggmFr0o19y4ps2mdb343YAhulMzA5WY1AwvTpvQsALBwa5dsIWJvt+8lG+33r4R
 Wl5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970863; x=1798575663;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gd9l3gHCeWwDiz/QHWRMT34Hejx3H5f7SLoVEeLbLl8=;
 b=K2rQhykSyrjlnbfEYQyPPrQIq4HO4RGj3w+Nz34tQ7w1s84PS6BR1tXa8Lllk6pPWw
 K0LV/PpPUXJ5qsSUsb/2Di3gqqXPyqI0YglExaao8WJt60JrQGE7aaKO9gMRyzkha4Ki
 Hl+QVg3X53OmqmN581fucwlShsghJbHA+vSRgt0qu7yB6jzgAljvzyY/c4VRhOBeH2Mk
 WiAt5PXs6tvyhdtZcFSExQvFm1Q5xfUlXDJqEgJtgyNdi5kFd5QfQSMx0LH47RBUgmGO
 hYPrWkWT2ceT2iZstPaJYmA7g7swvNf/gA2zzq1wzQEOl2nBXRTJFP1jY8rn4a4icTz4
 W7uA==
X-Gm-Message-State: AB4q+uGVHZhORcc1U+1+Oyc74YbiN8Ol/BbDuSsa0swsLDjHXQ7iXgpA
 1wToW6+1HmHCJm6IRu5BZtb4wgKb80pEl7sAidT8n7RxOC+Ag6oC3oPg
X-Gm-Gg: AZFdTZdzf3AF4LpaKf8dtUupJuPZU6v3FugogI6eiv3xpW9KE42k9a+9lHUx0JzI1ow
 B8dBbkJHN7FhjjD8gLFG9xAzCBJrqBliNnKC3THJwPcqxWyGeTbZqDy89KNiiFgxBa2L2ZOWfN+
 V+v84Zpoe+7L77bfa8/JhaPnF31SmkDxA9nwV8zYCz9FfBvgDuGjzW8gkFRDlKooqHz/P1pvmJJ
 HXSPzY70rZ4XyYAitsKL7/VHHJFCoAmay3oWZUXOlxuJtbZ5O/mdLZNOH4pky6wljTjws0tV9nX
 OBvfv8q7U8etBtnRaSqrUq8r2oKQcMcMJUXnUn6uHiCEKAGL+SbunrAMdR3gy250pxKwaRkHm85
 UByMZyh0H3UTOxo9FLQpkqqeBq4Y0HavYRrQmYNX/XC9kwSGwDN2RG5rWqXcCdwRdq2rp7AqGoj
 5ocL1N2lghGINNuzlYx6oAmkuVoDYbIShbk90mx2HR7td+67ZFr2nziXbZbuGy0/o9sO/9RKYbJ
 6YJfbNZvY6ahYIJXvMjjRVsqHojCaRB1j7quaAMvHF5Ngj2F+fpp7g15XlVaIxlUTABiEZHzzRO
 j6aD00zQFo0UK2eW/+wo1tLPMAKUBKSAvWhLFXBaCiGJJr+uTHl22jtzsYAMPltVjRWFQ3eoy/D
 HF/QjrJnrlVvyTXLXW/Sf45YCtAUbkHKRSvrHhRmsyuqoTmDoT0G/zkAW5d7vnus=
X-Received: by 2002:a05:690e:b88:b0:680:2988:8d9c with SMTP id
 956f58d0204a3-6820ebdd429mr1427696d50.86.1797970863141; 
 Tue, 22 Dec 2026 12:21:03 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94bd9b0sm4593291d50.9.2026.12.22.12.21.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:21:02 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:21:01 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH RFC 0/2] drm/radeon: vramclear parameter to zero new VRAM
 buffers
Date: Tue, 22 Dec 2026 15:21:00 -0500
Message-Id: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3SQT3aLElNT8PN2yosTc5JzUxCLdZNMUA8uUNBNj80QDJaDOgqL
 UtMwKsKnRSkFuzkqxtbUA3jx3hWoAAAA=
X-Change-ID: 20261220-b4-radeon-vramclear-c5d09df437a0
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1403; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Jk/WV7ObUCpNNPgl4eQs2Kp9DrN7E8pEXtW0IqdLq9Q=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bq9dUfyk9r/MVzvNaew9AVzHjmxZ9ezIucXM8r0Bk
 4I7Fc8adkxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAprp8PsM/s4lTko3lcm1fTJ6tlb3xVPHJo9dytKR2/Lf9fPRTZ9TLxwz/g/ftSX/
 tM/NK807mfoPvnp/XxJ8Ke2Ht7PlmzSYttXNybAA=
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon doesn't clear VRAM before giving it to a new buffer, so one
process can read what another left there. These patches add a vramclear
module parameter, off by default, that zeroes new userspace VRAM buffers
with the DMA engine. Only rv7xx is implemented.

Is this something you want in radeon? If so, should it be on by default?
I can add other families if there is interest.

Buffers are not cleared when the DMA ring isn't running.

On an RV730, creating a VRAM buffer takes 115 to 137 us instead of about
101 us, for sizes from 4 KB to 64 MB. The fill runs at about 12 GB/s, so
a 64 MB buffer is idle after 5.7 ms.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (2):
      drm/radeon: add a DMA fill hook for rv7xx
      drm/radeon: optionally clear new VRAM buffers

 drivers/gpu/drm/radeon/radeon.h      |  6 +++++
 drivers/gpu/drm/radeon/radeon_asic.c |  1 +
 drivers/gpu/drm/radeon/radeon_asic.h |  3 +++
 drivers/gpu/drm/radeon/radeon_drv.c  |  4 +++
 drivers/gpu/drm/radeon/radeon_ttm.c  | 33 ++++++++++++++++++++++++
 drivers/gpu/drm/radeon/rv770_dma.c   | 50 ++++++++++++++++++++++++++++++++++++
 6 files changed, 97 insertions(+)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-vramclear-c5d09df437a0

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

