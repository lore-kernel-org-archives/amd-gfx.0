Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3377606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1rIOmoE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7174510EE1A;
	Mon,  7 Dec 2026 04:12:10 +0000 (UTC)
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com
 [209.85.167.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A95710E439
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 00:34:25 +0000 (UTC)
Received: by mail-oi1-f200.google.com with SMTP id
 5614622812f47-57ce46ad0c1so3817087b6e.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796603664; x=1797208464;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
 b=j1rIOmoEpIxGKiCdj3ituajYj1E7GoIKgwxufD+mtjzHGdursntFy4mwxBrAexHGC3
 x9FDg+tJCtvP7T3vyv2quEBet4TI+CZZ1dL5UK6Vg4M/M7ebErcLS4lx1/gtjZRpmG3+
 ReF7h8CSuewO9VipcuqmqOSw/phE0aQXY4wkeoiqi+ZrJ976liNVhrvshNWjXE3e8tF1
 KO0JzyfmnZXUnR3HRY5mCYcIBQfXUsWMi+WMfudAZ3TnlWgPrfmgoCPq+je0+Ifuu+zp
 VblI1v8j5tuLbtg+dPccIWBiH7B0pgcQFpvPPg0G1jhlbrYWCM344w3FMicV0VwqszMw
 0Gww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796603664; x=1797208464;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
 b=K+H39pizN2sN/D5hY+KFETCcN1Y2fcdikic0whLWqwaKTXJ9UKgkKnehrHk0YhMRTA
 D7mvv77+rLBLT40ofQNC8TpMLKjZjTaHdb9cQ/5/PPw/bfasVWmOjfr8Tf7GtqH94D40
 0vbsw58ht9vhiH2Enr2fpL6RssBAicRu4m9IFGem6715McPE5CPeKPb9Xey38lpK5DWs
 0IVU9OKLLp37MMrtktY0VvjnVZkZJaWMcv8jNm2LUTzS58QB1k7PIZacDkTmMv+atTM5
 dpciqOO5C11aVNSX7DlFqDBA0FMmE2SDtrHJN+1xZJIRvWMsaxtEIfJgWZJekx2tvPCj
 +sKw==
X-Forwarded-Encrypted: i=1;
 AL+hErGtK3zA63sHBtpr8CTHAxk/gQnFaOofD4r9GBgIK7pdybxjepL0I6iJZQBi+kgR0LZddSyglu04@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ORGZzpo084ndrZtV5sDSQYBU6a04iXEzBBKv1vE3IBtP1LGuj
 1TPhgeSWo5kkylxOfzEgWxwWancgHsPXi0N3/S9G9hDTJF91XWDviX8cvvjxBdAH23scX4JmJOL
 LIgq2CncCWg==
X-Received: from oikx18.prod.google.com ([2002:a05:6808:c052:b0:535:ea48:225c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1925:b0:573:8745:a983
 with SMTP id 5614622812f47-57f20602784mr9650480b6e.27.1796603664148; Sun, 06
 Dec 2026 16:34:24 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:18 -0800
In-Reply-To: <2026120735-outskirts-caloric-4743@gregkh>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
 <2026120735-outskirts-caloric-4743@gregkh>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003418.550350-1-irogers@google.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Danilo Krummrich <dakr@kernel.org>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg,

Agreed on both the changelog style and avoiding untested completion-based
kobject teardown. I'm withdrawing this 2-patch series and will revisit a
cleaner approach after v7.5-rc1.

Thanks,
Ian
