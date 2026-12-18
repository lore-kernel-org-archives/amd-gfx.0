Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E75606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6eP8D2t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1F7F10E64C;
	Fri, 18 Dec 2026 13:17:49 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35C0A10E64C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 13:17:43 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c598e3634b5so15098766b.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797599860; x=1798204660; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P++xFfjx/pwayHitd9g7qgFeP6s/+Duk7UFCBWJ9tKo=;
 b=A6eP8D2tvaRQaD887opeJRNS+pRtnYzDiQh5vMJU/vQNmDk5s5MOeeqUvmrc0znJb7
 qWr0jKdJ/e5/tJ0kmGJP2CpALW1YC/cS6XZdJvfIPt0nu8R+RCd+vorBH+fWqTrOjcR1
 QLef2K8ZsJ4TD4+NoEc3GGpba9/u/MmPj7WZHd5BuRzsm0wwxlC8jgGQbnTHEGg3gSSS
 Li4XUDO6OO+QX7QnKnd/B8Nnq9Rgp/lcKUC8ccuc4us8GRWj+fMkpTcDeydFulRk5Zvj
 kpIzbM+eJZyqDwlGm0Hpee5zQVnhW2nDDbXoQJJGeaLw9mh1yTCa3kxVeY5YvE1vTh8J
 9yYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599860; x=1798204660;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=P++xFfjx/pwayHitd9g7qgFeP6s/+Duk7UFCBWJ9tKo=;
 b=IXdib5AjnlE6V5mak1s98eZw7p47A5EiyJCp8FXx/gY4uo6OS7YCRvrZK63uIbl9jV
 yPSFabx0oUAvWMEMkQ79bkE9BtqIPEJZl9Jtj/Vn1R1qOfC/KQdsTMTDy3CyTdi6IHTw
 8/wNpDz71lJJEgu0dfbqT6dbCvFD7wRWKWFbZstS0Ezj118Q4cTrRuUrWTBhKppIw4sT
 Mn283Zc5Xwzu+akV88F4SiUPW1nPXH1LqoAOaDcjGo/YiHTE9sDvRYkPSTvGueymr5SE
 +mP4W7lOGa0cBNCc9vpUGsFRsXZ1wKIX/grridNIDj8osL7TuGT7ZgriZ8Hau1kA6CVE
 y1tA==
X-Forwarded-Encrypted: i=1;
 AL+hErFLthpAhctXDRPVc1aVlUNHjrDOkhy7gadcymqB+qj4Xr/lTMUZV9f37o2tjmYA7RksxaChxkqj@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGoUMMS+P7hQPTQwyAyGBg87jKb7KJ07t9nkw+jI2ziPu2ZLjPw
 MhkFsgEM6dGggjc690/6uYVQOQq9HIt639AG7QcDiAPIFRhRDDpPinFv
X-Gm-Gg: AZFdTZe146vqY4mfb1KyJT4J9rADEKP6LEMjwlHK/LZHm+sdOF/RpQXrLOpCG1Tmhmk
 K+y/7VNjc8I2B1Zr1EJIsTD+HijDXgy2r4LnOUdYx1MyI1++Qzol67TOF5oCxbtLr6YWrP5mMlR
 2DRq76fcJl5ISAs1/VJVj/W6fookGZP0lCjb2PjFBJxyCdARy+OLvo96hFBZ5rEqAIm+O1VnDzR
 GfHkFt4USAMF8ZHqxhUS1EmkDMuACDNtr9wBM2/hwslEDhr/RnOzSYRzC3J5ZZiz1dplfPYQIe9
 SnMEd11cCoL0rwG1lJLb7VV5acKr/U5X0Wew9g1Ci5nf7b72yKJ61uGSk1ihU1hHCe+P5o9DKDE
 U1t3yusw0C2+lRtBNKEIEHSWima7LSEB3yBbIgX84dNmSBnf2yv/Df13btVXfB1GnjjNfOWWYHL
 s2Oy7ijRSkAhyu0ixUV4XXqra0rnEKZXYMkscLTOJ9sLX9dDD4zL2qjms7PlfW0iTpvvSAvF5uh
 F5GUfFoR9WIQIQKAfHXXzMYcFlJhjSB+wJqiaHR/dkDvAHBI5cc82IZLbwE7XRzAuKXfINhPLhq
 ET2/bh7315aFiBQr0TUslRqmNcg+VILU6SvP7GTVfXZJZdaefRP5GMvj2QRE4KmvFuj0iMbR3+p
 wa2/xARYWk5jkPcrMtf2ZF84ns5thvXNZuMK/mdTI6jbQkIo=
X-Received: by 2002:a17:906:c14a:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c56a3788a41mr387041666b.43.1797599860142; 
 Fri, 18 Dec 2026 05:17:40 -0800 (PST)
Received: from localhost ([178.214.243.78]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90741sm265922566b.29.2026.12.18.05.17.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:17:39 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: dri-devel@lists.freedesktop.org, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [RFC PATCH] drm/sa: Stop reclaiming once the allocation fits
Date: Fri, 18 Dec 2026 18:17:32 +0500
Message-ID: <20261218131736.136636-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <657fd9a3-bcff-421f-a08d-725e09124855@amd.com>
References: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
 <657fd9a3-bcff-421f-a08d-725e09124855@amd.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

Thanks for explaining why you drain the whole run.

> As long as this doesn't result in an improvement without KASAN I'm pretty
> sure that it is a bad idea.

I agree that the KASAN result alone doesn't justify changing the
reclaim policy. I started looking at this after a PipeWire FIFO thread
waited 60.7 ms to run on my debug kernel.

Without KASAN, I still saw a CPU time spike every 1024 direct VA
updates. Across 24576 calls the maximum thread CPU time per call
fell from 2.427 ms to 0.463 ms with the patch. But the median wall
time rose from 11 to 14 us, and the worst wakeup lateness of my
SCHED_OTHER observer didn't improve (3.513 vs 3.567 ms).

I used a single VA worker pinned to one CPU. That leaves your point
about concurrent users of the same SA on different cores untested.
I also haven't established a benefit for an RT thread on a production
kernel.

Would you be open to keeping the full batch and testing whether
dropping the fence references and freeing the detached entries on
the same CPU after releasing wq.lock helps? The list walk and fence
checks would still run under the lock.

-- 
Thanks,
Mikhail
