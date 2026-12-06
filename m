Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C68B606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wv2UBzNL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5F4F10EEB9;
	Mon,  7 Dec 2026 04:12:15 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DB8910E2DC
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 09:29:07 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-49083b985d2so211414f8f.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796549346; x=1797154146; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
 b=Wv2UBzNLP4SdOiUEO3r/b0N75ghU9nggjJNRNlcbJX8ZCNBX+cAl+oML9uacf8SV2r
 hWMOGi107l/CNQBZD5mHeDLH856eDaU3ud+2twTh2Qw2pfzXZXFXN9tqT9pc8ayjoDXE
 tnVbLPLPcdhCrarzh/3PqVoI/L/ER6k6SkRtil4fHK/0gVO3n+qtSq6oPcXt1LL5okAq
 c/hNcOYrBJTdRHmYkCrb2fPjeAIGWWPcJu13m05XaABKYg/ZGN2GaelEQR8UwP81b0Ue
 GAQ4MThFTvzpf+R2scgFInq2r25vGALNjZ3DyGKrrTy5k7qmj63sLCD3FNoVNIZHltBj
 2otQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796549346; x=1797154146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
 b=GmGzP+SAUkOpMmvNJHVKOueNnh1OXB2YSOs8KOgKT9PntFLythlrPmJKm0m09sXAv9
 VYVDgETWoAHjEB8UMzA8SLMDp2loIlpct5gsoOe1qLXTWiLzNNP5mmTyRLC9A2vl/fGa
 5FjbSHSdAs09I8Ptys3pPdOuAP8Z/TqWIpUYnjUQoY8M5e4j55L8fEhx7iBfbQ0LeyoJ
 8G8jkJDNR2X9Rnron8ItOTe0G1kIqEoqtlb2g37Isyiz53tx1KrFW0op6yk8HoCRE3d9
 l9iS6SLHmcxtDKQb9BIAA/Yw6T8c+gG/HJMgvGEVmH5qMJrrXMiP8pdRBCvYW77prKB5
 PCSA==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ67Cit8lwlUAtlErNrrGuytKQf5RY4gOPTJFmoohEX4vmoxFD15c6Dp0zs6EO8eIyf1ZG5p7M@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHpg5QQDyzBzXXbOdUV4qgqbYbM2Qq8B20MqCzUpamhU9RtVWw7
 /TIOBSALxbdDYpMXJ1q0z6AZW+JabJdshKLpPoykC10plgDgULBxvtfZ
X-Gm-Gg: AZFdTZfP8TensVimgNSFEhdLyv6du/XU0hOFR/NIYemJRo/HgQqhH9L+LVhZhvkQfqr
 apD0h2z8ycyqgK7/F6ev8cSRroxBvxvS9rkMOK1nM7zfpINR2HY6uPsf0WeuEtIGAXoUFElvc8B
 922TP/OS5tL9W4fIpJHq9CfoK/iDJxI0N5ultggmnanNJ+A+YZBCjzjQBdpX/nMKlxFjdbFSwx+
 i4zhVodndOFtAdO22aEw464b2Dw6gilfvzijp9F3ohI4CL3qSrlgjSPumWUzdSaQljFaCaUdJu2
 1C8R6GWBS7wjRh5WWAZXeL0EQcuVGrtnUslqkrP7yR5kssY5NUUdS9V1pd6N0ZQVQWW3ytSkbQD
 4rWSW89F+mo+aPvbIPyvyXmLCAe/F5OnjA8aamTWsi2xGG6uUAdT2C76aOPOejsHJxsN8IpUz+8
 SYLC12xg1pcboT7b4x9ZGeQins7VJFYEnPlg0VGcj8rVot2VfGBLgnlM5ye2hd3BsVV+2v4cb9t
 kNCOBG+UBNeXNwN+NoTV8/i8yUdGawiCk2LcaKdhiJyctKf9+jiFOI+7pT2EWP1rAVFdyNkWz/x
 MgL+VQoNxzzUa3W6djPDrDt+5MfNgwASKB5+oGzJMyOp9A==
X-Received: by 2002:a05:6000:230e:b0:4c8:1a8:1fb4 with SMTP id
 ffacd0b85a97d-4d42db336eemr10296817f8f.4.1796549345569; 
 Sun, 06 Dec 2026 01:29:05 -0800 (PST)
Received: from Termis-ROG-FLOW-Z13 ([5.156.12.245])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fc7sm17925421f8f.57.2026.12.06.01.29.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 01:29:05 -0800 (PST)
From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
 Mario Limonciello <superm1@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
 Caspar Adriani <caspar.adriani@proton.me>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
Date: Sun,  6 Dec 2026 12:28:57 +0300
Message-ID: <20261206092859.29516-1-saif.elden.hatim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
 <aw84eTXIVXvRtVKy@kekkonen.localdomain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sakari,

On Tue, Dec 01, 2026 at 11:13:29PM +0200, Sakari Ailus wrote:
> Just a question about the cameras with AMD ISP4 -- the isp4 driver in
> upstream doesn't use sensor drivers, which would be consumers of this
> information, at all. Is there an intention to change this?

That is AMD's decision and I don't know their plans, so I'll leave the
answer to Bin and Pratap. What I can say from the code and from this
machine:

- Upstream, nothing reads the endpoint properties: the capture driver
  does not parse the graph, and the ISP firmware sets up the sensor.
  amd_isp4 registers the nodes and creates the sensor's I2C client,
  and amdgpu looks up the "isp4" node for the capture device, so the
  nodes themselves are what patch 3 depends on.
- The clock, lane and link-frequency values only matter if a host
  sensor driver binds. That is how my out-of-tree setup starts the
  OV13B10, since the linux-firmware ISP image does not support it.
- Pratap wrote in the GZ302 thread [1] that the sensor-agnostic driver
  will still describe sensors in the amdgpu and amd_isp4 tables. If
  that driver stays firmware-only, patch 1 can be dropped, and whether
  the endpoint values in patch 2 are still wanted is up to you and AMD.
  I am happy to respin either way.

Bin, Pratap: could you say which model the sensor-agnostic driver will
use for sensors like this one?

[1] https://lore.kernel.org/all/lWYl1YJwDSh-q2Ew2f8b0BweQ4V-SUnPMSMurU5gT1LkqVdrmWFunj0sSgjC7m66bORBAD_jRCFTt1_ZOkotOMukY46rI4ayYbIfPQq4E9U=@proton.me/

Regards,
Seifelden
