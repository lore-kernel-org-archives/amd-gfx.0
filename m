Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A49606A693
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dndhY93x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBD82112B1A;
	Thu, 10 Dec 2026 13:59:57 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA2FB10E1D3
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 03:05:27 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso1800685ad.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 19:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796871927; x=1797476727; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
 :from:subject:message-id:date:content-type:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
 b=dndhY93xyoIopa+mwTMa7zbcKmHbQFHgWxgMLdg5VkUF/zcCRxQNItx1daRjv4moLJ
 X4bw5c7cE5ZNmczRLnu+HuSf+tapSztF0t/v7t/XG6zchcr0OaRvrdIqzSnipsQaJIy/
 4TjXHERxCXQxC3148KLuxKwlK0Pu4sIo/xdw8NYda5VnexGJ8IZI+G4CWesc3+Oaxzag
 cZ3A3BYM4tzFS1HUGdoR1VeqMu0K7eK7g1zzq2pzWCn+ljHArCFD3MlvI8L1Ryfs4sWH
 UlC9UvGjq1ENBlKNssJCD1rqsqr0y8vAp04mK2QhOmuK2Ea4BS+4IuvCZMw4Pdu01J6t
 i/lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796871927; x=1797476727;
 h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
 :from:subject:message-id:date:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oKC0CDqr2IdmCMPLl19Gd8irpramoChpFP+cjlmqr2g=;
 b=U+Zb6+5fXYl7Bq7yl9wYRqs69pAFmBHUCYYHWz3hrztdxix5URNeDAKt4tiS5wJtpT
 3tqBbezsH+0uIFUcgbxFIlkL/GEu4uTsNFHYUQtLMfD7qVETRR/g0e081gAYNdxfQr50
 Hh0Ixor5tYl/6vRGBWK5qD0Bldn/a388ui+ssqOiPI+vdzZMod82vn/q09+2oC8mizYw
 i0TRCYd/cU0GBQ4bmoT5B7HSliUw0QoUV6gk8YN5eu4q4xvmElqVVdLNz0Ssh/tgDrUD
 4xoqiHUsZ6QhouOXswh5bgTEhH3MhMwTzfDe/Q7bJVT7JJE2ZzjYApwBM6aA/NJ0lf2J
 T2Cw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7+0XhzM0XG0ZLdIAKeYRczJsBml41qzeX7VKn/7mZ2mpDktfTS/2fvLGfwH/m9yoJtgrAE0yM@lists.freedesktop.org
X-Gm-Message-State: AB4q+uET8GeZkSlezX3gjIw6AFA0WfdEntj0kJEV+2BfTSfpI4wfQe5a
 Vk9eljHDKuefv3+hH6BWIWig5vFceY+PaLGY7hz6GacgGKx64r10nC6u
X-Gm-Gg: AZFdTZdqE4A4I27Bj0r/hGBQQmcZTpzebqTyQnT35sTC2osCRZOX3kV8G020cSka82a
 Gq9TdYhDqUNcQbXgOj8fyTO7e1RHBbbP/rCfawWdpzfp1+/Mesk0sbkeClDIuXbeFl4wASDbWT+
 3ej8IZIo6e+VeV2HKv6SeVdvy6F0mmLvoYl9d1JJ5pOnaSLSIbXWDW+5WXLxyP4rImXGwrdXur4
 blqkVbr2ao84wCN7E4cXbcUe9XGV3nWN4beeM9f0PxJRuT7nRzE6Ej7xqlow2jvTqDVuX8Y0HbQ
 mLmi0+yhC2TwomNU8r1CA5uECDMHbVstV9owgpAdSdmtvC664+c8UTNydRsTS1U2XaKnkQzXOF+
 Oq/CldnKHZMet+rtKj5h5epB869grjKM4QKvy7PXvfimPSXuqXhRzlsD2nRUhL9rEzMfDTwIG7d
 MKBj/Sse6lJVz8wnMO2XvDQzjZ7/LtwSTz/8NHcH541WiZWOzcdPgS9kDsskhdQNlvSz7Kgary9
 DB1CmoVNYbeojQ/RKbbT2AHHsvqdbdozn4yGODhrxhGdYGdC2whCddSdGpmFonz58B/Y0aGqUKJ
 vFPGzwkJMblNNCKifdBCcJ9oAlRydIADxZeZH1C3a0uKvjmtKzcPlkfsSmvIo9H8KhIe4Lf51gX
 XzzzHzQABY2UPZPQWtn9r+bVitWdKi19ynA==
X-Received: by 2002:a17:903:190d:b0:2ed:ebc:460f with SMTP id
 d9443c01a7336-2f42c42ad0emr54399495ad.33.1796871927337; 
 Wed, 09 Dec 2026 19:05:27 -0800 (PST)
Received: from localhost ([153.61.198.250]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c555bsm28371365ad.28.2026.12.09.19.05.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 19:05:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:05:26 +0000
Message-Id: <DNGPXR3AYFTK.2L9X9P3QCSQC7@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/7] bpf, fork: fix use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel"
 <riel@surriel.com>, <amd-gfx@lists.freedesktop.org>,
 <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <bsingharora@gmail.com>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <yonghong.song@linux.dev>,
 <martin.lau@linux.dev>, <song@kernel.org>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <jason.wessel@windriver.com>, <danielt@kernel.org>,
 <dianders@chromium.org>, <kgdb-bugreport@lists.sourceforge.net>,
 <sched-ext@lists.linux.dev>, <linux-mm@kvack.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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

On Tue, Dec 08, 2026 at 01:27 PM Chris Mason <mason@kernel.org> wrote:
> - Patch 1: BPF thread walks.
> - Patch 2: idle tasks, which never get a new parent.
> - Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
> - Patch 6: bpf_task_real_parent().  For idle tasks, it needs patch 2.
> - Patch 7: a selftest for patch 6.

Applied patches 1, 6 and 7 to bpf-next.
No idea who can land the rest.

