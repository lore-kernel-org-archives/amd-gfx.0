Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57979606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=C2jEz0lZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BDEF10F83A;
	Tue, 22 Dec 2026 08:35:40 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97E4210E117
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 13:13:14 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 6BC8C280087A;
 Mon, 21 Dec 2026 05:13:10 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Mon, 21 Dec 2026 05:13:09 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 00CFE60083F; Mon, 21 Dec 2026 08:13:04 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797858785;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NV9SL9vZRO89teIEWVn12B/3sNEWCBYePRy1ASoXzmU=;
 b=C2jEz0lZcy3Mhu6iTHMmf+2KGJbfIp35RhgeSGTdP1PINPAOjkFrtt6ZhQAaXxs/Bs8WbT
 rTqdB1RgXqqyO4LbywoGFVS1WWtyDeezASRjnxBRZNxk6vLrUYS2iBu04P50eeCtGz6cS/
 xvxAK2HzdqzWfjygPXXgUS8zx6IPq3dJ9N8ljneIJviDoyY2Z8tVIwlYhXk1LMGv/4uo5n
 rVVDx7gUrqTWsaX6IorTI9kjpVfDaNz40LkFQbl3GuREithTaTF1hDBXcDZEQ+mjG7g+sq
 bqYyHJPImuLgmm2uCOPcfwVJH+N223Xd35bgYgLsQbqdSWyxG45vXRf3flCHC98WTXIvdh
 ySghOaQyK44PFoN6D1Qb+hAT49JSY9j9NOAuepv2pTFY0HvF82vmBslkt8GBOyPL5QIyDG
 b0sD8SeFKfnjc6hW5gdkzpKc0nW2o8rymCe8DzCW9GZTHN0TcYpOOFnbG7pcTIxqvk1jUK
 JAIZI8TrOBQZ4m8eTrDS8+KPzERHqJilkihB99FeR8zhT46yjRkUkWE+kHZ+7h2YRlgy+G
 4CWveVQVTbr21tv562oGUzdyP+qnQIWM03nx/t/BK+2b4jpOoXhqifXFkEzEtWb9T0+qlI
 unFh/kaUGh5Q+VgWakU7ueWA8MHJJUAsTUweh2BWq/LjJNI+XNnSU=
From: Craig Andrews <candrews@integralblue.com>
To: christian.koenig@amd.com,
	amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com,
	timur.kristof@gmail.com
Subject: Re: [PATCH 2/3] drm/amdgpu: re-run the jobs of collateral rings in a
 multi-ring reset
Date: Mon, 21 Dec 2026 08:13:01 -0500
Message-ID: <20261221131301.405705-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <728cfaf4-e93c-4d3a-9446-2d1694478d25@amd.com>
References: <728cfaf4-e93c-4d3a-9446-2d1694478d25@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1c71a6.6b2925e5.2570c.0
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:35:39 +0000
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

On 12/21/26 13:24, Christian Koenig wrote:=0D
> On 12/21/26 07:02, Craig Andrews wrote:=0D
>> amdgpu_multi_ring_reset_helper_begin() treats the first unsignaled job=0D
>> of every affected ring as guilty, not only the job that timed out.=0D
>=0D
> Yeah and that is completely intentional because that is a must have from =
the HW design.=0D
>=0D
> So absolutely clear NAK to any of such hacks of running collateral jobs, =
this is a pretty big NO-GO.=0D
=0D
Hi Christian,=0D
=0D
Understood, I'll drop 2/3 and 3/3.=0D
=0D
Is 1/3 ("skip the reset when the timed out job has signaled") acceptable=0D
on its own? It does not touch which jobs are treated as guilty.=0D
=0D
Thanks,=0D
Craig=0D
