Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F3D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtrbdWpk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48B6110FC3D;
	Tue, 22 Dec 2026 19:28:57 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4444D10E98B
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 10:38:46 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so441394a12.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 02:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797935926; x=1798540726; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:from
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CWnJIUwOcqO46O9ND8eGfzdYB4B+VU/2H1WFO/bMfhw=;
 b=BtrbdWpkqQV+nywR3u1FNU6x6QhCOHXp5TOfjwfG+une3mMkzPpZNz/xdFHqRhla0h
 2kC6raikyUxXrBUmE0YNG6ZtRuwpGa/oCu5pYm8yxk4ROAyOWXHDRT264dx10GG8tK3b
 +gjHaa/bsef/8dn2T4ar2QlYj3xey8vKMz19uOJTxYtSD4kwaJiASMmYthbtP+dyV8Zg
 jx/qS6QAOwStNfu+GeU2rfVxuGNAwzb47ZLQrZXVE0nI+OXoNjI1aiWJ0fn2/nZzQs0u
 HJDRXDlu6jGv76OQ6oynZxJ4bqSWDoeLbUyJPpf8YCaU243TJFKykvgP/MEPpU9NVwa1
 SLGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797935926; x=1798540726;
 h=content-transfer-encoding:content-type:cc:to:subject:from
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CWnJIUwOcqO46O9ND8eGfzdYB4B+VU/2H1WFO/bMfhw=;
 b=JTrTDthZJSIQP/aWAqmqmBC33w0nkqJH8NFMXwiai3Xpc2pOvUQhACopYCWmb5LbTD
 jU1Xd/C8DQ7fJ7ClJYd1SOyfJ1Sizav2rdkNXOjU09OlaojtGlplj4HsOSvA3Et2815R
 hXLyuoqmD+q9V+NxifHOQJoAKMP3tW+bNh+KeVusSNJz2cqg8hc9QPBvta7VlKfb3y0T
 wZcBmoPdWY3dxT+ySSAs/1o731tncoRjzgAFsypEt3JVdig+YqTO4Asx7GS1fqg83Ofb
 BueKvrrVwqPxHh/8b4aUT03Qe7BamcBlzmVksBEdOCj75IOVVGA1aU5dL4strkSRIbku
 emOw==
X-Gm-Message-State: AB4q+uFkVzm/eJKc7N8ATMX06tmxvSeM5ZiHQcA3OTMyf1dyG97wW8TT
 owwN+o99eJqlyiOCCuch2ha8l5nDhwgeqIhmOZRa8JlpUlokLMwp8Q8p
X-Gm-Gg: AZFdTZc7la2mj9YA/8yxJAa8isLKER0/9MDQBKPotrpCjFqoiFJRH/Mx/J1OIZuvWFR
 6f7kwyJeDwQNUsVh3tOpyzZE/+K7Sfac3p6IL/yBbPOJiCZ2CCoF5g+rY4AmDPhaLC4R3kOMvOl
 PkHAJFOLsl4/sFF8gQS2c/7jYavKOnUHFVXCNnxOcw5GCSbOS997xzAp8X71ORcH4XnVz8Zxx3I
 hIRHDOY2ruNawWiXbYqC8xYF4XPGSABYLv1a1f3J1zOkwMueELwN5QcY2v3bDfwLzT0XGgZ49TV
 aSnIUoW+Lk6650dRX6tiKO7NIccaz4ZjpBR7CtbXPxbnHRk7WuwlROlp4yHiOGm3DwJ4AwCeSL4
 GA9RQ7lAw7y51xqlNF1aoCDVFQwyTtdKyMsN8IzIp0oK3F12Q8TxP9uBRQ/TjrrUViumJLtUkt5
 eR40jzeWrHZaS2XzfAQuWGMxM/N7iGs/sKnYiGPaCjO8kLoNv/ya5Pv2zBIq1KgKvIkTzKOC8IM
 y8ssA1fl1lk+Nl5HDBVqyiOZ8g+l4/QPnfwuavpfiC/cXMpXiFoQHE3NtPZi+3Pqkv4/ATFf7hi
 ysNgEZOGxPydb+9Wbu5IAFgmh/+8ImyZ28n5v6G/NydWgqnQDc7R4bpMZoM78X/0apOHZ44ZSaa
 mNnNyZVv0VjzbMcbe2dTYpEzRLydxHw==
X-Received: by 2002:a05:6a21:8281:b0:3fa:6e4a:a31b with SMTP id
 adf61e73a8af0-430dffc7450mr1722371637.51.1797935925616; 
 Tue, 22 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2409:40e2:100a:4791:d8cd:8142:feb:5e2f?
 ([2409:40e2:100a:4791:d8cd:8142:feb:5e2f])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm8492748a12.23.2026.12.22.02.38.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com>
Date: Tue, 22 Dec 2026 16:08:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
Subject: [REGRESSION] drm/amd/display: brightness control broken on BOE 0x094D
 (HP Victus 15-fb0xxx (8A3D)), since 7.3-rc1 (CACP)
To: Chenyu Chen <chen-yu.chen@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <linux@leemhuis.info>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>, Aadhavan Pazhani <advnpzn@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 19:28:51 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

backlight brightness control on my HP Victus 15-fb0xxx (AMD Cezanne,
eDP panel BOE 0x094D) stopped working starting in Linux 7.3-rc1 and
remains broken in Linux 7.4.0. It was working fine on tested 7.2.13 kernel.

Current issues seem to be,

 - /sys/class/backlight/amdgpu_bl0/max_brightness is exposed as 512000
(Aux mode) instead of PWM range, and actual_brightness reads a bogus
value (860806595).

- Also seems to be not responding to any curve writes, setting
amdgpu.backlight=0 also not working that required on 7.0.x or below
kernels (as i only used those before moving to 7.2.13 kernel that seems
to mitigate all issues)

this commit '7b0cc3085216' ("drm/amd/display: Enable CACP on Linux")
seems to be the cause merged in 7.3-rc1

- This makes any panel with dpcd_sink_ext_caps.bits.oled=1 set as panel
type oled in the amdgpu_dm_set_set_panel_type() function, which enables
the AMD_CACP_SUPPORT making it skip LCD type check and fail to CACP
feature support check and returns false as panel is not type MINILED
inside function another check causing this issue (correct me if i'm wrong).

From initial investigation i think it also affects other boards like
mine. I also tested a fix posted recently and it seems to fix it completely.

- Fix:
https://lore.kernel.org/amd-gfx/20261222-boe094d-backlight-v1-1-df358bca0677@proton.me/#r

Tested-by: Sourav Nayak <nonameblank007@gmail.com>

tested with 7.4.0 released kernel with HP Victus 15-fb0xxx (8A3D).

If possible can this fix be merged for 7.5 as a regression fix? and from
looking at code merged in 7.3-rc1 could adding a fallback to PWM be
better than setting false for brightness control support?.

Regards,
Sourav

