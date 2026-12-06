Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD40606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoemRYs/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC6310ECF7;
	Mon,  7 Dec 2026 04:12:04 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C058210E31A
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 00:56:04 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b360828905so19190107b3.2
 for <amd-gfx@lists.freedesktop.org>; Sat, 05 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796518563; x=1797123363; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
 b=uoemRYs/gXrkAo61z6qg7WUPedlQ0vmviQyYuAI+UTcXBaDyFyDiX9przKXge2+UUq
 hu1Vphhm3b9z9xJ/ju2GXmW7gbDeshoMZdkZ3df57FT3jCrO5lBY6zRQdulX+S9yFX7/
 fcYfjK/HAIkTW3pDZ4k8RcNWAtfbAvjIuBBFbCDrMQkD46OdajrBY6fbQc8gGf270wmF
 3ISyY2RzlisGqs7kPn337cTHIbIg16RKR23RGGUPJHVR3RsiVhqL9pWurb4fPyCUxIkj
 ApSvModnCEg3LKg7HsI7eGJ+MjQYHraIi5cphs0RgUjMKE/HwTbhWSgMF25XcJHatbMA
 xdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796518563; x=1797123363;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YTTsvDd6dy3fcLJBGYPEBTb1Ei1wH2muC1GZ8qJ9J/Q=;
 b=PMh4f1d95EvAZZkwQPuIN2kps64XmujeDpQ+4D1gl4U9n1hu3WdCTQGI1fXum1gcYG
 HAeYTE/3e5J08CnitB4gpwiLz6+N5xrmyBKipIkyFn1JJTSXqCsGKR/NkbVkLkDzuo4J
 uDlFsS0W2QE5Ekt4DAzTFX8fL5DKyjkNyxdJ3qyQpzQip3aNmpbTaCxlJ8CryMGjcqUS
 WbE5zq9WoX3Nh5qNcF5ysXn/BTEXbRr72ooO3/nWu2uatga3AWG+HYHeGtUGv+e1UPE5
 O1+vnKjjy8QlNDRChYVbx3ROb33yxWqJc8ooofv8c69G1+xhW80z+2gZwfimcyyBFJLd
 Q1Pg==
X-Forwarded-Encrypted: i=1;
 AL+hErFZtbfouxDctZtRgvxYs/0KhWQytRgOkxWR315bnmCBju9TYZ4mrSuQTiyjYC84oJ3IZ3YX6lnu@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFe9Y/D3DL+Ec/m/2O9ZGpczYLvGgMfnARiS19t3QVgOglzZQFd
 h6Csiwi4VRUpKqI1+NPgb3dN97EIn0+J454R5Jx6mCjp8ktDP6hfYvj6
X-Gm-Gg: AZFdTZdqtBt0KMdx585tP0zmjGRQRqNKslRuDLSIznik9qMUDJJo+T0xziD7JMZnUfl
 /qm0ytsyb/OFEfhqwKmzZvBCZ6TUCU8GVD90DPltswcsucCUxRJWm0+rPVr0V8X/P1/scSzHMe3
 nrqNUFsD/CAUEYm9TtavhFVMofXePfNaO7uiDZjHk1bDhAzfdd/maB7Jw4uui/RMemsUPEsh4y5
 oP5YP24ODZRwGkOn5m/2hF0SXzgsqi4yaAq00hs18EAslUEzzVDBFqAmx6kzYwLUpKdUewrmZgz
 OxGr0cYNN4BhV5iGfjwUG8ECpqTVGKEF9ayyNtliwhVZIbtKvSeBK4448xFTmwhAgf929j6+kHX
 m4SbJv68FRSOMxIr6O4Y5sALfzms3JXH+aDRZ9UKPw4x6A2WfkIKgOOtcvx4tNHrOZiQCXTLTyn
 B8DHEBWauyc/8ll1Tch2AcBe8zzhO5sedKKAmsSbJRxUiLUyGoCdoT+VlQOxsqSVYFqmx7HVRvR
 dF8OiMNzjks7WyMlB1ATk29H17rgqoar9cwYykdVSQm3lgTeCl4CG80uFlCfzXzNEemziNJvqrs
 5OImJHkDci4KA+rQ/Z9rgAF4fQR579E5+Q2oaYqFtuqoXLkNzJBzoq+DU3k3VWO1duoAPCG4Nk3
 S6/bvGysHZ4/CbYsInNe4AcWXp0g=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2d7 with SMTP id
 00721157ae682-8b66065bc13mr23983677b3.41.1796518563465; 
 Sat, 05 Dec 2026 16:56:03 -0800 (PST)
Received: from
 runnervm5g69j.bgrctk0vrlie1c5jzx0d40xmda.ftyx.internal.cloudapp.net
 ([134.138.61.244]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b660e183acsm27531007b3.45.2026.12.05.16.56.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 16:56:03 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: George Zhang <george.zhang@amd.com>,
 Harry Wentland <harry.wentland@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Fix three kernel-doc warnings in dc.h
Date: Sun, 06 Dec 2026 00:56:02 +0000
Message-Id: <179651856295.2146.4120001127675774171@gmail.com>
In-Reply-To: <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
References: <20261125193813.2444470-1-takano32@gmail.com>
 <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi George,

Thanks for reviewing all of these!

Just a quick heads-up to avoid a conflict when applying: this patch
overlaps with the earlier 2-patch v2 series ("Document the union in
dc_probe_status" and "Document max_gamut_remap_coeff") that you also
reviewed. This single patch covers both of those members plus the
stray /** comment on line 3883, so please apply either this patch on
its own or the v2 series (skipping the overlapping hunks).

Thanks,
Mitsuhiro
