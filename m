Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D700606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 04:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=EsV4cOw0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B58610E071;
	Fri, 25 Dec 2026 04:42:43 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49C9010E097
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 04:42:38 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38af265f23cso6748386eec.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 20:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1798173757; x=1798778557; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
 b=EsV4cOw0HccijDiUBxAe5u/7AjhYAutPDnROksH5wYJSD+Y9H5YN6u8b+jjKp6VJa/
 9l6MZD77CkB3l5NOhAb/riw0boOyC2M4yfUCOgO8eCHvPW354VAWCj958XMXGqkRzGCI
 lYGMQ/axF0BuPSrXg4/8mZQjItwW8Glykfxna/JibVeMFKXune6S8nodxA/faJnMP51p
 LupJF1tjDbMZufszDSjeEhHbsSlLxqjYCiEToM6wsykQlwtN6erYJP6wGFSRIeo4u6AE
 NRDi3nZMLjp+cnSefTxT9IraPa+Ffux6RXhJUkFmt7G5jwmcnC7sW7aw+sMGQKewCTT4
 NngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798173757; x=1798778557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
 b=KrySiHNr6O4xhbLuLFLc3xHVeq/236vCuLqPrL0+quszWoEEU+CgLrOFl9uYrv1juM
 hqt79Fl3/F+hq8NnwLxZB6VyZLLaxZD5I89F4a9/jxGjx9vj4NPKpD3jLYgnW+e8bzgr
 HyJ466SoWo0B64MAuw2QPSuntn1puWM4Q4t5b5xoVV0hJ1ZR3U8IzyS+i3Ehd3NkRWC9
 p3++iUIOXpyNsHA5t2NGZxexXh4YQj2e8j7JfHaRJJ2TZgXH7OfanRM3XXMNxI6sto9J
 J78MbxYcXTqwlz0xpKjNQoDN1+ktm3ZVD7gZFKgTdKy2bwey7omSQzRcwQtM5yLFoqoE
 MgFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFerNTv/7rAgNgQOJPokb3DP/UIQfPwMw1pJyJT1GlZBgUHcTLdtiM7qSWJzQ9GiC5KgUE7vff7@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHrS0HqUosLNMDkGuscuB0z/NWnvdr9rCajW/6rt9VEIs8tYtJ4
 pBr4b0Fo3aZFV5lCVp+GxN4cWd2r3bVfvRRSlshOW/4NTYztVq6NGIdW1mQXo2/ZBbw=
X-Gm-Gg: AZFdTZfYmAowvwzW34OGeq71CboUlsQn/EdIPpUJ3zQQyh4Tr5Jt9UQTYJJ2HggUjDG
 ocAYtrx5qseEJG3lyr0hc+K+SO4Vym1LlC6/fhfNeL+tfhRA9ZAy4AyQLZXaI3GizE3mwET8ruM
 ddHqW8408OkLtCw4P63aLl4odqvgE6K01OeLBLZNGZh8rkN2VRzuTZiouViahlXFT3HUTLwodEC
 xUQT6NQP4vovfoU9+tFGTkUyJIFFFyqMY/L6H+mfKFHxmhuxjH3zJeZHEkdkHhj9UfwT88XosTj
 5towoleFZs6vozCYhHkDfSVDVyuWbhZHcRxSFxtNuCHDgeMRLrSmqaXIqjv1uhEEot413Cdjfxc
 Tb8/Sgx2sZCFRr7aes8MtpTaHgztNkd2jegbxHk3J2wAYe2MlV4eH/utbgy6xdMgmrO25gkmpnO
 fJQ8V1AczgQpPZ8mlDOfwVgaUH2DCX6C1kBwy9BJ1qtzoSQ2hEqEfpnDojceumhyVE1hiDgdAzC
 rw/gFBP0we14inRTjn37Q4z6HHrnDCPC1vVV516b0EiICIPy9ixHy8NPEmmlqglwuYdQ9w+AblB
 Ris2N6YE0UdFXX/aG1Y3Z8GvoTU9vROOj1HXmjWZIWkM2B8dmaVx6DBABmojEcEXZKQwHX0a6P+
 FlhnWxLVKaqvSEm/WMOGOTauQ5WVfBDJnkxQedEqbhi/0J0ca5g==
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id
 5a478bee46e88-38d013b2501mr13573271eec.17.1798173757178; 
 Thu, 24 Dec 2026 20:42:37 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au.
 [112.213.188.224]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm4345462eec.9.2026.12.24.20.42.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 20:42:36 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Len Brown <lenb@kernel.org>, linux-pm@vger.kernel.org
Cc: Samuel Zhang <guoqing.zhang@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [RFC PATCH] PM: hibernate: Resume devices when the image cannot
 be saved
Date: Fri, 25 Dec 2026 15:42:27 +1100
Message-ID: <20261225044227.50301-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225001229.42119-1-8@tle.id.au>
References: <20261225001229.42119-1-8@tle.id.au>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The automated review of this patch (sashiko, on amd-gfx) found problems
I had not: with only the main poweroff and restore phases run, drivers
that resume in ->restore_early() stay suspended (ccp), and drivers
whose ->thaw() already resumed the device get a second ->restore()
(vmwgfx). I checked both against v7.4 and they are right, so please
disregard this patch as posted.

That leaves option 3 from my note: an event issued before
thaw_processes() when the image will not be used, so that only a
driver that skipped the resume in ->thaw() does any work. For amdgpu
that could be a new PM notifier action handled next to the existing
PM_POST_HIBERNATION one.

Before I write that: would a new notifier action be acceptable, or is
there a preferred way for a driver to learn that the hibernation has
been abandoned while tasks are still frozen?

Trung
