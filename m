Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571BE606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GErlPlS9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D84B810F25D;
	Fri, 25 Dec 2026 09:34:15 +0000 (UTC)
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com
 [74.125.229.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AA8A10F1B3
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 12:05:32 +0000 (UTC)
Received: by mail-dl2-f11.google.com with SMTP id
 a92af1059eb24-1c06e85a231so31237c88.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 04:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798027531; x=1798632331; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
 b=GErlPlS9pGG2WvnpVPwIT2L2DUmO4p2ql4PxWOYNS79UtqCpKFtn+HeveDjBlva+Jb
 p4Ond3I93b8/9GfDwdPxR5CjFgxrlOqA5VTdmSAbdH0sUx/QNf6jPBsVwZBIWZP3sRa7
 zOJu+Ypg3a25O1Tgy6SZVZpqiLflyLxNLN8l+YtQB/TB/gs/lYiN664oz5tn88abonwC
 Ucy57vzBcfyTISsT/OTRFIs0DBdz6hBtCwoKTCSB6IdZSuxfWhk3PkRtogfz30DXyRZW
 PYqONPe6wC5Z3fdoRG+y6G2QZdp/HP1gKaxASBXAsYwHg6tXa1TVHZOkjeFhqP2zNYiL
 EopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798027531; x=1798632331;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
 b=plJEpDg1UhA6FLgg1r0hV0USYIWXHIhxgv3CWAYP+msyyBvm7etYl95yLbXn4rnaS1
 pQwdCGgoEea+7iS29+bqcvUVMMTcF11CE/VgCV1vIgbOBOTZiA6iYssh0JYdI0VQK5gW
 rzW5CbIsg7aUNj5EuqgBcs6jlBh1SN+EsW0n/Z5dZh3U/906fIWbnjlyHrO0pVucxTly
 FJ7kdJls6h5ipx6FtFFSc9yVtARjOXC9YG+hPVPGmChZmXWbZHjiQbqp1l9Pv/+tp6Vx
 nGWeLPzLsX6mdTCQPn0Os0V2IdOhRS9z9ketEfzUsy8p02cgqqCYQvtrcMM2sGG5GG4d
 Jl0w==
X-Gm-Message-State: AB4q+uFlzHO6gahl6au6mdRxVa92NTjPHgbmTOS0ykjfMQyGh2YcTwzG
 lIPBODhMYdRilrwTtcbBo/WfiJJV2VflzItYGbWP65tO9WOhGBY7PXc=
X-Gm-Gg: AZFdTZd6VI0307J/Q/2LOpIwJlVJbM8tlwA+6e+W4w3QcIfqs9R9hZ3XmCjpn3/S9Z6
 fDTUFDLI7TmZ8j8MI8gfUC2rpkfpeA8GFrpOi54ozcCqyma7B8edXpsSClVnA4MhlVsCfQLu3bp
 MN265hZOGIEn2XpOnfqpJdOHVkR5rC/J3gfv3TdKTeGaXBMpWwTnhne3hrKqklhbb+W1ZUiNyc+
 5AVyWtE9F9REBiI/EBu7B8nK0QdwA3s1B/8jY1RwNeOFXIauOHg+d3ZxACLYS3PmVeU0U6BppFI
 5S0itsKIOezNHWn/lgMXU7jw7RYV5PSPFvlYcq5F+3t3QStw2MKZLR1pajKfAwqKoJyl9qigqum
 hdN0gYoqrC7EHnmFFQAUNgJeU23DvGtYRqH/yXgJDzAIDZgbzJhSDKo905hWriobGLM7CaNe1sF
 ipVgO0nEEoy+7XWIzQPJIWX+/f08sU1pVyjppcm2vxtdZir2LKAJxAhQL7oagBvAku6IkUD4YDF
 Z16kTnRuzvJVP/gwOr2o8QlcHP+YRnjHFFHkbpqHg94OSFZvREMtymuMh9l1Ub/8ks0UPF2zcrR
 nd9YpESujv1CXPNrbNs+lNWu/CCeMyhHe5nYkBpo4g==
X-Received: by 2002:a05:7022:b14e:20b0:1c4:8fe5:2f1e with SMTP id
 a92af1059eb24-1c9ba53fb8amr4931703c88.6.1798027531408; 
 Wed, 23 Dec 2026 04:05:31 -0800 (PST)
Received: from localhost ([2a09:bac1:3680:40::2a7:62])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm31393918c88.2.2026.12.23.04.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:05:31 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 4/4] drm/amd/display: Test plane,
 EDID and FRL bandwidth error paths
Date: Wed, 23 Dec 2026 17:34:46 +0530
Message-ID: <20261223120459.253432-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-284761@kernel.org>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
 <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
 <sashiko-outbox-284761@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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

On Tue, Dec 22, 2026 at 06:03:30PM +0000, sashiko-bot@kernel.org wrote:
> Can installing dm_test_colorop_alloc_fail_ops with NULL init callbacks crash
> a concurrent amdgpu device probe?

Yes. I reproduced it by swapping the ops between the allocation and the
init call. v2 will fill in the init callbacks. A probe running at the same
time can still see the forced allocation failure, but the existing colorop
tests inject failures the same way.

> Also, restoring the ops manually instead of using kunit_add_action_or_reset()
> means an abort or timeout inside amdgpu_dm_plane_init() leaves
> amdgpu_dm_colorop_ops pointing at dm_test_colorop_alloc_fail_ops

Right, v2 will use kunit_add_action_or_reset().

Both only affect the test in patch 4. I'll wait for review of the fixes
before sending v2.
