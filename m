Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABD9606A325
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 744D110E6D6;
	Sun, 20 Dec 2026 11:04:29 +0000 (UTC)
X-Greylist: delayed 901 seconds by postgrey-1.36 at gabe;
 Fri, 18 Dec 2026 14:39:50 UTC
Received: from sender5-pp-g122.zoho.com (sender5-pp-g122.zoho.com
 [165.173.182.122])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64EE511374A;
 Fri, 18 Dec 2026 14:39:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797603882; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=FPwU62/ffAZYmUyShls/Ml9VvYbTIXzsmsPymFGeO+AyA14CEwz3nJZPmIM1sPeN/aq3KbqdbydP2BsfcKuCmcKW6E+cjhNqARmfZ6vjVS0+tsUKGWQe0ffRjgvdCceXL9G4syewvAfVWccMsvKN0q5a2xWp+8t58lCnT2pPjmM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797603882;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=9RWPUpimF6kDs1NqEj8hqPFIFJO/Amebeu2ogyDj2JE=; 
 b=OkIHblsnOrMmsrqx943WihPEh7BOKJMddwSYLZHRo5FK2Z1jzchXkXzpNOQGsIIVujKvDcjvpCP1iboaRl4b7umFTEt7fRBMcr4spTlnYRWckF9QwCJVjp1FfNtvEidF7v9UIyr8s7MdXX89um7sgsj3BqV22nU5CEOrkj/3U6g=
ARC-Authentication-Results: i=1; mx.zohomail.com; dkim=pass  header.i=eski.dev;
 spf=pass  smtp.mailfrom=kyle@eski.dev;
 dmarc=pass header.from=<kyle@eski.dev>
DKIM-Signature: a=rsa-sha256;
 b=ehkbm9ok5SaLNUPpbtWT+oK1bVOuG/mLJuEDunsFvY+Hvc5s3E+UBi8Zm/dgmFJWAb0ZUM75tzqavf4q+17dIX4pbc+7QycxOqO2mfR1yRjnUDO6Kf6YGjOp3N+ooSY37iIR5LJ9yDMeB515y5sY7wsc1hWrjyAusEt6qNDxVAE=;
 c=relaxed/relaxed; s=zmail; d=eski.dev; v=1;
 bh=9RWPUpimF6kDs1NqEj8hqPFIFJO/Amebeu2ogyDj2JE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797603878365331.77336156024535; 
 Fri, 18 Dec 2026 06:24:38 -0800 (PST)
From: Kyle Bowers <kyle@eski.dev>
To: Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list
Date: Fri, 18 Dec 2026 09:24:22 -0500
Message-ID: <179760386298.2495166.14549163100744155288.20261218-amdgpu-closeout@eski.dev>
In-Reply-To: <ee0c099f-a75b-4a78-b3d1-28559e64b957@amd.com>
References: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
 <ee0c099f-a75b-4a78-b3d1-28559e64b957@amd.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:28:57AM +0100, Christian König wrote:
> Always valid BOs intentionally doesn't move back to VRAM because that causes to much overhead on each CS when there is VRAM pressure.
>
> So that here is not a bug but completely intentional behavior.

Understood, that makes sense given the per-submission validation and
page-table cost when VRAM stays overcommitted. Thanks for explaining
the trade-off; please disregard this patch.

Best regards,
Kyle
