Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6CD606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 20:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiKKlyhh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B797210EEB2;
	Mon, 21 Dec 2026 20:39:35 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E97D910EEB2
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 20:39:29 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so1035515e9.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 12:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797885568; x=1798490368; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ov3lQc1LLKfbx5K8RxxxQaMBdQOfKc6Zjh+XNyV6WiQ=;
 b=AiKKlyhhnV+/n8MBqWhR6ydHuo+6hJekr06FTGMt2wd6yWZPJlALKsea3EcJxmpcOk
 E1DsokqocPOQzKWYZkTUgBxxFrfstJkawlOrSmNFhXWMFxv9DhtlEAHspR/SGU55dr41
 8s5jnzAkoCAUut0TjnCh381R5ltPr4SPQiZepqiJnRk+UOHQRzesUa5NQuE4U7JZEyJD
 3V7JNuRORt+ZqPgxoIp0fnzv5zeIx4YBY2Ynm+2KalMVNY9wBPG/SZx6vweI6A26sV87
 SrQV9nQiv0u1JZ9tkwqdRDUPXDBAoDvRY8U3C35nD9wNT0vZ8InIF7h7KF8PjySFDdj5
 Gqzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885568; x=1798490368;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ov3lQc1LLKfbx5K8RxxxQaMBdQOfKc6Zjh+XNyV6WiQ=;
 b=R1Wuc2D8GqIj16QpT+JQpfczSrla6KCIfU2BADFyGZZhd3dsBH2HK9Yx50JZ0WMwGx
 uS07np1rLuL5y99AdO/5HsefiKTtiFAkZ18XaA1+w0k2hBtDZWCcZmLDUtJeD/stDK6F
 h/1mO4Uaw3g3xBszX5V6xbmKp5AzGvAI1WCLn/JgxmoA5KLyNHMyMoFsT+GQIzvA/2ca
 /V9dOTYQG7DUijLuZiTt/v2u17o3KB+l7H4fldqxdcQj7CwS+Yk83Wv0ZGA8nAh4/HST
 lbTiC7lYgxFXl4JyH9QlysCgjeSwJR8kxfXz0AvP12zEaDeLy1IquK2pwyY9VMTYUqSU
 1c3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGu0RxiR+iSmLzGxAOqcSWW0BZRq0m0n8uS86McrISbN61FS0LX69Xrf2VEb+yjSO/gwmaCESWH@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjNjnWPgFzYdND15LS0xBHKGZc05UTPbJf/wBBdZjsd1JphzBW
 pq9Kpv6EMWzliJP2n+2urPtxISron//Q35oC2Cm7Zvkszkmwhb1CyFV2VytItQ==
X-Gm-Gg: AZFdTZdHD/VCS392Xgop8HAn63Fy2sB5x0Xj21jtVJxkdciDMmPoSkpLh+sBhJkNZB1
 OzirOUskjhzN55DQEgSA72UWoqrhHGlC2cTt8SU48NpdX/md8g60iF7AnDTj6yimdQLa0D7FOiG
 n38q0csN/6Q5tKkbfjx90/mqnOORVDBPXKzjlBHpQXL8cKGPyGKOoQNkNL2jeFt38cNJqZ1jB/p
 6iAout542UbMGwn27L1hLeoqSecd5CUw33yBRDjK36vFPX8dlm7bo+u0EzZrdXeB9nVcgMYuBAM
 Fn9Ldj/WfoxTeyQpOMf10wQDqYAmjJfIIsIC4Z2gm60qOXKQf5uUxurrsbwOZeG0VoNA5C+B/Lx
 J1oMO7JCjJtIolBr/YfsDJCZI+g1rRovjiCz1JeoE3d3i8xULA/yEZ6NqWDLYbzlu/oYo8RN5HW
 Qy+HKYx0Eg5ob7Lqs6D/6iI3SdyW7XxqxqH5zxtwK2Jx806gJRTWbMh5PzGMWmJJY4YJ9DEmAho
 k3/uq9qlUwHmr95sblUiUs6WnBIeBtnM465L2lXWDgXiR+mozXEoNSdem1YDOlHyVNt4nnlWgQL
 Dt1MxP5d/CvAvw7WHiHstuvr+EV5QQudIkNSvE2ZisvTgFoLiX0V9YX0JjOE8AgXxJXtxgalVkk
 2kYYol0wexytmHNUYmHRp2UtCXmkWrhsJD1N0
X-Received: by 2002:a05:600c:3e05:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bdb255768emr129440635e9.17.1797885568253; 
 Mon, 21 Dec 2026 12:39:28 -0800 (PST)
Received: from ?IPv6:2a0a:f640:1900:d5a8:4d06:2c3b:e4e7:56ff?
 ([2a0a:f640:1900:d5a8:4d06:2c3b:e4e7:56ff])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm187953855e9.2.2026.12.21.12.39.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 12:39:27 -0800 (PST)
Message-ID: <e3c8d3366309510c94ad801d2890ab29845ec52a.camel@gmail.com>
Subject: Re: [PATCH 0/3] drm/amdgpu: limit the collateral damage of
 multi-ring resets
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Craig Andrews <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>, Christian
 =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
Date: Mon, 21 Dec 2026 21:39:24 +0100
In-Reply-To: <20261221060209.195066-1-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Mon, 2026-12-21 at 01:02 -0500, Craig Andrews wrote:
> On Polaris (gfx8), a compute job that runs longer than lockup_timeout
> is recovered with a gfx_v8_0 IP block soft reset, which covers the
> gfx
> ring and all compute rings. Seen on an RX 580 with a Vulkan compute
> workload (llama.cpp) and VA-API transcodes (Jellyfin) on the same
> GPU,
> innocent processes lose their context in that reset:
>=20
> - the multi-ring reset treats the running job of every busy ring as
> =C2=A0 guilty (patch 2),

This is not an accurate description of what it does. First,
amdgpu_job_timedout() calls soft recovery, which kills all shader waves
from the timed out job. Afterwards, jobs from other queues get a chance
to finish before the reset (and no new jobs are allowed to be started).

I have plans to improve the mechanism further, but there is not much
more we can do.

> - a job completed by one reset can trigger another reset (patch 1),

This is a valid point.

> - a short job starved of CUs by a long dispatch on another ring can
> =C2=A0 time out first and be blamed (patch 3).

If you want to really solve that then I suggest to enable enforce
isolation on your system. Without that option, it is actually
impossible to identify which job is really guilty.

Alternatively, if your compute jobs are actually not buggy and don't
need to be reset but just run for a longer time then I suggest to
simply raise the timeout on your system.

Hope this helps,
Timur
