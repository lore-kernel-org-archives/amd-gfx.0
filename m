Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35B1606A33B
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYm7SI9w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 224AA1134CA;
	Fri, 18 Dec 2026 09:08:56 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7CC31130DA
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:22:50 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b775568b02so12165c88.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797517370; x=1798122170; darn=lists.freedesktop.org;
 h=content-type:references:in-reply-to:subject:cc:to:from:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WCUKM5xiMy38HsfiHglvtTsJJ5Rd+r24LpT5rH+nsrY=;
 b=BYm7SI9weniriqrfbGouzQq38Nsw3zXZ1Q6dGg0wShug9T7AQ/TOfU06kWofCl9eKq
 JyWe7zea/cRNlAQQslsU8Fljir96QJ8oisG/sz5qPZBhGuyYiExF0aRASEo+HY8iCXM9
 N/zVdcSugF4PQ5MyOLdaAEMGa7GFBtkQXhz0GuW2Yb9oNzkinrnCYQg2D7wEXU+2H7Te
 NyNpDQKxPMRFtVataLZLadwPdMvI99N2Lvr8gJq7E7bIMTexpOMWPzH08mdzbmnGGOn7
 yUSX/Pad6bBMdDFtnfm8637n46822oDQiSy5L2aoW8LPfWXmdnvIG3w2MKoZHfBxid3A
 1NTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797517370; x=1798122170;
 h=content-type:references:in-reply-to:subject:cc:to:from:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WCUKM5xiMy38HsfiHglvtTsJJ5Rd+r24LpT5rH+nsrY=;
 b=o+uBd3761som5DmN47mryEE93R8/dUOR5vKKnYxCc47tXtFzci8LZ1X9NGSSa3z4Ia
 Y8PVxtQSDI8zR51K2jepGYFeTYHFgMULwIqqk3HvxlWBzTdaPfOzDDV5VNHDlz/RfTU9
 1+aAV9o0B6rN3OlwCHx/oprvN/mqQZIjhlpcWmwZDY1AWna1Q+Xd3nuhvd3IID+ttHeV
 Tv75IxDMUW2tZwOa+KhFVo2NpEmxjEnPBQG22GLD9OlsKcPH8rNoVCCDS0QaV+HC8vFI
 j8Pww05ygynhnRmSB9kq+aKfhlWgt2on+vyj0+KpFCeWBCY4agDfBFX/cbrSPMiJIsgI
 0NUA==
X-Gm-Message-State: AB4q+uGltNn3HY8vP8qGdfjhS1Le16r+4FlDQ3uPFM9YLMPMh/X4VaQD
 PwaJSQ+5E7iAEh5AJIhihTDEWK76ABF6ZCLXverppVSvFsuTpH2z6X5j
X-Gm-Gg: AZFdTZefAMzRXADpqrkv8XNOk4JRbSNAVN/HOZZ+V3ykaXE5aceb8C6bHhNhAw2Tx4x
 AV+JyUB7Pcs7HIwScWQNIuaUcSEDXuQQM9JuvAOPXYutZYpNE7atrauiuC3le/pgbeUKUKsVhH7
 dSr8ipRkbXyrGe5bI+WIG1y0kbUZ0pNRMpse8F+az7nj2WUfYIVrOPla6nyN4Xtvr4Ql6NYyCoN
 x5qPpoapwTYpqoNNskStfUVAR2PdLZ5pNbODHqnYpz+D9OZ+5OtJCs/bFcnW/AFFSMKxYAR8Qo+
 doaU00IWZs4TiyWhxPbUcI0DHxBSYTraNWheIQd/dmzfd31mr8HkOVy97L9c5S5IEOQJMx2f2Kh
 39P6myv4IZdHN5I/qwNxLNPl7954RVSBNkJ7wS/Hs8uLwEsbUxQTrrN+F4ljc2bjTSKw043v0kM
 k42NmeTNTdhSjhCI6tx+X0yEbXhdvg3sQSeFpfy6hOiqW8hwLg1QqAVvWl72XkE0Qikk3DpijJH
 HiUjGT104RvL9bihaCVq9zZRO0kxLMyULHKb10wgKHD90JuI9NEzXsjiT04R7dwNvagwrTX
X-Received: by 2002:a05:701b:45:10b0:1bb:a6af:5c69 with SMTP id
 a92af1059eb24-1bc0a6fbd26mr2612597c88.1.1797517369957; 
 Thu, 17 Dec 2026 06:22:49 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d92absm18274196c88.13.2026.12.17.06.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:22:49 -0800 (PST)
Message-ID: <6b23f039.7ca5652b.3363d6.cc4e@mx.google.com>
Date: Thu, 17 Dec 2026 06:22:49 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 1/2] drm/amdgpu: split eviction fence allocation and
 installation
In-Reply-To: <fbda975b-815b-40b4-a4fb-b20dfdc7631e@amd.com>
References: <20261217104745.583789-1-wirsbf@gmail.com>
 <20261217104745.583789-2-wirsbf@gmail.com>
 <fbda975b-815b-40b4-a4fb-b20dfdc7631e@amd.com>
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Archived-By: <archiver.kernel.org>

Hi Christian,

Thanks for the review and for clarifying the current status of userptr
support on userqueues.

I've dropped this v2 series (including the READ_ONCE/WRITE_ONCE changes
and the amdgpu_ttm sequence tracking) and sent the RCU update fix in
amdgpu_evf_mgr_rearm() as a standalone patch:

  [PATCH] drm/amdgpu: fix RCU update in amdgpu_evf_mgr_rearm()
  Message-ID: <20261217141613.806602-1-wirsbf@gmail.com>

Regards,
Li Sheng
