Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24491606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=jILhcTMe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A956810F62F;
	Mon, 14 Dec 2026 13:55:20 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3A2F10E574
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 12:05:12 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c5336a723adso301370166b.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 04:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pardini.net; s=google; t=1797163511; x=1797768311; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
 b=jILhcTMeRsiQs4y0XRdkbQh2/tMDN4eRmmq6+RreFYJT/Oj9GbO19jVmjGLN1Y1sZV
 Q+mrrG5qjtfwNw6Lr2CgU+ZSO0n7hC6J9HFeqHRN2EKOvY+A+cLIELtz0tyiD8y433dM
 tRomzcfwLvULqDVSl3NSH09TCN+5I8qJcU5KK4XYFz4eJ6M0PUIUAaBvHS1AvtZF+z8A
 cfPCnJ/y+bqr5jyIH4N+UxRzUs17w+toMmxwRjSw7E3RYys2InYTKD2R46bvODTMBjTG
 xeWWCZMTfMc8nQVvY4mIow451bNRj/HKpoYhdBY48VtBLEoOM4jdmgfXITcYgiogslqN
 XeMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797163511; x=1797768311;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
 b=mDGkcbXNlsJsulGYhVzbSrcXbBQtrJuSm3EVzaFqGO7nubPen4sUYjU0bLlVLKRXW2
 bO/CgVbvCxF+0nUNpiaRj3R3gKc6Rv8vyk/Y7M9IhVKN5yEo9v+AkolzGHX7vBaLpiDx
 qiC1EGH9byNVEoOit2L34MSZc185sHnzUVRoElXtTuKCb1wHg//FSWZprYU08U/lTujY
 lh/ootkUuD528aeFlbYcC/6t9Dck7RlOap5+gewixHJpbDAzHAKvBzprH4lfKm5fjFbv
 qTJWqO2ZXRxmKWKCXE0KVkaX7DgsKKL2iKSJbR3IFZlXVUhnB2Tyd2gt+RpiWcvxVPWF
 Pqkw==
X-Forwarded-Encrypted: i=1;
 AL+hErGVz7AgjaCHchzGlxdH6KE+zU7GjfDU9okq/XhOYny4Vqbr7lK0NmjXzuRRE/R0fAdIAqy+fSOe@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG5SOf6gi6ZjrbdIvfmnqC/Tlsdl4tHBTuatd2BsxbMezYJ4SKQ
 CsPvVBKaNMvwpOkwyzIDn3JAXBohR/qf5LjGe7u+tYxwSc8NFGapnNeWrHFFfiX7OQ==
X-Gm-Gg: AZFdTZde0ulFpHQN7yXFur4L9kBdFUPMIUFjX/r4aBuBb0N7IaMceOdX5sOBYOTz8oN
 noE6vTqFo5jXUGHSPkRq1r73spfcP2DbhkJu/EDiiyjcEMzsJhEm0QUKYUxt8DSsroFb0oMOhXb
 myvv9fD8fVsFJ6HjuY3UtyadPYeoHRZagGuXsg2qZ1j0JTFDpOl0t5C2LUewW1LHftBmx5tADvF
 RbtbBeOhPokxxKAFcuaBGpb8YoWTeXFGY3DpJw1kgBmHxNoOMseRmArrGKzflejxnq29qAhJyP7
 SyF7N8X5jLgnr2SRqSxuS2PN06mcat+GfLmZ6EHgLvnYhIWVzGsOxcB4i4lVcobIpaUKMYR/2FY
 544c6pS8VXl58jRADBlyX9rImAfqjoxteMKPK/blffurdtK+bcectDlV4mJMcS/uU7n2ezmMKeb
 HplFXVaPfcyu8OssuOfg8LkyDaPRFNR+QOrc+ZhpRd3232uWlMD9JeNBAkdPiOyeC/NGB/s+Xma
 w0z11Mym767CAGSfgCv+vwAus4UXCTJki3chZJhdYcOlBdxpwAEOxZ0rwVEa1znhm2a/JExum6f
 K1tBvxV/YbWBEaN8+rSBUNlOD1cuz6BmLfjaL/So0T6rRrZL8Nxb4bntodrBqgCyIJqLbb80WUL
 0i+4TzauyDel2XgMtw950cez1UjOK+wfyGXX8ez/cq1bTtY8FpBkrhZbePnClmd2CveMvP5SY7f
 W4qw==
X-Received: by 2002:a17:907:d0a:b0:c42:2f4e:522a with SMTP id
 a640c23a62f3a-c55edd8a1b8mr228248466b.25.1797163511169; 
 Sun, 13 Dec 2026 04:05:11 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:30a4:f750:3818:f3c5?
 (2a02-a466-4d7a-0-30a4-f750-3818-f3c5.fixed6.kpn.net.
 [2a02:a466:4d7a:0:30a4:f750:3818:f3c5])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c560168150asm58700866b.11.2026.12.13.04.05.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 04:05:10 -0800 (PST)
Message-ID: <9905e3f5-0600-4b08-90c3-cb01ea43bb9c@pardini.net>
Date: Sun, 13 Dec 2026 13:05:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16,1
To: Andre Eikmeyer <dev@deq.rocks>, amd-gfx@lists.freedesktop.org,
 Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261024162109.307247-1-dev@deq.rocks>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/10/2026 18:21, Andre Eikmeyer wrote:
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level.

Tested on a MacBookPro16,1 with the Radeon Pro 5500M (1002:7340 rev
0x40, 106b:020f, VBIOS 113-D32206U1-020). That's the other board ID;
the tests so far were on the 5300M. Fedora 45, kernel 7.3.8-300.fc45,
with this patch applied to amdgpu.

The patch corrects the levels at boot and again after S3 resume:

  amdgpu 0000:03:00.0: UCLK level 2: 736 MHz -> 598 MHz, as trained by the VBIOS
  amdgpu 0000:03:00.0: UCLK level 3: 750 MHz -> 736 MHz, as trained by the VBIOS

With it, the desktop is stable. After years of trying, this is the
first time Linux has run properly on this machine. Thanks!

Tested-by: Ricardo Pardini <ricardo@pardini.net> # MacBookPro16,1, Pro 5500M (106b:020f)

Thanks again,
Ricardo
